package com.timeline.game.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.timeline.game.domain.Placement;
import com.timeline.game.domain.Rules;
import com.timeline.game.domain.Ruleset;
import org.junit.jupiter.api.Test;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Reproducible public-information benchmark across all shipped server presets and AI tiers.
 * Hidden layouts are created only by this harness and are never passed to PublicAiBrain.
 */
class PublicAiBenchmarkTest {
    private static final ObjectMapper JSON = new ObjectMapper();

    private static final class SeededRandom {
        private long state;
        SeededRandom(long seed) { state = seed & 0xffff_ffffL; }
        double next() {
            state = (state * 1664525L + 1013904223L) & 0xffff_ffffL;
            return state / 4294967296.0;
        }
    }

    private static List<Rules.Plane> hiddenLayout(Ruleset.RuleSet rules, long seed) {
        SeededRandom random = new SeededRandom(seed);
        List<Rules.Cell> heads = Placement.autoPlace(
            rules.boardSize(), rules.planeCount(), random::next);
        assertTrue(Rules.checkPlacement(heads, rules.boardSize(), rules.planeCount()).ok(),
            "benchmark harness must only generate legal hidden layouts");
        List<Rules.Plane> planes = new ArrayList<>();
        for (int i = 0; i < heads.size(); i++) planes.add(new Rules.Plane("hidden-" + i, heads.get(i)));
        return List.copyOf(planes);
    }

    private static int play(Ruleset.RuleSet rules, PublicAiBrain.Difficulty level, long seed) {
        List<Rules.Plane> hidden = hiddenLayout(rules, seed);
        List<PublicAiBrain.Observation> publicShots = new ArrayList<>();
        for (int turn = 0; turn < rules.boardSize() * rules.boardSize(); turn++) {
            long decisionSeed = seed ^ ((long) (turn + 1) * 0x9E3779B97F4A7C15L);
            PublicAiBrain.Decision decision = PublicAiBrain.chooseShot(
                rules.boardSize(), rules.planeCount(), publicShots, level,
                decisionSeed, 2_000, 8);
            Rules.Cell cell = decision.cell();
            if (cell == null) throw new AssertionError(level + " returned no move before completion");
            Rules.ShotResolution resolution = Rules.resolveShot(hidden, cell);
            PublicAiBrain.Outcome outcome = switch (resolution.result()) {
                case MISS -> PublicAiBrain.Outcome.MISS;
                case BODY -> PublicAiBrain.Outcome.BODY;
                case HEAD -> PublicAiBrain.Outcome.HEAD;
            };
            publicShots.add(new PublicAiBrain.Observation(cell.row(), cell.col(), outcome));
            long headsFound = publicShots.stream()
                .filter(s -> s.outcome() == PublicAiBrain.Outcome.HEAD).count();
            if (headsFound == rules.planeCount()) return turn + 1;
        }
        throw new AssertionError(level + " exhausted the board without finding all heads");
    }

    private static int percentile(List<Integer> values, double p) {
        List<Integer> sorted = values.stream().sorted().toList();
        int index = Math.max(0, Math.min(sorted.size() - 1, (int) Math.ceil(sorted.size() * p) - 1));
        return sorted.get(index);
    }

    @Test
    void recordsReproducibleDifficultyMatrixAcrossAllServerRulePresets() throws Exception {
        long[] seeds = {0x51A7L, 0x73B9L, 0x9C31L};
        ArrayNode report = JSON.createArrayNode();
        for (var preset : Ruleset.PresetId.values()) {
            Ruleset.RuleSet rules = Ruleset.PRESETS.get(preset);
            ObjectNode presetRow = report.addObject();
            presetRow.put("preset", preset.name());
            presetRow.put("boardSize", rules.boardSize());
            presetRow.put("planeCount", rules.planeCount());
            ArrayNode levels = presetRow.putArray("levels");
            for (PublicAiBrain.Difficulty level : PublicAiBrain.Difficulty.values()) {
                ArrayNode shots = JSON.createArrayNode();
                int total = 0;
                List<Integer> distribution = new ArrayList<>();
                for (long seed : seeds) {
                    int count = play(rules, level, seed);
                    shots.add(count);
                    distribution.add(count);
                    total += count;
                }
                ObjectNode row = levels.addObject();
                row.put("level", level.name());
                row.put("samples", seeds.length);
                row.put("meanShots", total / (double) seeds.length);
                row.put("minShots", distribution.stream().mapToInt(Integer::intValue).min().orElse(0));
                row.put("maxShots", distribution.stream().mapToInt(Integer::intValue).max().orElse(0));
                row.put("p50Shots", percentile(distribution, 0.50));
                row.put("p95Shots", percentile(distribution, 0.95));
                row.set("shots", shots);
            }
        }
        if (System.getenv("AI_BENCHMARK_OUTPUT") != null) {
            Files.writeString(Path.of(System.getenv("AI_BENCHMARK_OUTPUT")),
                JSON.writerWithDefaultPrettyPrinter().writeValueAsString(report));
        }
        assertTrue(report.size() == Ruleset.PresetId.values().length);
    }
}
