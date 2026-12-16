package com.timeline.game.service;

import com.timeline.game.domain.Rules;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.concurrent.atomic.AtomicLong;

import static org.junit.jupiter.api.Assertions.*;

class PublicAiBrainTest {
    private static PublicAiBrain.Observation miss(int row, int col) {
        return new PublicAiBrain.Observation(row, col, PublicAiBrain.Outcome.MISS);
    }
    private static PublicAiBrain.Observation body(int row, int col) {
        return new PublicAiBrain.Observation(row, col, PublicAiBrain.Outcome.BODY);
    }
    private static PublicAiBrain.Observation head(int row, int col) {
        return new PublicAiBrain.Observation(row, col, PublicAiBrain.Outcome.HEAD);
    }

    @Test
    void fourLevelsReturnDeterministicLegalUnshotMovesFromPublicHistory() {
        List<PublicAiBrain.Observation> shots = List.of(body(0, 0), miss(7, 7));
        for (PublicAiBrain.Difficulty difficulty : PublicAiBrain.Difficulty.values()) {
            var first = PublicAiBrain.chooseShot(8, 1, shots, difficulty, 42, 12_000, 40);
            var second = PublicAiBrain.chooseShot(8, 1, shots, difficulty, 42, 12_000, 40);
            assertEquals(first, second);
            assertNotNull(first.cell());
            assertTrue(first.cell().row() >= 0 && first.cell().row() < 8);
            assertTrue(first.cell().col() >= 0 && first.cell().col() < 8);
            assertFalse(shots.stream().anyMatch(s -> s.row() == first.cell().row()
                && s.col() == first.cell().col()));
        }
    }

    @Test
    void publicBodyAndMissConstraintsCanForceTheOnlyRemainingHead() {
        // The only legal head whose 3x3 body contains (4,4) is (5,5).
        List<PublicAiBrain.Observation> shots = List.of(
            body(4, 4), miss(3, 3), miss(3, 4), miss(3, 5), miss(4, 3), miss(5, 3));
        var result = PublicAiBrain.chooseShot(8, 1, shots,
            PublicAiBrain.Difficulty.ACE, 7, 12_000, 40);
        assertEquals(new Rules.Cell(5, 5), result.cell());
    }

    @Test
    void allRevealedHeadsEndTheSearchWithoutAnotherShot() {
        var result = PublicAiBrain.chooseShot(8, 1, List.of(head(2, 2)),
            PublicAiBrain.Difficulty.OVERLORD, 9, 12_000, 40);
        assertNull(result.cell());
        assertEquals(0, result.layouts());
    }

    @Test
    void zeroTimeBudgetReturnsASeededLegalFallback() {
        var result = PublicAiBrain.chooseShot(8, 1, List.of(),
            PublicAiBrain.Difficulty.ACE, 77, 12_000, 0);
        assertTrue(result.fallback());
        assertNotNull(result.cell());
    }

    @Test
    void wallClockExpiryDuringSearchFallsBackWithoutReadingHiddenState() {
        AtomicLong clock = new AtomicLong();
        var result = PublicAiBrain.chooseShot(14, 3, List.of(),
            PublicAiBrain.Difficulty.OVERLORD, 91, 100_000, 1,
            () -> clock.getAndAdd(2_000_000L));
        assertTrue(result.fallback());
        assertNotNull(result.cell());
    }

    @Test
    void rejectsConflictingOrImpossiblePublicObservations() {
        assertThrows(IllegalArgumentException.class, () -> PublicAiBrain.chooseShot(8, 1,
            List.of(miss(2, 2), body(2, 2)), PublicAiBrain.Difficulty.ACE, 1, 100, 40));
        assertThrows(IllegalArgumentException.class, () -> PublicAiBrain.chooseShot(8, 1,
            List.of(head(0, 0)), PublicAiBrain.Difficulty.ACE, 1, 100, 40));
    }
}
