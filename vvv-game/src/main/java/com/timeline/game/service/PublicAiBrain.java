package com.timeline.game.service;

import com.timeline.game.domain.Rules;
import com.timeline.game.domain.Ruleset;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.LongSupplier;

/**
 * Deterministic public-observation AI shared by practice bots.
 *
 * <p>The input deliberately contains only shot coordinates and public outcomes. It has no
 * GameView, placement, incoming-shot, opponent-plane, or authoritative-engine reference.
 * This keeps hidden layout data outside the decision boundary by construction.
 */
public final class PublicAiBrain {
    private PublicAiBrain() {}

    public enum Difficulty { ROOKIE, ELITE, ACE, OVERLORD }
    public enum Outcome { MISS, BODY, HEAD }
    public record Observation(int row, int col, Outcome outcome) {}
    public record Decision(Rules.Cell cell, boolean fallback, int layouts) {}
    private record Candidate(Rules.Cell head, Set<String> cells) {}
    private record Sample(Set<String> heads, Set<String> occupied) {}

    private static final double EPSILON = 1e-10;

    public static Decision chooseShot(int boardSize, int planeCount, List<Observation> input,
                                      Difficulty difficulty, long seed, int nodeBudget,
                                      long timeBudgetMs) {
        return chooseShot(boardSize, planeCount, input, difficulty, seed, nodeBudget,
            timeBudgetMs, System::nanoTime);
    }

    /** Clock injection makes deadline and fallback behavior deterministic in tests. */
    public static Decision chooseShot(int boardSize, int planeCount, List<Observation> input,
                                      Difficulty difficulty, long seed, int nodeBudget,
                                      long timeBudgetMs, LongSupplier nanoClock) {
        if (boardSize < Ruleset.BOARD_MIN || boardSize > Ruleset.BOARD_MAX
                || planeCount < 1 || planeCount > Ruleset.maxPlanes(boardSize)) {
            throw new IllegalArgumentException("invalid board");
        }
        if (difficulty == null || input == null || nanoClock == null) {
            throw new IllegalArgumentException("missing AI input");
        }
        final long started = nanoClock.getAsLong();
        final long budgetNanos = Math.max(0L, Math.min(60_000L, timeBudgetMs)) * 1_000_000L;
        final java.util.function.BooleanSupplier expired =
            () -> nanoClock.getAsLong() - started >= budgetNanos;

        Map<String, Observation> shots = new LinkedHashMap<>();
        for (Observation shot : input) {
            if (shot == null || shot.outcome() == null || shot.row() < 0 || shot.col() < 0
                    || shot.row() >= boardSize || shot.col() >= boardSize) {
                throw new IllegalArgumentException("invalid observation");
            }
            String key = key(shot.row(), shot.col());
            Observation prior = shots.putIfAbsent(key, shot);
            if (prior != null && prior.outcome() != shot.outcome()) {
                throw new IllegalArgumentException("conflicting observation");
            }
        }

        List<Rules.Cell> revealedHeads = shots.values().stream()
            .filter(s -> s.outcome() == Outcome.HEAD)
            .map(s -> new Rules.Cell(s.row(), s.col())).toList();
        if (revealedHeads.size() > planeCount) throw new IllegalArgumentException("too many heads");
        Set<String> fixed = new LinkedHashSet<>();
        for (Rules.Cell head : revealedHeads) {
            // 命中机头的观测只带坐标；旋转后的机头可能位于 3×3 的边中格或角格，尝试八种朝向取合法占位。
            boolean matched = false;
            for (int rotation : new int[]{0, 45, 90, 135, 180, 225, 270, 315}) {
                if (!Rules.isPlacementValid(head, rotation, boardSize)) continue;
                List<Rules.Cell> cells = Rules.cellsOfPlane(head, rotation);
                boolean consistent = cells.stream().noneMatch(c ->
                    fixed.contains(c.key()) || outcomeAt(shots, c) == Outcome.MISS);
                if (!consistent) continue;
                for (Rules.Cell c : cells) fixed.add(c.key());
                matched = true;
                break;
            }
            if (!matched) throw new IllegalArgumentException("inconsistent revealed plane");
        }
        int remaining = planeCount - revealedHeads.size();
        if (remaining == 0) return new Decision(null, false, 0);

        List<Rules.Cell> legal = Rules.unshotCells(boardSize, shots.keySet());
        if (legal.isEmpty()) return new Decision(null, false, 0);

        List<String> unresolvedBodies = shots.values().stream()
            .filter(s -> s.outcome() == Outcome.BODY)
            .map(s -> key(s.row(), s.col()))
            .filter(k -> !fixed.contains(k)).toList();

        List<Candidate> candidates = new ArrayList<>();
        scan:
        for (int row = 0; row < boardSize - 2; row++) {
            if (expired.getAsBoolean()) break;
            for (int col = 1; col < boardSize - 1; col++) {
                Rules.Cell head = new Rules.Cell(row, col);
                if (shots.containsKey(head.key())) continue;
                Set<String> cells = new LinkedHashSet<>();
                for (Rules.Cell cell : Rules.cellsOfPlane(head)) cells.add(cell.key());
                boolean invalid = cells.stream().anyMatch(k ->
                    fixed.contains(k) || (shots.containsKey(k) && shots.get(k).outcome() == Outcome.MISS));
                if (!invalid) candidates.add(new Candidate(head, Set.copyOf(cells)));
            }
        }

        Random random = new Random(seed);
        java.util.function.Supplier<Decision> fallback = () -> new Decision(
            pick(candidates.isEmpty() ? legal : candidates.stream().map(Candidate::head).toList(), random),
            true, 0);
        if (expired.getAsBoolean()) return fallback.get();

        if (remaining == 1 && difficulty != Difficulty.ROOKIE) {
            var possible = candidates.stream()
                .filter(c -> c.cells().containsAll(unresolvedBodies)).limit(2).toList();
            if (possible.size() == 1) return new Decision(possible.get(0).head(), false, 1);
        }
        if (difficulty == Difficulty.ROOKIE) {
            int best = candidates.stream().mapToInt(c -> (int) unresolvedBodies.stream()
                .filter(c.cells()::contains).count()).max().orElse(0);
            List<Rules.Cell> pool = candidates.stream()
                .filter(c -> unresolvedBodies.stream().filter(c.cells()::contains).count() == best)
                .map(Candidate::head).toList();
            if (random.nextDouble() < 0.35) return new Decision(pick(legal, random), false, 0);
            return pool.isEmpty() ? fallback.get() : new Decision(pick(pool, random), false, 0);
        }
        if (difficulty == Difficulty.ELITE) {
            // Local probability heatmap: keep placements explaining the strongest
            // unresolved-body evidence, then vote across their unshot occupied cells.
            int best = candidates.stream().mapToInt(c -> (int) unresolvedBodies.stream()
                .filter(c.cells()::contains).count()).max().orElse(0);
            Map<String, Integer> heat = new HashMap<>();
            for (Candidate candidate : candidates) {
                int evidence = (int) unresolvedBodies.stream().filter(candidate.cells()::contains).count();
                if (evidence != best) continue;
                for (String cell : candidate.cells()) {
                    if (!shots.containsKey(cell)) heat.merge(cell, 1, Integer::sum);
                }
            }
            int peak = heat.values().stream().mapToInt(Integer::intValue).max().orElse(0);
            List<Rules.Cell> pool = legal.stream()
                .filter(cell -> peak > 0 && heat.getOrDefault(cell.key(), 0) == peak).toList();
            return pool.isEmpty() ? fallback.get() : new Decision(pick(pool, random), false, 0);
        }

        // Seeded candidate order avoids a deterministic top-left bias when a bounded search expires.
        for (int i = candidates.size() - 1; i > 0; i--) {
            int j = random.nextInt(i + 1);
            Candidate tmp = candidates.get(i);
            candidates.set(i, candidates.get(j));
            candidates.set(j, tmp);
        }

        Map<String, Integer> headCounts = new HashMap<>();
        Map<String, Integer> bodyCounts = new HashMap<>();
        List<Sample> samples = new ArrayList<>();
        Search search = new Search(candidates, unresolvedBodies, remaining, nodeBudget, expired,
            difficulty, fixed, headCounts, bodyCounts, samples);
        search.visit(0, new ArrayList<>(), new LinkedHashSet<>());
        if (search.layouts == 0) return fallback.get();

        List<Scored> ranked = new ArrayList<>();
        for (Rules.Cell cell : legal) {
            String k = cell.key();
            double headP = headCounts.getOrDefault(k, 0) / (double) search.layouts;
            double bodyP = fixed.contains(k) ? 1.0 : bodyCounts.getOrDefault(k, 0) / (double) search.layouts;
            double score = difficulty == Difficulty.ACE
                ? headP
                : 2 * headP + entropy(headP) + entropy(bodyP) + entropy(Math.max(0, 1 - headP - bodyP));
            ranked.add(new Scored(cell, score));
        }
        // Retain row-major order for tiny cross-runtime entropy differences.
        ranked.sort(Comparator.comparingLong((Scored s) ->
            Math.round(s.score() * 10_000_000_000L)).reversed());
        List<Scored> scored = ranked;
        if (difficulty == Difficulty.OVERLORD && !samples.isEmpty() && !expired.getAsBoolean()) {
            List<Scored> refined = new ArrayList<>();
            for (Scored item : ranked.subList(0, Math.min(12, ranked.size()))) {
                if (expired.getAsBoolean()) { search.exhausted = true; break; }
                refined.add(new Scored(item.cell(), item.score() + lookahead(item.cell(), samples)));
            }
            if (refined.size() == Math.min(12, ranked.size())) scored = refined;
        }
        if (expired.getAsBoolean()) search.exhausted = true;
        double best = scored.stream().mapToDouble(Scored::score).max().orElse(0);
        List<Rules.Cell> top = scored.stream().filter(s -> Math.abs(s.score() - best) < EPSILON)
            .map(Scored::cell).toList();
        return new Decision(pick(top, random), search.exhausted, search.layouts);
    }

    private record Scored(Rules.Cell cell, double score) {}

    private static final class Search {
        final List<Candidate> candidates;
        final List<String> bodies;
        final int remaining, limit;
        final java.util.function.BooleanSupplier expired;
        final Difficulty difficulty;
        final Set<String> fixed;
        final Map<String,Integer> headCounts, bodyCounts;
        final List<Sample> samples;
        int nodes, layouts;
        boolean exhausted;

        Search(List<Candidate> candidates, List<String> bodies, int remaining, int limit,
               java.util.function.BooleanSupplier expired, Difficulty difficulty, Set<String> fixed,
               Map<String,Integer> headCounts, Map<String,Integer> bodyCounts, List<Sample> samples) {
            this.candidates = candidates; this.bodies = bodies; this.remaining = remaining;
            this.limit = Math.max(0, Math.min(100_000, limit)); this.expired = expired;
            this.difficulty = difficulty; this.fixed = fixed; this.headCounts = headCounts;
            this.bodyCounts = bodyCounts; this.samples = samples;
        }

        void visit(int start, List<Candidate> chosen, Set<String> occupied) {
            if (nodes++ >= limit || expired.getAsBoolean()) { exhausted = true; return; }
            if (chosen.size() == remaining) {
                if (bodies.stream().anyMatch(k -> !occupied.contains(k))) return;
                layouts++;
                if (difficulty == Difficulty.OVERLORD && samples.size() < 512) {
                    Set<String> heads = new HashSet<>();
                    chosen.forEach(c -> heads.add(c.head().key()));
                    Set<String> allOccupied = new HashSet<>(fixed);
                    allOccupied.addAll(occupied);
                    samples.add(new Sample(Set.copyOf(heads), Set.copyOf(allOccupied)));
                }
                for (Candidate candidate : chosen) {
                    headCounts.merge(candidate.head().key(), 1, Integer::sum);
                    for (String cell : candidate.cells()) {
                        if (!cell.equals(candidate.head().key())) bodyCounts.merge(cell, 1, Integer::sum);
                    }
                }
                return;
            }
            for (int i = start; i <= candidates.size() - (remaining - chosen.size()) && !exhausted; i++) {
                Candidate candidate = candidates.get(i);
                if (candidate.cells().stream().anyMatch(occupied::contains)) continue;
                List<Candidate> nextChosen = new ArrayList<>(chosen);
                nextChosen.add(candidate);
                Set<String> nextOccupied = new HashSet<>(occupied);
                nextOccupied.addAll(candidate.cells());
                visit(i + 1, nextChosen, nextOccupied);
            }
        }
    }

    private static double lookahead(Rules.Cell cell, List<Sample> samples) {
        Map<String,Integer>[] branches = new Map[]{new HashMap<>(), new HashMap<>(), new HashMap<>()};
        for (Sample sample : samples) {
            String k = cell.key();
            int branch = sample.heads().contains(k) ? 0 : sample.occupied().contains(k) ? 1 : 2;
            for (String head : sample.heads()) if (!head.equals(k)) branches[branch].merge(head, 1, Integer::sum);
        }
        int sum = 0;
        for (Map<String,Integer> branch : branches) sum += branch.values().stream().mapToInt(Integer::intValue).max().orElse(0);
        return sum / (double) samples.size();
    }

    private static Outcome outcomeAt(Map<String,Observation> shots, Rules.Cell cell) {
        Observation observation = shots.get(cell.key());
        return observation == null ? null : observation.outcome();
    }
    private static String key(int row, int col) { return row + "," + col; }
    private static double entropy(double p) { return p > 0 ? -p * (Math.log(p) / Math.log(2)) : 0; }
    private static Rules.Cell pick(List<Rules.Cell> cells, Random random) {
        return cells.isEmpty() ? null : cells.get(random.nextInt(cells.size()));
    }

    /** Small LCG-compatible deterministic PRNG; independent of JVM implementation details. */
    private static final class Random {
        private long state;
        Random(long seed) { state = seed & 0xffff_ffffL; }
        long nextUnsigned() {
            state = (state * 1664525L + 1013904223L) & 0xffff_ffffL;
            return state;
        }
        double nextDouble() { return nextUnsigned() / 4294967296.0; }
        int nextInt(int bound) { return (int) Math.floor(nextDouble() * bound); }
    }
}
