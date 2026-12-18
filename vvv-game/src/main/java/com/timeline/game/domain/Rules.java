package com.timeline.game.domain;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * 纯函数几何与弹道判定（TS packages/shared/src/rules.ts 直译）。
 * 无 IO、无时间、无随机——因此可被确定性测试。
 * 所有涉及棋盘尺寸的函数都必须接受 boardSize 参数，不得读常量（spec §四、§十五）。
 */
public final class Rules {

    private Rules() {}

    /**
     * 格子坐标。摆放阶段的机头格额外携带 rotation（0/45/.../315 顺时针，默认 0，共 8 方向），
     * 与 TS 侧 PlanePlacement.rotation 对齐；炮弹坐标不使用 rotation。
     */
    public static final class Cell {
        private final int row;
        private final int col;
        private final int rotation;

        public Cell(int row, int col) { this(row, col, 0); }

        public Cell(int row, int col, int rotation) {
            this.row = row;
            this.col = col;
            this.rotation = rotation;
        }

        public int row() { return row; }
        public int col() { return col; }
        public int rotation() { return rotation; }
        public String key() { return row + "," + col; }

        @Override
        public boolean equals(Object other) {
            return other instanceof Cell c && row == c.row && col == c.col && rotation == c.rotation;
        }

        @Override
        public int hashCode() { return java.util.Objects.hash(row, col, rotation); }

        @Override
        public String toString() { return "Cell(" + row + "," + col + (rotation == 0 ? "" : ",r" + rotation) + ")"; }
    }

    public record Plane(String id, Cell head) {}

    public static boolean isRotation(int rotation) {
        return rotation == 0 || rotation == 45 || rotation == 90 || rotation == 135
            || rotation == 180 || rotation == 225 || rotation == 270 || rotation == 315;
    }

    /** 3×3 占位框左上角格（head 是机鼻，正方向落边中格、斜方向落角格）。 */
    public static Cell blockAnchor(Cell head, int rotation) {
        return switch (rotation) {
            case 45 -> new Cell(head.row(), head.col() - 2, rotation);
            case 90 -> new Cell(head.row() - 1, head.col() - 2, rotation);
            case 135 -> new Cell(head.row() - 2, head.col() - 2, rotation);
            case 180 -> new Cell(head.row() - 2, head.col() - 1, rotation);
            case 225 -> new Cell(head.row() - 2, head.col(), rotation);
            case 270 -> new Cell(head.row() - 1, head.col(), rotation);
            case 315 -> new Cell(head.row(), head.col(), rotation);
            default -> new Cell(head.row(), head.col() - 1, rotation);
        };
    }

    /** 给定 3×3 占位框左上角与朝向，返回机鼻格。 */
    public static Cell headOfBlock(Cell anchor, int rotation) {
        return switch (rotation) {
            case 45 -> new Cell(anchor.row(), anchor.col() + 2, rotation);
            case 90 -> new Cell(anchor.row() + 1, anchor.col() + 2, rotation);
            case 135 -> new Cell(anchor.row() + 2, anchor.col() + 2, rotation);
            case 180 -> new Cell(anchor.row() + 2, anchor.col() + 1, rotation);
            case 225 -> new Cell(anchor.row() + 2, anchor.col(), rotation);
            case 270 -> new Cell(anchor.row() + 1, anchor.col(), rotation);
            case 315 -> new Cell(anchor.row(), anchor.col(), rotation);
            default -> new Cell(anchor.row(), anchor.col() + 1, rotation);
        };
    }

    /** 原地旋转：保持 3×3 占位框不动，只换机鼻格和朝向。 */
    public static Cell rotatePlacement(Cell head, int rotation) {
        Cell anchor = blockAnchor(head, head.rotation());
        return headOfBlock(anchor, rotation);
    }

    /** 按 head 自带的 rotation 展开 9 格。 */
    public static List<Cell> cellsOfPlane(Cell head) {
        return cellsOfPlane(head, head.rotation());
    }

    /**
     * 一架飞机的 9 格：机鼻位于 3×3 对应朝向的边中格或角格（0° 朝上为顶边中格）。
     * 不检查越界——越界由 checkPlacement 负责。
     */
    public static List<Cell> cellsOfPlane(Cell head, int rotation) {
        if (!isRotation(rotation)) throw new IllegalArgumentException("invalid rotation: " + rotation);
        Cell anchor = blockAnchor(head, rotation);
        List<Cell> cells = new ArrayList<>(9);
        for (int row = anchor.row(); row <= anchor.row() + 2; row++) {
            for (int col = anchor.col(); col <= anchor.col() + 2; col++) {
                cells.add(new Cell(row, col));
            }
        }
        return cells;
    }

    /** 机头是否能让整架飞机落在棋盘内（使用 head 自带的 rotation）。 */
    public static boolean isPlacementValid(Cell head, int boardSize) {
        return isPlacementValid(head, head.rotation(), boardSize);
    }

    /** 机头是否能让整架飞机落在棋盘内（3×3 占位框四边都在 boardSize 内）。 */
    public static boolean isPlacementValid(Cell head, int rotation, int boardSize) {
        if (!isRotation(rotation)) return false;
        Cell anchor = blockAnchor(head, rotation);
        return anchor.row() >= 0 && anchor.row() <= boardSize - 3
            && anchor.col() >= 0 && anchor.col() <= boardSize - 3;
    }

    public enum PlacementReason { COUNT, OUT_OF_BOUNDS, OVERLAP }

    public record PlacementCheck(boolean ok, PlacementReason reason) {
        public static final PlacementCheck OK = new PlacementCheck(true, null);
        static PlacementCheck fail(PlacementReason r) { return new PlacementCheck(false, r); }
    }

    /** 校验一组机头。检查顺序即优先级：count → outOfBounds → overlap。 */
    public static PlacementCheck checkPlacement(List<Cell> heads, int boardSize, int planeCount) {
        if (heads.size() != planeCount) return PlacementCheck.fail(PlacementReason.COUNT);

        for (Cell head : heads) {
            if (!isRotation(head.rotation()) || !isPlacementValid(head, boardSize)) {
                return PlacementCheck.fail(PlacementReason.OUT_OF_BOUNDS);
            }
        }

        Set<String> seen = new LinkedHashSet<>();
        for (Cell head : heads) {
            for (Cell cell : cellsOfPlane(head)) {
                if (!seen.add(cell.key())) return PlacementCheck.fail(PlacementReason.OVERLAP);
            }
        }
        return PlacementCheck.OK;
    }

    public enum ShotResult { MISS, BODY, HEAD }

    public record ShotResolution(ShotResult result, String planeId) {
        public static final ShotResolution MISS = new ShotResolution(ShotResult.MISS, null);
    }

    /**
     * 一炮打在 planes 上的结果。
     * 必须先判机头再判机身：机头本身也包含在 cellsOfPlane 的 9 格里，顺序反了会把机头误判成 body。
     */
    public static ShotResolution resolveShot(List<Plane> planes, Cell cell) {
        String target = cell.key();
        for (Plane plane : planes) {
            if (plane.head().key().equals(target)) return new ShotResolution(ShotResult.HEAD, plane.id());
        }
        for (Plane plane : planes) {
            for (Cell c : cellsOfPlane(plane.head())) {
                if (c.key().equals(target)) return new ShotResolution(ShotResult.BODY, plane.id());
            }
        }
        return ShotResolution.MISS;
    }

    /**
     * 由已命中的机身格推导可能的机头位置：能覆盖该格的合法机头（不含命中格自身）。
     * 多个命中取交集；无命中时返回全部合法位置。
     */
    public static List<Cell> candidateHeads(List<Cell> bodyHits, int boardSize) {
        List<Cell> candidates = new ArrayList<>();
        for (int row = 0; row <= boardSize - 3; row++) {
            for (int col = 1; col <= boardSize - 2; col++) {
                candidates.add(new Cell(row, col));
            }
        }
        for (Cell hit : bodyHits) {
            String hitKey = hit.key();
            candidates = candidates.stream()
                .filter(h -> !h.key().equals(hitKey)
                    && cellsOfPlane(h).stream().anyMatch(c -> c.key().equals(hitKey)))
                .toList();
            if (candidates.isEmpty()) break;
        }
        return candidates;
    }

    /** 所有飞机都被击落 ⇒ 该方输。空列表视为已结束（防御性）。 */
    public static boolean isAllPlanesDestroyed(List<Plane> planes, List<String> destroyedPlaneIds) {
        return planes.stream().allMatch(p -> destroyedPlaneIds.contains(p.id()));
    }

    /** 这一格是否已经打过。 */
    public static boolean isRepeatShot(Set<String> shotKeys, Cell cell) {
        return shotKeys.contains(cell.key());
    }

    /** 棋盘上所有未打过的格子。用于超时代打。 */
    public static List<Cell> unshotCells(int boardSize, Set<String> shotKeys) {
        List<Cell> out = new ArrayList<>();
        for (int row = 0; row < boardSize; row++) {
            for (int col = 0; col < boardSize; col++) {
                if (!shotKeys.contains(row + "," + col)) out.add(new Cell(row, col));
            }
        }
        return out;
    }
}
