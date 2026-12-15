package com.timeline.game.service;

import org.junit.jupiter.api.Test;
import java.util.List;
import static org.junit.jupiter.api.Assertions.*;

class PublicAiEliteHeatmapTest {
    @Test
    void eliteUsesDeterministicPublicHeatmapAndNeverRepeatsAShot() {
        var observations = List.of(new PublicAiBrain.Observation(3, 3, PublicAiBrain.Outcome.BODY));
        var first = PublicAiBrain.chooseShot(8, 1, observations,
            PublicAiBrain.Difficulty.ELITE, 73, 12_000, 35, new java.util.concurrent.atomic.AtomicLong()::getAndAdd);
        var second = PublicAiBrain.chooseShot(8, 1, observations,
            PublicAiBrain.Difficulty.ELITE, 73, 12_000, 35, new java.util.concurrent.atomic.AtomicLong()::getAndAdd);
        assertEquals(first.cell(), second.cell());
        assertNotNull(first.cell());
        assertFalse(first.fallback());
        assertFalse(first.cell().row() == 3 && first.cell().col() == 3);
    }
}
