package com.timeline.game.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import org.junit.jupiter.api.Test;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

/**
 * Optional cross-repository golden-vector comparison.
 *
 * <p>Set AI_PARITY_VECTORS to the shared TS/Dart input corpus and
 * AI_PARITY_EXPECTED to the JSON exported by the TypeScript parity test.
 */
class PublicAiParityTest {
    private static final ObjectMapper JSON = new ObjectMapper();

    @Test
    void javaDecisionsMatchSharedTypeScriptGoldenVectors() throws Exception {
        String vectorsPath = System.getenv("AI_PARITY_VECTORS");
        String expectedPath = System.getenv("AI_PARITY_EXPECTED");
        assumeTrue(vectorsPath != null && expectedPath != null,
            "set AI_PARITY_VECTORS and AI_PARITY_EXPECTED to enable cross-repository parity");

        JsonNode vectors = JSON.readTree(Files.readString(Path.of(vectorsPath)));
        JsonNode expected = JSON.readTree(Files.readString(Path.of(expectedPath)));
        ArrayNode actual = JSON.createArrayNode();

        for (JsonNode vector : vectors) {
            List<PublicAiBrain.Observation> shots = new ArrayList<>();
            for (JsonNode shot : vector.path("shots")) {
                shots.add(new PublicAiBrain.Observation(
                    shot.path("row").asInt(),
                    shot.path("col").asInt(),
                    PublicAiBrain.Outcome.valueOf(shot.path("result").asText().toUpperCase())));
            }
            for (PublicAiBrain.Difficulty difficulty : PublicAiBrain.Difficulty.values()) {
                for (int budget : new int[]{0, 12_000}) {
                    PublicAiBrain.Decision decision = PublicAiBrain.chooseShot(
                        vector.path("boardSize").asInt(),
                        vector.path("planeCount").asInt(),
                        shots,
                        difficulty,
                        vector.path("seed").asLong(),
                        budget,
                        40,
                        () -> 0L);
                    ObjectNode item = actual.addObject();
                    item.put("name", vector.path("name").asText());
                    String level = difficulty.name().charAt(0)
                        + difficulty.name().substring(1).toLowerCase();
                    item.put("level", level);
                    item.put("budget", budget);
                    if (decision.cell() == null) {
                        item.putNull("cell");
                    } else {
                        ObjectNode cell = item.putObject("cell");
                        cell.put("row", decision.cell().row());
                        cell.put("col", decision.cell().col());
                    }
                    item.put("fallback", decision.fallback());
                    item.put("layouts", decision.layouts());
                }
            }
        }

        assertEquals(expected, actual,
            "Java and TypeScript must agree on cell, fallback flag, and enumerated layout count");
    }
}
