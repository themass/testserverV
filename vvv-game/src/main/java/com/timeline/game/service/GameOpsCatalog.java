package com.timeline.game.service;

import com.timeline.game.persistence.GameOpsMapper;

import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicLong;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * 运营目录的内存快照（spec §5.2/§5.3）：场地（venue）与规则预设（rule_preset）。
 *
 * 读路径（Hub 扣费、大厅 GET /venues、admin 列表）全部走本类的不可变快照，
 * 打 DB 只发生在 refresh()——由 maybeRefresh 按 refreshMs 闸门驱动（Hub tick 每拍调一次），
 * admin 写成功后调 refresh() 立即生效（GameOpsCatalogTest 钉住这两条腿）。
 *
 * 快照原子替换（volatile 指向整不可变 Map），tick 线程与 WS 线程并发读安全。
 * venue() 返回 null = 无行或已停用：queue.join 据此回 VENUE_CLOSED（R1/R4）。
 */
public final class GameOpsCatalog {

    public record Venue(int capacity, String presetId, String ticketId, String label,
                        int fee, int reward, boolean enabled, int sortOrder) {}

    public record Preset(String id, String label, int boardSize, int planeCount,
                         int turnSeconds, boolean hintAllowed, boolean enabled) {}

    /** 闯关关卡行（V005 种子，封闭 1..20；R5：关卡即玩法内容，admin 不编辑）。 */
    public record CampaignLevel(int seq, int chapter, String label, int boardSize, int planeCount,
                                int turnSeconds, boolean hintAllowed, String botTier, int rewardCoins) {}

    private record Snapshot(List<Venue> venues, List<Venue> open, Map<String, Venue> byKey,
                            List<Preset> presets, List<CampaignLevel> campaignLevels) {}

    private static String key(int capacity, String presetId, String ticketId) {
        return capacity + ":" + presetId + ":" + ticketId;
    }

    private final GameOpsMapper mapper;
    private final long refreshMs;
    private final AtomicLong lastRefreshMs = new AtomicLong(0); // 0 ⇒ 构造后首次 maybeRefresh 必刷
    private volatile Snapshot snap = new Snapshot(List.of(), List.of(), Map.of(), List.of(), List.of());

    public GameOpsCatalog(GameOpsMapper mapper, long refreshMs) {
        this.mapper = mapper;
        this.refreshMs = refreshMs;
        refresh();
    }

    /** 全量重载并原子替换快照。单飞即可：tick 单线程 + admin 写后串行，无并发刷新需求。 */
    public void refresh() {
        List<Venue> venues = mapper.venues().stream()
            .map(r -> new Venue(r.capacity(), r.preset(), r.ticket(), r.label(),
                r.fee(), r.reward(), r.enabled() != 0, r.sortOrder()))
            .collect(Collectors.toUnmodifiableList());
        List<Preset> presets = mapper.presets().stream()
            .map(r -> new Preset(r.id(), r.label(), r.boardSize(), r.planeCount(),
                r.turnSeconds(), r.hintAllowed() != 0, r.enabled() != 0))
            .collect(Collectors.toUnmodifiableList());
        // preset 停用级联其 venue（§5.3"被引用时禁删只停"的执行方式）：
        // 目录里场地可进 = 行 enabled 且其 preset enabled。
        var presetOn = presets.stream().filter(Preset::enabled)
            .map(Preset::id).collect(Collectors.toUnmodifiableSet());
        // 键唯一性由 uk_game_venue 保证；(capacity,preset,ticket) 三元组与 Matchmaking.QueueKey 同形（R1）。
        Map<String, Venue> byKey = venues.stream()
            .filter(v -> v.enabled() && presetOn.contains(v.presetId()))
            .collect(Collectors.toUnmodifiableMap(
                v -> key(v.capacity(), v.presetId(), v.ticketId()), Function.identity()));
        this.snap = new Snapshot(venues,
            venues.stream().filter(v -> v.enabled() && presetOn.contains(v.presetId()))
                .collect(Collectors.toUnmodifiableList()),
            byKey, presets,
            mapper.campaignLevels().stream()
                .map(r -> new CampaignLevel(r.seq(), r.chapter(), r.label(), r.boardSize(),
                    r.planeCount(), r.turnSeconds(), r.hintAllowed() != 0, r.botTier(),
                    r.rewardCoins()))
                .collect(Collectors.toUnmodifiableList()));
    }

    /** 距上次重载 >= refreshMs 才刷（Hub tick 每拍调；返回是否刷了，测试与日志用）。 */
    public boolean maybeRefresh(long nowMs) {
        long prev = lastRefreshMs.get();
        if (nowMs - prev < refreshMs) return false;
        // 弱 CAS：两线程同时到点也只是一起刷同一份新数据，不损坏快照
        lastRefreshMs.compareAndSet(prev, nowMs);
        refresh();
        return true;
    }

    /** 可进场地（行启用且其 preset 启用），sort_order 升序（大厅展示）。 */
    public List<Venue> venues() {
        return snap.open;
    }

    /** 全量场地行（含停用）——admin 列表用（§5.4：要看到停用行才能恢复）。 */
    public List<Venue> allVenues() {
        return snap.venues;
    }

    /** 解析三元组；无行或停用（含 preset 级联）→ null（queue.join 回 VENUE_CLOSED）。 */
    public Venue venue(int capacity, String presetId, String ticketId) {
        return snap.byKey.get(key(capacity, presetId, ticketId));
    }

    public List<Preset> presets() {
        return snap.presets;
    }

    /** 按 id 取预设行（含停用；Hub 成桌取规则用——停用与否由 venue 门把关）。 */
    public Preset preset(String id) {
        for (Preset p : snap.presets) if (p.id().equals(id)) return p;
        return null;
    }

    public long refreshMs() {
        return refreshMs;
    }

    /** 关卡目录（seq 升序，封闭种子 1..20）。 */
    public List<CampaignLevel> campaignLevels() {
        return snap.campaignLevels;
    }

    /** 按 seq 取关卡；不在 1..20 → null（campaign.start 拒绝）。 */
    public CampaignLevel campaignLevel(int seq) {
        for (CampaignLevel l : snap.campaignLevels) if (l.seq() == seq) return l;
        return null;
    }
}
