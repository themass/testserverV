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
        // 机头在机鼻：机身 (4,4) 配合周围未命中，唯一候选机头是 (2,4)。
        List<PublicAiBrain.Observation> shots = List.of(
            body(4, 4), miss(2, 2), miss(2, 6), miss(5, 3), miss(4, 2), miss(5, 5), miss(3, 6));
        var result = PublicAiBrain.chooseShot(8, 1, shots,
            PublicAiBrain.Difficulty.ACE, 7, 12_000, 40);
        assertEquals(new Rules.Cell(2, 4), result.cell());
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
        // 8 方向后 (0,0) 可以是 315° 的角机头，合法且不再抛错
        assertNull(PublicAiBrain.chooseShot(8, 1, List.of(head(0, 0)),
            PublicAiBrain.Difficulty.ACE, 1, 100, 40).cell());
        // 机头周围全是未命中，没有任何 3×3 占位能避开，才判定为不可能
        List<PublicAiBrain.Observation> blocked = List.of(head(2, 2),
            miss(1, 1), miss(1, 2), miss(1, 3), miss(2, 1), miss(2, 3),
            miss(3, 1), miss(3, 2), miss(3, 3));
        assertThrows(IllegalArgumentException.class, () -> PublicAiBrain.chooseShot(8, 1,
            blocked, PublicAiBrain.Difficulty.ACE, 1, 100, 40));
    }
}
