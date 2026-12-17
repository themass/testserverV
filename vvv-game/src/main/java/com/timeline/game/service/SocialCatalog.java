package com.timeline.game.service;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * 局内社交准入目录（2026-12-17 社交协议）。与 packages/shared/src/social.ts 同构；
 * 服务端只信这里的 kind/tone/targetMode/durationMs/cooldownMs，客户端只传 entryId。
 */
public final class SocialCatalog {
    public static final long RATE_WINDOW_MS = 60_000;
    public static final int RATE_LIMIT = 6;

    public record Entry(String entryId, String kind, String tone, String targetMode,
                        int durationMs, int cooldownMs, String variant) {}

    private static final Map<String, Entry> ENTRIES = new LinkedHashMap<>();
    private static void add(String id, String kind, String tone, String targetMode,
                            int durationMs, int cooldownMs, String variant) {
        ENTRIES.put(id, new Entry(id, kind, tone, targetMode, durationMs, cooldownMs, variant));
    }
    static {
        add("quick.hurry", "quick_message", "teasing", "none", 2200, 1500, "bubble_v1");
        add("quick.nice_shot", "quick_message", "friendly", "none", 2200, 1500, "bubble_v1");
        add("quick.almost", "quick_message", "friendly", "none", 2200, 1500, "bubble_v1");
        add("quick.thinking", "quick_message", "friendly", "none", 2200, 1500, "bubble_v1");
        add("quick.good_game", "quick_message", "friendly", "none", 2200, 1500, "bubble_v1");
        add("quick.rematch", "quick_message", "friendly", "none", 2200, 1500, "bubble_v1");
        add("quick.hidden", "quick_message", "teasing", "none", 2200, 1500, "bubble_v1");
        add("quick.good_luck", "quick_message", "friendly", "none", 2200, 1500, "bubble_v1");
        add("interaction.water", "interaction", "teasing", "single", 1050, 2000, "water_v1");
        add("interaction.snowball", "interaction", "teasing", "single", 960, 2000, "snow_v1");
        add("interaction.rock", "interaction", "rowdy", "single", 900, 2000, "rock_v1");
        add("interaction.flower", "interaction", "friendly", "none", 1180, 2000, "flower_v1");
        add("interaction.heart", "interaction", "friendly", "single", 1120, 2000, "heart_v1");
    }

    private SocialCatalog() {}

    public static Entry find(String entryId) {
        return entryId == null ? null : ENTRIES.get(entryId);
    }
}
