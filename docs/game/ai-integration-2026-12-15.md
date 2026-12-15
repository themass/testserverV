# Plane Duel Java AI integration — 2026-12-15

## Scope and branch

- Repository: `themass/testserverV`
- Base: `testjava_springboot`
- Work branch: `feat/plane-duel-ai-java`
- No merge, deployment, or production release is performed.
- The Java bot receives only its own outgoing public shot history for the current duel. The AI API accepts a narrow list of `Observation(row,col,outcome)`; it has no `GameView`, placement, incoming-shot, or engine-layout argument.

## Implemented in this increment

1. Added `PublicAiBrain` with Rookie, Elite, Ace, and Overlord difficulty levels.
2. Added deterministic seeded selection, public miss/body/head validation, legal unshot-cell selection, candidate placement constraints, bounded global layout enumeration, probability heatmap scoring, entropy scoring, and Overlord's bounded second-shot lookahead.
3. Added a wall-clock budget with deterministic fallback. The AI never receives hidden plane coordinates or incoming shots.
4. Added an explicit `BotPlayer` constructor separating AI difficulty from the map preset. Duel bots route through the public-observation AI; melee bots retain the existing multi-target heuristic until a target-isolated melee policy is implemented.
5. Wired practice bot preset defaults to Rookie/Elite/Ace/Overlord respectively. The explicit constructor allows later API-level difficulty/rules separation without coupling the algorithm to a preset.

## Tests added; deliberately not executed during continuous development

- Four-level deterministic/legal move coverage.
- Forced head deduction from public body and miss observations.
- Terminal state when all heads are publicly revealed.
- Zero-budget and injected-clock timeout fallback.
- Conflicting/impossible public observation rejection.

Per the requested workflow, no unit tests, type checks, builds, or CI-gating runs were started during this development increment. The test matrix is reserved for the final freeze.

## Remaining

- Expose independent `aiDifficulty` in practice-room command/config instead of deriving the default from the current preset.
- Add shared TS/Dart/Java golden vectors and verify exact seeded parity (current Java PRNG and tie ordering are deterministic but not yet proven byte-for-byte equal).
- Add target-isolated public-observation policy for Melee rather than using the legacy multi-target heuristic.
- Expand benchmark corpus across all rule presets and calibrate level separation.
- Freeze features, then run Maven unit tests, parity, module build, integration tests, and platform acceptance once.


## Follow-up increment — independent practice tier and target-isolated Melee

- `practice.create` accepts optional `aiDifficulty` values `ROOKIE`, `ELITE`, `ACE`, `OVERLORD`; map/rules `preset` remains independent. Omission preserves the prior preset-to-tier default; invalid values return `BAD_SHAPE`.
- Updated `docs/game/protocol.md` to describe the additive request field.
- Melee bots now partition their own public `TargetShot` observations by `targetId`, run the AI independently for each living target, and vote across target-local recommendations. Conflicting outcomes at the same coordinate on different boards are not merged into one impossible observation set.
- Added regression test source covering the same coordinate being a miss against one target and a body hit against another.
- Commits: `8370af4` (practice API), `7b8a622` (practice API test), `cdefe08` (protocol docs), `2accdf0` (Melee target isolation), `e52fef0` (Melee test).
- Tests remain intentionally unexecuted until feature freeze.


## Melee target-isolation hardening — 2026-12-15

- Removed the legacy whole-view `BotBrain.chooseShot(view, ...)` fallback from the four-level Melee path. That fallback could combine identical coordinates observed against different opponents after target-local AI had no vote.
- A Melee decision now comes only from target-local public histories. If no living target yields a legal decision, the AI returns no fire command rather than silently mixing target boards.
- Added a regression case where each target has independently revealed all heads; the bot must not issue a move by merging those observations.
- Tests added but not run during continuous development. Final Maven and cross-language parity matrix remains pending.


## Shared TS/Dart/Java parity harness

- Added `PublicAiParityTest`, which reads the exact shared JSON input corpus and the TypeScript-exported expected decisions through environment-provided paths.
- The Java comparison covers all four difficulty tiers and both node budgets, comparing chosen cell, fallback status, and enumerated layout count.
- The AI branch parity script now optionally invokes the Java Maven test when `PLANE_DUEL_JAVA_REPO` points to a checkout of `testserverV` on `feat/plane-duel-ai-java`. TS remains the source of expected vectors; Dart and Java compare against the same export.
- The parity harness has not been executed during the continuous-development phase. The final freeze must run it with the Java checkout path configured.


## Reproducible Java difficulty benchmark

- Added `PublicAiBenchmarkTest` to simulate public-information games across every shipped Java rules preset (BEGINNER/STANDARD/ADVANCED/EXPERT) and all four AI tiers.
- Hidden layouts are generated exclusively inside the benchmark harness with a seeded RNG and validated by the authoritative placement rules; only shot outcomes are passed to `PublicAiBrain`.
- The benchmark records per-seed shot counts and per-tier means as JSON when `AI_BENCHMARK_OUTPUT` is configured.
- Uses fixed seeds and bounded search budgets for reproducibility and bounded execution.
- Test source is added but not executed during continuous development. Difficulty separation and performance conclusions remain unverified until the final benchmark run.


## Benchmark reporting refinement

- Extended the Java difficulty benchmark report with min/max, p50 and p95 shot counts in addition to per-seed results and mean.
- This aligns the Java report shape more closely with the TypeScript benchmark and makes outlier behavior visible.
- Source commit: `c03eb59`.
- Still not executed; no claims about measured difficulty ordering are made before the feature-freeze benchmark.

## 2026-12-16 — Elite local probability heatmap
- Split Rookie and Elite decision paths. Elite now scores unshot cells by votes across candidate plane placements consistent with the strongest unresolved public body evidence; it no longer simply picks a candidate head.
- Kept the implementation within `PublicAiBrain`'s public-observation input boundary. Added a dedicated Java regression-test source for deterministic, legal, non-repeating Elite decisions.
- No tests, typechecks, builds or CI were run during this development increment, per the continuous-development/final-freeze policy. TS/Dart/Java parity remains pending final freeze.
