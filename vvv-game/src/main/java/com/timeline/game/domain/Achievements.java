package com.timeline.game.domain;

import java.util.ArrayList;
import java.util.List;

/** Permanent cosmetic medals derived from existing persisted lifetime counters.
 * No currency, ranking, or combat effects. No separate claim endpoint or client grant.
 */
public final class Achievements {
    private Achievements() {}
    public record Medal(String id, String metric, int target, int progress, boolean unlocked) {}
    private record Rule(String id, String metric, int target) {}
    private static final List<Rule> RULES = List.of(
        new Rule("first-win", "wins", 1), new Rule("wins-10", "wins", 10),
        new Rule("wins-50", "wins", 50), new Rule("hits-100", "totalHits", 100),
        new Rule("hits-500", "totalHits", 500), new Rule("scored-25", "scoringGames", 25));

    public static List<Medal> snapshot(int wins, int hits, int games) {
        List<Medal> result = new ArrayList<>();
        for (Rule rule : RULES) {
            int raw = switch (rule.metric()) {
                case "wins" -> wins;
                case "totalHits" -> hits;
                default -> games;
            };
            result.add(new Medal(rule.id(), rule.metric(), rule.target(),
                Math.max(0, Math.min(raw, rule.target())), raw >= rule.target()));
        }
        return List.copyOf(result);
    }
    public static List<String> crossed(int oldWins, int oldHits, int oldGames,
                                       int newWins, int newHits, int newGames) {
        List<Medal> before = snapshot(oldWins, oldHits, oldGames);
        List<Medal> after = snapshot(newWins, newHits, newGames);
        List<String> result = new ArrayList<>();
        for (int i=0; i<after.size(); i++)
            if (!before.get(i).unlocked() && after.get(i).unlocked()) result.add(after.get(i).id());
        return List.copyOf(result);
    }
}
