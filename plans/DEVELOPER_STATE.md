# DEVELOPER_STATE — рабочее состояние разработчика

**Дата checkpoint:** 2026-12-07 (RH-A 02.4x S09.6 positive / controlled-negative / restored runtime complete; Developer closeout; independent QA pending)  
**Роль:** разработчик и соавтор  
**Владелец:** разработчик  
**Последний проверенный main HEAD до STATE-коммита:** `e38ac12e7a1d326b4ca44ca92dc73307c655ce91`  
**Базовый SHA игрового кода C8.1b:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**Игровой кандидат:** единственный patch target `scripts/debug/stress_test.gd`; owner-approved frame-accounting change 02.4r2 (§50), byte-identical in 02.4x. Source SHA-256 `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`, game patch SHA-256 `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`; не интегрирован. Runner revision `DRAFT-02.4x-RH-A-S09-RESTORE-E2E`, ZIP SHA-256 `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf` (5,311,468 B).

> Актуальный технический снимок — §§1–2, 50–63. Исторические checkpoints §§3–62 и raw ZIP не перезаписываются. Предыдущий STATE до обновления сохранён в [commit 4b55e20](https://github.com/Vskurilov/goblin-survivors/blob/4b55e2014a9646d26451c89d25a752d48be4442f/plans/DEVELOPER_STATE.md).

## 1. Текущая позиция

- **Активный срез:** DEV-C8.1b / RH-A / P1, согласованный вариант B по DEC-013 и hardening по §33 с точечным owner-approved producer amendment §50.
- **Стадия:** S01–S08 scoped Developer work complete в согласованных границах. S09.1–S09.5 synthetic executable E2E PASS на 02.4x; 17/17 restore sequences, 51 real child launches, 185/185 pinned offline tests (21 modules) на Linux и owner Windows; S07 548 hashes PASS (§61–62). S09.6a Design approved; S09.6b Positive Runtime PASS; S09.6c Controlled Negative Runtime PASS (expected fail-closed); S09.6d Restored Runtime Developer disposition PASS_WITH_ENVIRONMENT_VARIANCE. S09.6e Developer Closeout complete (§63). **Developer-scoped S09 work complete; independent QA re-audit pending.** RH-A/C8.1b remain OPEN / NOT ACCEPTED.
- **S09.6d variance:** raw outer wrapper remains `BLOCKED_OR_FAILED` with `ValueError: runtime environment differs`; strict comparison stopped on NVIDIA `driver_info`. Positive/negative captured `32.0.16.1088`; restored captured `32.0.16.2147`. Owner reported updating drivers. Developer classifies restored runtime as `PASS_WITH_ENVIRONMENT_VARIANCE`; raw report is not rewritten and phases are not a same-driver Performance comparison.
- **Historical controls:** RES-014 scoped QA PASS WITH RISKS; historical Full FAIL_STRICT; DEBT-QA-003 OPEN. R05 deferred RH-B. R14/R15 remain PARTIAL/open pending correction or explicit owner decision. S03/S04/S05/S08 retain QA-documented PARTIAL limits.
- **Scope:** debug stress infrastructure and external reproducible A/B harness; no gameplay, C++, DLLs, scenes, resources, frozen traces, weakened QA assertions or owner checkout modifications in S09.6. Further producer/Runner changes require separate authorization.
- **Claims not made:** Performance, Release, strict parity, full regression, natural-spawner endurance, integration, owner acceptance and 60 FPS are NOT established. `all_frame_budget_status=UNVERIFIED_NO_ALL_FRAME_SIDECAR`; runtime identity remains targeted/diagnostic (`trusted_identity=null`).
- **Next gate:** independent QA re-audit exact S09.6 evidence and publish its own follow-up. Owner decision remains required for R14/R15 disposition and Performance gate treatment. QA-C8.1b-RH-A-002 verdict remains BLOCKED / RH-A OPEN; Developer does not edit QA or coordination files.

## 2. Активная задача

- **ID:** DEV-C8.1b / RH-A; Developer owns implementation and `plans/DEVELOPER_STATE.md` only. Coordinator owns `coordination/`; QA owns `qa/` and verdict; owner integrates and accepts.
- **Точный кандидат:** game base `bbe494e7ba127b560aba87d233551e53f1ab78de`; only game patch target `scripts/debug/stress_test.gd`; source/patch hashes above. Runner 02.4x SHA `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf`; external S07 verifier SHA `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b`.
- **Зависимости:** S09 scoped Developer work complete; independent QA re-audit pending. R14/R15 owner decision pending. R05 remains separate RH-B; DEBT-QA-003 OPEN; historical Full FAIL_STRICT. No automatic repeat 185/185, Full, Endurance, Extended or Performance absent a path-specific reason.
- **Developer handoff:** [S09.6-FINAL-DEVELOPER-HANDOFF-RU](https://docs.google.com/document/d/1ium7y1korqmAqTEUSjCRoaSQSWNPXI5A5IXwPROjJPs/edit?usp=drivesdk); [ARC-C8.1b-DEV-001 S09.6 manifest](https://docs.google.com/document/d/15a018_Hyqj-xZst9y0vZP22C18gCy8j-0F57dHL7gvg/edit?usp=drivesdk). Binary handoff ZIP SHA `9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8`, 6,630,579 B, ZIP CRC PASS, 10/10 internal hashes PASS; personal Library `/Beardnhorde/RH-A-Handoffs/`, ID `libfile_3483f37113d48191ba8bf7666b8d46dd`, byte-exact readback PASS. Standalone report Library ID `libfile_5cba7c2375188191b519ab7cb2ba85bc`, byte-exact readback PASS. Canonical Google Drive binary ZIP registration/readback NOT DONE; archive status PARTIAL and coordinator registration required.
- **Continuity:** §§54–63. S09.6 handoff and evidence manifest are in canonical Drive `03_DEVELOPMENT/Handoffs` as native Docs; raw evidence bundle is preserved in personal Library and linked by its exact ID/hash in the manifest.

## 3. Последняя завершённая контрольная точка

### Draft-02.4c Windows Extended — PASS

- **Run ID:** `20261204-133751-065`.
- **Evidence:** `C8.1b-draft02-evidence(3).zip`, 198,700 bytes, SHA-256 `992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b`.
- ZIP CRC: PASS; internal `SHA256SUMS.txt`: 166/166 PASS.
- Runner revision: `DRAFT-02.4c-INTERACTIVE-CONTEXT-SEED-FIX`.
- Report status: `PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY`.
- Environment: Windows 11 build 22631; Godot `4.6.3.stable.steam.7d41c59c4`; editor/debug executable; Intel Core i5-9400F, 6 cores; headless Mobile renderer / D3D12. No Release proof.
- Base import/parse and candidate import/parse: PASS. Reference byte-exact: PASS.
- Checks: 27 PASS, 4 EXPECTED_FAIL_CLEAN, 1 PASS_BYTE_EXACT. All 31 Godot logs scanned: zero SCRIPT ERROR; four ERROR entries are the intended negative setup rejections; Interactive logs contain only the expected warning rejecting live scenario/backend/seed changes.
- Interactive Native: PASS, process exit 0, no timeout, 10 CSV rows, 298 tick-frame sidecar samples.
- Interactive GDScript: PASS, process exit 0, no timeout, 10 CSV rows, 298 tick-frame sidecar samples.
- Both sidecars contain only seed 7 and correct backend labels. Both probes report seven valid live updates. Scenario/backend/seed hot-change attempt was rejected; original backend and seed restored; revision did not increment for rejected change.
- Functional checks evidenced by probe: crowd 12→24→8→15; reduction despawn did not add kills/deaths/XP/gems; seven-slot weighted Custom pool included all six unique EnemyData resources; arrows 0→10→0; health/camera/threat/spawner/profiling changes applied; profiling/spawner reset; default health/threat restored; stop completed; no runtime abort.
- Interactive frame summaries are descriptive smoke measurements only, not performance verdicts: Native tick-frame P50/P95/P99/max = 0.297/0.823/1.140/12.224 ms; GDScript = 0.429/0.601/0.763/12.317 ms. No 60 FPS or performance conclusion is drawn.
- `same_backend`, `strict_cross_backend`, `known_baseline_exact`: NOT_RUN in this suite.
- Source inventory base/candidate: exactly one differing tracked path, `scripts/debug/stress_test.gd`; candidate hash matches the reference. No C++, DLL, Main.tscn, stress_test.tscn, resources or production gameplay changes.
- Runner created disposable base/candidate Git archive copies. At preflight the supplied checkout already had `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, and untracked `C8.1-profiling.patch`; these were recorded, not overwritten or reset. Candidate patch did not target these paths.
- Extended/Performance raw evidence is preserved in developer-owned 03_DEVELOPMENT/Handoffs with verified Drive readback; QA-owned 02_QA archive/manifest and independent QA remain separate QA responsibilities. Endurance evidence remains a separate CHAT-LOCAL artifact.

### Draft-02.4c Windows Performance — MEASURED_NOT_A_PERFORMANCE_VERDICT

- **Run ID:** `20261204-140328-230`; metadata timestamp `2026-12-04T11:03:29Z` (14:03:29 +03).
- **Evidence:** `C8.1b-draft02-evidence(4).zip`, 234,209 bytes, SHA-256 `6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503`.
- ZIP: 138 entries; CRC PASS; `SHA256SUMS.txt`: 137/137 PASS. Separate root manifest is absent; report, metadata, source inventory and path-qualified sums are present.
- Runner revision: `DRAFT-02.4c-INTERACTIVE-CONTEXT-SEED-FIX`; candidate reference byte-exact PASS; game base `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- Environment: Windows 11 build 22631; Godot `4.6.3.stable.steam.7d41c59c4`; DEBUG editor executable (no Release proof); Intel Core i5-9400F / 6 cores; NVIDIA RTX 4060; Mobile renderer / D3D12; 1280×720 window, 640×360 view, VSync off; physics TPS 60.
- Scenario: Historical pool (six enemy resource paths), seed 7; RAMP 1000/2000/3000; 5 game seconds per window; 3 repeats; Native and GDScript; profiling OFF/ON.
- **12/12 Godot processes:** exit code 0, no timeout. Godot logs: no `ERROR`, `SCRIPT ERROR`, parse error or warning. Offline selftest, extended, analysis and interactive tests PASS. Six profile-capture checks PASS; reference PASS_BYTE_EXACT.
- **CSV:** 12 files × 3 rows = 36 completed windows; every row `window_complete=1`, `config_changed=0`. **Frame sidecars:** 12 files × 900 samples; 300 samples per load, seed 7 throughout, backend labels correct.
- Raw tick-frame statistics below are exact over 900 sidecar samples per backend/load/profile OFF. Mean/P99/Max in ms; percentages are exact sample shares.

| Backend | Enemies | Mean tick ms | P99 tick ms | Max tick ms | Tick >16.67 ms | Tick >33.33 ms | All rendered frames >16.67 ms* |
|---|---:|---:|---:|---:|---:|---:|---:|
| Native | 1000 | 4.737 | 9.870 | 11.397 | 0.000% | 0% | 0.000% |
| Native | 2000 | 8.568 | 18.600 | 20.126 | 1.667% | 0% | 0.124% |
| Native | 3000 | 12.443 | 27.992 | 28.994 | 5.222% | 0% | 1.431% |
| GDScript | 1000 | 15.670 | 20.857 | 21.790 | 15.111% | 0% | 7.080% |
| GDScript | 2000 | 39.329 | 44.932 | 46.980 | 100% | 100% | 100% |
| GDScript | 3000 | 66.661 | 73.282 | 74.594 | 100% | 100% | 100% |

\*All-frame percentages are the mean of three per-run window percentages from CSV analysis, not a merged exact frame-sample distribution. Tick percentages are computed from raw tick-frame sidecars.

- Measured simulation speed (mean across repeats): Native ≈1.00× at all three loads; GDScript ≈1.00× / 0.42× / 0.25× at 1000/2000/3000.
- Profiling overhead aggregate: Native mean 0.736% (repeat range 0.596–0.949%); GDScript mean 1.166% (repeat range −0.321–2.070%). Negative repeat is measurement variation, not a claimed optimization.
- **Interpretation:** Native meets the 16.67 ms mean budget at all loads, but at 3000 its tick P99 is 27.992 ms and 5.222% of tick samples exceed 16.67 ms. GDScript fallback is close to the 60 FPS boundary at 1000 and severely exceeds budget at 2000/3000 (all tick samples >33.33 ms). These are measured results on the stated DEBUG/editor machine, not universal hardware guarantees or a performance acceptance verdict.
- Report status remains `MEASURED_NOT_A_PERFORMANCE_VERDICT`; no automatic pass/fail threshold was configured. `same_backend`, `strict_cross_backend`, and `known_baseline_exact` are NOT_RUN in this Performance suite.
- Source inventory Base/Candidate contains exactly one changed tracked path: `scripts/debug/stress_test.gd`. No C++, DLL, Main.tscn, stress_test.tscn, resource or production gameplay changes. Supplied checkout dirty state was preserved: `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, `?? C8.1-profiling.patch`.
- This RAMP-only run is not the full `PERF-PRE-GAMEPLAY-001`: Mixed Horde, synthetic projectile stress and Mass Death are not covered here. The result should inform that later checkpoint, not silently expand C8.1b scope.
### Draft-02.4c Windows Endurance — PASS_ENDURANCE_SMOKE_ONLY

- **Run ID:** `20261204-180723-772`; metadata timestamp `2026-12-04T15:07:25.266806Z` (18:07:25.266806 +03).
- **Evidence:** `C8.1b-draft02-evidence(5).zip`, 463,772 bytes; SHA-256 `46cc1628cb7b3549a6fe8c86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7`.
- ZIP: 62 entries; CRC PASS; `SHA256SUMS.txt`: 61/61 payload files PASS. Separate root manifest is absent.
- Runner revision `DRAFT-02.4c-INTERACTIVE-CONTEXT-SEED-FIX`; report status `PASS_ENDURANCE_SMOKE_ONLY`; candidate reference byte-exact PASS; game base `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- Environment: Windows 11 build 22631; Godot `4.6.3.stable.steam.7d41c59c4`; DEBUG editor executable (no Release proof); Intel Core i5-9400F / 6 cores; NVIDIA RTX 4060; Mobile renderer / D3D12; 1280×720 window, 640×360 view, VSync off; physics TPS 60.
- **Processes:** 8/8 recorded Godot processes (base/candidate import/parse + four Endurance profiles) exit code 0; timeout 0. Godot logs, stdout/stderr scanned: no `ERROR`, `SCRIPT ERROR`, parse error or warning. Offline tests: 39/39 PASS (selftest 12, extended 6, analysis 6, interactive 15).
- **Workload:** Historical Native/GDScript and Current Native/GDScript; 5 game minutes each; 30 × 10-second rows per profile. Four CSVs × 30 rows = 120/120 complete; every row `window_complete=1`, `config_changed=0`, physics TPS 60. Total game time 1,200 seconds; wall time ≈1,199.3 seconds. Four frame sidecars contain 71,991 tick-frame samples total (17,997–17,998 per profile), seed 7 and matching backend labels.
- Raw tick-frame statistics below are exact from sidecars. Mean/P50/P95/P99/Max in ms. Rendered-frame and physics-tick budget shares are distinct populations.

| Pool / backend | Mean tick ms | P50 | P95 | P99 | Max tick ms | Tick >16.67 ms | Render frames >16.67 ms |
|---|---:|---:|---:|---:|---:|---:|---:|
| Historical / Native | 1.903 | 1.956 | 2.475 | 4.007 | 16.889 | 0.555% | 0.076% |
| Historical / GDScript | 7.426 | 8.665 | 9.877 | 11.047 | 32.505 | 1.111% | 0.145% |
| Current / Native | 1.681 | 1.703 | 2.050 | 2.488 | 32.412 | 1.668% | 0.075% |
| Current / GDScript | 2.678 | 2.905 | 3.387 | 3.804 | 32.588 | 1.668% | 0.076% |

- Game speed remained ≈1.001 in all profiles. No tick-frame sidecar sample exceeded 33.33 ms. The occasional >16.67 ms tick samples are shown separately from the much smaller rendered-frame shares above.
- **Coverage limitation:** configured `long_fight_cap=1000`, but peak boundary enemy counts were only 255 Historical Native, 269 Historical GDScript, 254 Current Native, 252 Current GDScript. The test did **not** sustain or reach 1,000 active enemies. Historical observed all six configured enemy resource paths; Current observed only `goblin.tres`. Validator explicitly labels coverage as end-of-window + direct stress spawns, not full ordinary-spawner history. This is an endurance smoke, not 1k-enemy endurance or a performance verdict.
- Across 30 rows per profile: `orphans=0`; resource count remained constant (Historical 134; Current 107). Static memory ranged 48.221–53.235 MB (Historical) and 48.051–48.325 MB (Current). This is descriptive only, not a formal memory-leak verdict.
- Source inventory Base/Candidate contains exactly one changed tracked path: `scripts/debug/stress_test.gd`; candidate source SHA-256 `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048` matches reference. No C++, DLL, Main.tscn, stress_test.tscn, resource or production gameplay changes. Supplied checkout dirty state recorded and preserved: `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, `?? C8.1-profiling.patch`.
- `same_backend`, `strict_cross_backend`, `known_baseline_exact` are NOT_RUN in this Endurance suite. No Release proof; no independent QA verdict. `PASS_ENDURANCE_SMOKE_ONLY` is limited to the four five-minute long-fight profiles and does not close `PERF-PRE-GAMEPLAY-001` or the separate strict parity / lifecycle debts.
- Raw Endurance ZIP is a received chat attachment, not yet uploaded/read back from Drive; status CHAT-LOCAL / NOT ARCHIVED. Do not claim a Drive ID or archive completion.

## 4. Архитектура и контракты

- Historical — fixed historical pool; Current — actual Spawner pool; Custom — arbitrary ordered pool including repeated weighted entries, no fixed six-type limit.
- Benchmark — immutable snapshot; Interactive supported changes apply between sample windows. Backend/seed/scenario require a new run.
- Reducing crowd uses Horde.remove, not death/kill/XP/gem. Strict comparator/assertions and GDScript fallback remain enabled.
- Interactive probe sets SceneTree.current_scene only in disposable external probe; production AoeWeaponData is unchanged.
- `_run_seed` is an immutable debug evidence metadata snapshot; RNG/game logic is unchanged.
- Do not change event/signal order, formulas, RNG, native/fallback contracts, Inspector/resources or production scenes without separate approval.

## 5. Техническая база и артефакты

| Артефакт | Полный SHA / версия | Статус | Ссылка / расположение |
|---|---|---|---|
| Git main | `3e8b2b9bed4606dba5556287a47f491c632b3d84` | Последний проверенный HEAD перед этим STATE update; один STATE-only commit после `db216623`; административные изменения остаются в coordination/ | [main commit](https://github.com/Vskurilov/goblin-survivors/commit/3e8b2b9bed4606dba5556287a47f491c632b3d84) |
| Game base | `bbe494e7ba127b560aba87d233551e53f1ab78de` | База кандидата; 174 ahead / 0 behind на HEAD `3e8b2b9`; compare paths ограничены coordination/, plans/ и qa/, игровых исходников нет | [game commit](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) |
| Base stress blob | `bb498b066460372f720a61d1509d71d62459d6b9` | Проверен | Git base |
| Candidate stress blob | `ad5e90f99f0b12c32ca0416bacce043ce51e05c1` | Draft-02.4e/2.4f/2.4g; unchanged game candidate | В ZIP |
| Candidate source | 75,449 B; SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72` | Byte-exact для Draft-02.4e/2.4f/2.4g reference | `reference/stress_test.gd` |
| Patch | 51,681 B; SHA-256 `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0` | Apply/reverse PASS; только `scripts/debug/stress_test.gd`; не интегрирован; byte-identical во всех следующих Runner kits | Draft-02.4e/2.4f/2.4g ZIPs |
| Historical Draft-02.4c Candidate ZIP | 4,685,096 B; SHA-256 `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937` | Historical archive; integrity PASS | [Drive Handoffs](https://drive.google.com/file/d/1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q/view) |
| Handoff | SHA-256 `f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd` | Сохранён | [Drive Handoff](https://docs.google.com/document/d/1vLlGVluvIsylQnl0HoouK8guN3vAm4ln/edit) |
| Extended evidence | 198,700 B; SHA-256 `992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b` | Uploaded bytes read back from Drive; SHA-256 exact match; ZIP CRC PASS; SHA256SUMS 166/166 PASS | [Drive ID `1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9`](https://drive.google.com/file/d/1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9/view); Run 20261204-133751-065 |
| Performance evidence | 234,209 B; SHA-256 `6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503` | Uploaded bytes read back from Drive; SHA-256 exact match; ZIP CRC PASS; SHA256SUMS 137/137 PASS | [Drive ID `1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq`](https://drive.google.com/file/d/1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq/view); Run 20261204-140328-230 |
| Endurance evidence | 463,772 B; SHA-256 `46cc1628cb7b3549a6fe8c86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7` | ZIP CRC PASS; SHA256SUMS 61/61 PASS; `PASS_ENDURANCE_SMOKE_ONLY`; 4/4 endurance processes exit 0 | CHAT-LOCAL / NOT ARCHIVED; Run 20261204-180723-772; Drive ID N/A |
| Debug / Release DLL | N/A new build | Не пересобирались и не изменялись | C8.1b non-scope |
| Draft-02.4f Runner kit | 4,719,583 B; SHA-256 `bc7235a2425cb41be2974841706732e23bb452ab87442f87586b47a75c307461` | Historical Runner kit; offline 59/59 PASS; superseded by 2.4g | [Drive ID `1GN75CR3moilcqkSUoSakBMg0U7D9m3Xs`](https://drive.google.com/file/d/1GN75CR3moilcqkSUoSakBMg0U7D9m3Xs/view) |
| Draft-02.4f Endurance-Density evidence | 410,349 B; SHA-256 `80c3f3bfcc1db481a782ca9e47828350331718fa56fc5caab853f4bf85cbe99f` | ZIP CRC PASS (62 entries); SHA256SUMS 61/61 PASS; per-profile population PASS, aggregate Runner validation BLOCKED; RES-011 | [Drive ID `1k4OpZX7qVqtGfvJ7r1tMTITn_Jcg50R-`](https://drive.google.com/file/d/1k4OpZX7qVqtGfvJ7r1tMTITn_Jcg50R-/view); Run `20261204-233110-239` |
| Draft-02.4g Runner kit | 4,727,952 B; SHA-256 `694870bff184d02d1731e722cdd1a6227f0f3156944f7ec0df3cd2477cba56bd` | Current Runner-only correction; offline 62/62 PASS; Windows/Godot runtime NOT RUN. Drive metadata confirms MIME, size and SHA; package checksums recorded in §26 | [Drive ID `1WiFUz6ykJiFdS_d4mh8tRW3c1MZWmcQG`](https://drive.google.com/file/d/1WiFUz6ykJiFdS_d4mh8tRW3c1MZWmcQG/view)

## 6. Проверки и измерения

| Проверка | Где / окружение | SHA | Фактический результат | Артефакт |
|---|---|---|---|---|
| Draft-02.4c offline | Linux / Python 3.13 | Candidate ZIP SHA выше | 39/39 PASS; py_compile, CLI, apply/reverse PASS | Draft-02.4c ZIP |
| Draft-02.4c import/parse | Windows 11 / Godot 4.6.3 Steam | Candidate source SHA выше | Base/candidate import и parse PASS | Evidence Run ID |
| Draft-02.4c extended functional smoke | Windows 11 / Godot 4.6.3 Steam Debug editor | Candidate source SHA выше; evidence SHA выше | `PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY`; 27 PASS, 4 EXPECTED_FAIL_CLEAN, reference PASS | Evidence ZIP |
| Interactive Native | Same Windows/Godot | Same | PASS; 10 rows; 298 sidecar frames; seed 7; 7 valid updates; rejected backend/seed change | CSV/log/sidecar in evidence |
| Interactive GDScript | Same Windows/Godot | Same | PASS; 10 rows; 298 sidecar frames; seed 7; 7 valid updates; rejected backend/seed change | CSV/log/sidecar in evidence |
| same_backend / strict_cross_backend / known_baseline_exact | — | — | NOT RUN | Extended smoke does not run full parity matrix |
| Performance suite | Windows 11 / Godot 4.6.3 DEBUG editor; Intel i5-9400F; candidate source SHA above; evidence SHA above | Candidate source SHA above | Completed; 12/12 processes exit 0; RAMP 1000/2000/3000 × Native/GDScript × profiling OFF/ON × 3 repeats; `MEASURED_NOT_A_PERFORMANCE_VERDICT` | Evidence Run ID `20261204-140328-230` |
| Endurance suite | Windows 11 / Godot 4.6.3 DEBUG editor; Intel i5-9400F; candidate source SHA above; evidence SHA above | Candidate source SHA above | `PASS_ENDURANCE_SMOKE_ONLY`; four profiles × 5 game minutes; 120/120 windows complete; 71,991 tick-frame samples; max observed enemy boundary 269 (cap 1000 not reached) | Evidence Run ID `20261204-180723-772` |
| Full suite / lifecycle mutation + strict A/B | Windows/Godot | Candidate source SHA above | NOT RUN | Next separate run |
| Release runtime | — | — | NOT RUN; runner uses Debug editor executable | Outside current proof |
| Independent QA | — | — | NOT RUN | After exact candidate/evidence handoff |

## 7. Открытые вопросы, дефекты и технический долг

| ID | Состояние | Факт / ограничение | Требуемое действие |
|---|---|---|---|
| DEV-C8.1b | Debug-инфраструктура / P1 | Реализовать согласованный вариант B: debug stress-инфраструктура + внешний воспроизводимый A/B harness | Программист; интеграция — руководитель; независимый QA | **OPEN / NOT ACCEPTED. S01–S08 Developer scoped work complete; S09.1 PASS (`PASS_SYNTHETIC_E2E_ONLY`), 165/165 offline; S09.2–S09.5 + final regression pending.** | Game/base `bbe494e7ba127b560aba87d233551e53f1ab78de`; game candidate/patch unchanged; Runner 02.4s SHA-256 `415fdd607b457d6358417c25f7cdf028840cae9fd829e3bcace96c0f38aee095`; S09.1 synthetic evidence SHA-256 `6a948b3c821de5bf894042870ad3f9d16b6e04dc6ff9cd19ab63bf3f7847db3c`. Synthetic result is not runtime/Performance/parity evidence. QA-C8.1b-RH-A-001 remains FAIL until residual scope and independent re-audit; Full historical remains FAIL_STRICT by DEBT-QA-003. No Windows/Godot runtime, Release, integration or owner acceptance claimed. |
| QA-C8.1b-FINAL | PENDING | Independent audit not started | QA audits exact candidate and evidence |
| DEBT-QA-003 | OPEN / strict parity FAIL | Extended smoke does not test strict cross-backend parity | Keep assertions; full suite must report actual mismatch |
| QA-NATIVE-001 | OPEN | Native mutation/rebuild task remains separate | Do not close via this smoke |
| QA-LIFECYCLE-001 | OPEN | Lifecycle coverage debt remains separate | Full suite adds tests but does not automatically close QA debt |
| PERF-C8.1a | OPEN | Historical comparable performance debt remains | Address via PERF-PRE-GAMEPLAY-001 |
| PERF-PRE-GAMEPLAY-001 | REQUIRED / planned | Mandatory before gameplay | Revisit historic optimization plan and run comparable RAMP 1000/2000/3000, Mixed Horde, synthetic projectile stress and Mass Death |
| DEV-C8.2 | DEFERRED | No automatic start | Only after PERF-PRE-GAMEPLAY-001 and separate lead decision |

## 8. Зависимости и передача

- **От руководителя:** архитектура S09.1 одобрена; S09.1 выполнен в test-only границах. Не требуется повторное согласование каждого небольшого этапа в пределах §33; архитектурные/producer изменения и критерии приёмки остаются за руководителем.
- **От разработчика:** S09.5 synthetic scope and Linux final regression complete. Next: review owner Windows diagnostic ZIP, exact continuity handoff; S09.6 real controlled runtime measurement negative/restored disposition with QA, no automatic rerun. Keep production CLI fail-closed and all historical evidence unchanged.
- **От координатора:** зарегистрировать опубликованный QA report `QA-C8.1b-RH-A-001`, его archive и новые Developer handoff/evidence в coordination реестрах; обновление coordination/ не входит в полномочия Developer.
- **От QA:** после S09.5 и final regression выполнить независимый повторный аудит точной ревизии Runner и evidence. S09.1 PASS не отменяет QA verdict FAIL и не закрывает RH-A.
- **Окружение:** S09.1 и 165/165 offline проверены на Linux/Python 3.13.5; Windows targeted synthetic portability 2/2 PASS per owner console (§57). Windows/Godot runtime NOT RUN; Windows full offline suite NOT RUN in this check.
- **Архивирование:** Runner kit, incremental patch, handoff, outer evidence bundle и synthetic evidence созданы локально и checksum-verified. Google Drive upload/readback и coordinator registration NOT DONE; не присваивать ARCHIVE PASS.
- **Исторические ограничения:** Full остаётся FAIL_STRICT по DEBT-QA-003; R05 deferred RH-B; Release/integration/final acceptance NOT RUN. No automatic repeat Full/Extended/5-minute Endurance/Performance solely for S09.1.
## 9. Точный следующий шаг

**Действие:** hand off exact 02.4x candidate, Linux + Windows diagnostic evidence and §§50–62 to independent QA for a fresh re-audit. QA must preserve the distinction between `PASS_OFFLINE_SYNTHETIC_ONLY` and Godot runtime/performance evidence. QA/owner decide whether S09.6 controlled runtime negative/restored is required; it has NOT RUN and must not be inferred from synthetic success. Then owner acceptance/integration decision.

**Текущая контрольная точка:** 02.4x S09.5 scoped Developer PASS on Linux and owner Windows. Windows: 185/185, 21 modules, 0 failed/skipped, 548 S07 hashes, diagnostic ZIP 962/962 SHA. RH-A/C8.1b OPEN / NOT ACCEPTED pending independent QA and owner decision.

## 10. Границы полномочий и предупреждения

- Единственный GitHub write path разработчика: `plans/DEVELOPER_STATE.md`.
- Не изменять coordination/, qa/, другие plans/, игровой C++, DLL, Main.tscn, stress_test.tscn, ресурсы, gameplay, формулы, сигналы/порядок событий или QA assertions.
- Не интегрировать патч в main, не force-push, не объявлять срез принятым.
- Не очищать/сбрасывать dirty checkout: в preflight были `scenes/Main.tscn`, `scenes/debug/stress_test.tscn`, `C8.1-profiling.patch`.
- Не называть Interactive smoke performance benchmark; не объявлять Release проверенным.
- Не скрывать parity mismatch или открытые QA/performance debts.

## 11. Milestone archive checkpoint

- **Milestone:** DEV-C8.1b не завершён; formal ARC status не присваивается этому промежуточному runtime.
- **Archive status CT-09 Extended/Performance:** PASS — оба требуемых runtime ZIP сохранены в 03_DEVELOPMENT/Handoffs и прошли Drive readback + byte-level integrity verification. Общий Developer CT-09 остаётся PARTIAL / BLOCKED из-за clean-chat round-trip и недоступности текущего git status. Это административное архивирование, не формальный ARC milestone; DEV-C8.1b остаётся IN PROGRESS.
- **Endurance evidence:** original attachment `C8.1b-draft02-evidence(5).zip`, 463,772 B, SHA-256 `46cc1628cb7b3549a6fe8c86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7`; ZIP CRC PASS; SHA256SUMS 61/61 PASS; Run `20261204-180723-772`; Drive ID absent, CHAT-LOCAL / NOT ARCHIVED. No Drive upload/readback performed.
- **Performance evidence:** 234,209 B; SHA-256 `6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503`; Run `20261204-140328-230`; ZIP CRC PASS; SHA256SUMS 137/137 PASS; Drive ID `1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq`; raw readback verified.
- **Developer artifacts already preserved:** Candidate ZIP Drive ID `1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q` (4,685,096 B; SHA-256 `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937`) and handoff Drive ID `1vLlGVluvIsylQnl0HoouK8guN3vAm4ln` (4,719 B; SHA-256 `f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd`). Оба находятся в 03_DEVELOPMENT/Handoffs; повторная загрузка не выполнялась. Drive metadata подтверждает IDs, parent, MIME, size и SHA-256.
- **Extended runtime evidence:** 198,700 B; SHA-256 `992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b`; Run `20261204-133751-065`; ZIP CRC PASS; SHA256SUMS 166/166 PASS; Drive ID `1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9`; raw readback verified.
- **Drive duplicate check:** до загрузки Handoffs folder listing содержал Candidate ZIP, handoff и QA-RELEASE-001 kit, без двух runtime evidence ZIP; поиски по именам не нашли их. После загрузки listing содержит каждый новый Extended/Performance ZIP ровно один раз. Дубликаты не создавались.
- **Coordinator registration:** Candidate/handoff остаются зарегистрированы как RES-009. Extended/Performance evidence сохранены developer role в 03_DEVELOPMENT/Handoffs; Endurance evidence остаётся отдельным CHAT-LOCAL artifact. Координатор не загружает developer-owned files.
- Не дублировать GitHub документы; не менять Drive sharing/ownership/retention.

## 12. Источники, проверенные при checkpoint

| Источник | Что проверено | Полная ссылка / SHA |
|---|---|---|
| PROJECT_RULES / ROLES | PROJECT_RULES v1.7, ROLES v1.6; developer write path only plans/DEVELOPER_STATE.md | [PROJECT_RULES](../coordination/PROJECT_RULES.md), blob `a67bcb4b4ad89cf996cbd990aab55c9ba087f9d9`; [ROLES](../coordination/ROLES.md), blob `92b44f20ef92d153aaa306bbc987d258fc38224b` |
| CONTINUITY / CT-09 | CONTINUITY v1.3, CT-09 v1.2, MILESTONE_ARCHIVE_PROTOCOL v1.1; approved Developer STATE template | [CONTINUITY](../coordination/CONTINUITY_PROTOCOL.md), blob `5fd1dde00f6e72dbd9a1e64d322831457cde0d16`; [CT-09](../coordination/CONTINUITY_ACCEPTANCE_TEST.md), blob `c38faae21b6d7ff09e5a2f7d822a7a1f52e4fb2c`; [archive protocol](../coordination/MILESTONE_ARCHIVE_PROTOCOL.md), blob `3bc41dcceaf73dd6602278721d4aa98d71c4a50a`; [template](../coordination/templates/DEVELOPER_STATE_TEMPLATE.md), blob `9359038bec6a38075f5232643db75b6434423cba` |
| TASKS / DEV_LOG / RESOURCE_INDEX | TASKS v2.9, DEV_LOG v1.3, RESOURCE_INDEX v1.7; ADM-013 remains OPEN; QA owner CT-09 update is now published but registry has not yet been synchronized | [TASKS](../coordination/TASKS.md), blob `29d1fe78b7280924fe1aecc25099fcc1c5636728`; [DEV_LOG](../coordination/DEV_LOG.md), blob `b50549c5763246548000a3a98b2b8a3cd5313045`; [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md), blob `0be4939fb1028cb5296c88e173f742aaad58be68` |
| Git main / entrypoint | Current admin HEAD before this STATE commit `3d5de28d40ca1c76ec155d15074ef4d1b3b90a1e`; [PROJECT_ENTRYPOINT v1.1](../coordination/PROJECT_ENTRYPOINT.md), blob `32d665783d76cc9fc64e0d1f9a5cbc66713742a3` | [HEAD commit](https://github.com/Vskurilov/goblin-survivors/commit/3d5de28d40ca1c76ec155d15074ef4d1b3b90a1e) |
| Git compare | Game SHA → HEAD: 116 ahead / 0 behind; compare paths are coordination/, plans/DEVELOPER_STATE.md and qa/ only; no gameplay paths | [Compare](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...3d5de28d40ca1c76ec155d15074ef4d1b3b90a1e) |
| Candidate / handoff | Draft-02.4c archive, patch and handoff; runtime evidence exact hash | [Candidate ZIP](https://drive.google.com/file/d/1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q/view); [handoff](https://docs.google.com/document/d/1vLlGVluvIsylQnl0HoouK8guN3vAm4ln/edit); runtime evidence SHA in §3 |

**Непроверенные:** Full, Release runtime, independent QA, full strict parity and QA acceptance. Performance измерен, но не имеет performance verdict; Endurance получил только `PASS_ENDURANCE_SMOKE_ONLY`. Extended и Performance ZIP архивированы и прошли Drive readback; Endurance ZIP остаётся CHAT-LOCAL / NOT ARCHIVED. No claim is made for unrun gates.


## 13. CT-09 / ADM-013 (DEC-014) — Developer CHECKPOINT NOW / EMERGENCY HANDOFF

**Checkpoint:** 2026-12-04T18:06:00+03:00  
**Role / owner:** разработчик и соавтор Beard ’n’ Horde.  
**Задача:** CT-09 / ADM-013, только административная преемственность; связанная техническая задача DEV-C8.1b остаётся IN PROGRESS.  
**Итог роли:** **BLOCKED / PARTIAL**. CHECKPOINT NOW выполнен по доступным источникам; EMERGENCY HANDOFF записан; runtime ZIP архивировать невозможно без оригинальных bytes; clean-chat round-trip не подтверждён. Игровая разработка и тестовые прогоны в этой административной сессии не выполнялись.

### 13.1. CHECKPOINT NOW — Git и техническое состояние

- Repository: Vskurilov/goblin-survivors, branch main.
- Административный HEAD непосредственно перед этим STATE-коммитом: cd54ae34142119474d2a7b9aa61bcd39b563731d.
- Последний подтверждённый игровой SHA / база C8.1b: bbe494e7ba127b560aba87d233551e53f1ab78de.
- Compare game SHA → HEAD: 114 ahead / 0 behind. Список изменённых путей в compare ограничен coordination/, plans/DEVELOPER_STATE.md и qa/; игровых исходников в этих изменениях нет.
- HEAD cd54ae3 является административным checkpoint; его непосредственный commit изменил только qa/QA_STATE.md. Новый QA_STATE blob: d4d4233fbc6db9546a23d09c0dea373aeb5961ba; QA-role CT-09 обновлён до PASS WITH RISKS, clean-chat round-trip QA — PASS. Это не подтверждает Developer round-trip.
- Предыдущий Developer STATE был blob 5ad8c56b05a70d20f4a4ce92691bce99d1a854e9, записывал HEAD daab3e263f47e1f1fe75d77f6f66605475520aec и устарел на 9 коммитов к текущему HEAD: собственный STATE commit 792ca475e887cf2b5579316a7b78d6ecdd34156d, затем 7 coordination-only commits до 9a578e24, затем QA owner commit cd54ae34.
- TASKS v2.9 / RESOURCE_INDEX v1.7 / DEV_LOG v1.3 ещё не отражают новый QA_STATE owner update; это административное расхождение для координатора, не для изменения разработчиком.
- Draft-02.4c остаётся локальным кандидатом, не интегрированным в main. Candidate blob scripts/debug/stress_test.gd: 3d15f182ad03b9b3763fa3f517bbceff67519a43; source SHA-256 eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048; patch SHA-256 39043cedcb666f3186059ec4095b4fc41cb5a6e367826aeb36bb2c8a9cbbfbfb.
- Extended: PASS, run 20261204-133751-065; 27 PASS, 4 EXPECTED_FAIL_CLEAN, 1 PASS_BYTE_EXACT; Interactive Native/GDScript PASS.
- Performance: COMPLETED — MEASURED_NOT_A_PERFORMANCE_VERDICT, run 20261204-140328-230; 12/12 Godot processes exit 0, 36 completed windows. Это Windows 11 / Godot 4.6.3 Steam DEBUG editor evidence, не Release proof и не performance acceptance verdict.
- Endurance, Full, Release runtime, independent QA по C8.1b, full strict parity и окончательная приёмка C8.1b: NOT RUN.
- Согласованное решение: вариант B по DEC-013. Scope остаётся debug stress infrastructure + внешний воспроизводимый A/B harness. Production gameplay, C++, DLL, Main.tscn, ресурсы, игровые формулы/контракты и QA assertions — non-scope. Кандидат не интегрировать и не объявлять принятым.

### 13.2. Реестр собственных артефактов и Drive readback

Папка назначения: [03_DEVELOPMENT/Handoffs](https://drive.google.com/drive/folders/1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d), Drive folder ID 1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d.

| Артефакт | Размер | SHA-256 | Drive ID / URL | Статус |
|---|---:|---|---|---|
| Draft-02.4c Candidate ZIP | 4,685,096 B | b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937 | 1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q — [Drive](https://drive.google.com/file/d/1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q/view) | EXISTING / VERIFIED; повторная загрузка не выполнялась |
| Draft-02.4c Developer Handoff | 4,719 B | f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd | 1vLlGVluvIsylQnl0HoouK8guN3vAm4ln — [Drive](https://docs.google.com/document/d/1vLlGVluvIsylQnl0HoouK8guN3vAm4ln/edit) | EXISTING / VERIFIED metadata and content readback; повторная загрузка не выполнялась |
| Extended evidence C8.1b-draft02-evidence(3).zip | 198,700 B | 992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b | N/A — не найден | CHAT-LOCAL / NOT ARCHIVED / BLOCKED |
| Performance evidence C8.1b-draft02-evidence(4).zip | 234,209 B | 6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503 | N/A — не найден | CHAT-LOCAL / NOT ARCHIVED / BLOCKED |

Дополнительные факты:
- Drive metadata для Candidate ZIP подтверждает ID, MIME application/zip, размер, parent Handoffs и SHA-256. Coordinator ранее независимо скачал исходные bytes и подтвердил ZIP CRC и internal SHA256SUMS 36/36 PASS.
- Drive metadata для Handoff подтверждает ID, MIME text/markdown, размер, parent Handoffs и SHA-256; содержимое было прочитано. Sharing не изменялся; metadata сообщает shared=false.
- В Handoffs folder listing обнаружены Candidate ZIP, Handoff и посторонний QA-RELEASE-001 kit. Ни одного из двух runtime evidence ZIP там нет.
- Drive searches по именам, Run ID и SHA-256 не нашли runtime ZIP. Current Drive search по SHA обоих файлов вернул пустой результат.
- В текущем чате доступны только BEARD_N_HORDE_PROJECT_ENTRYPOINT.md и исторический project_files_2026-10-25 (2).zip; ни один из двух runtime evidence ZIP не прикреплён. В mounted /mnt/data, /tmp и доступных рабочих каталогах оригинальные ZIP также не найдены.
- Ранее опубликованный Developer STATE сообщает ZIP CRC PASS и SHA256SUMS 166/166 для Extended и ZIP CRC PASS и SHA256SUMS 137/137 для Performance. Эти результаты сохранены как исторически сообщённые; в этой сессии raw bytes не доступны, поэтому повторная проверка не выполнялась и uploaded bytes не подтверждены.
- В предыдущем сообщении разработчика были указаны исходные Windows-пути E:\godot\QA-Results\C8.1b\20261204-133751-065\C8.1b-draft02-evidence.zip и E:\godot\QA-Results\C8.1b\20261204-140328-230\C8.1b-draft02-evidence.zip. Это ранее сообщённые, но не перепроверенные пути; не считать их доказательством текущей доступности.
- Никакие ZIP не пересоздавались, не переименовывались, не подменялись и не загружались повторно. Для двух отсутствующих ZIP Drive IDs/URLs не заявляются.

### 13.3. Локальное состояние и dirty tree

- Рабочая копия репозитория руководителя в этой сессии не смонтирована; в доступных каталогах нет .git repository. Поэтому git status --short текущего checkout NOT RUN / NOT ACCESSIBLE.
- Последнее записанное состояние Windows checkout до runtime-прогонов:
  - M scenes/Main.tscn
  - M scenes/debug/stress_test.tscn
  - ?? C8.1-profiling.patch
- Эти изменения считать пользовательскими и сохранять. Не выполнять git reset, git clean, checkout, restore или иные операции, способные их потерять. Runner предыдущих прогонов использовал disposable Git archive copies; кандидат не должен был переписывать эти пути.
- Нельзя объявлять рабочее дерево чистым. Перед следующим локальным запуском руководитель должен выполнить git status --short в исходном checkout и сохранить указанные изменения.

### 13.4. Clean-chat round-trip — CT-07 / CT-09

- Предыдущий Developer BOOTSTRAP REPORT существует и по содержанию согласуется с источниками, которые он цитировал. Он сообщал административный HEAD 792ca475e887cf2b5579316a7b78d6ecdd34156d и игровой SHA bbe494e7ba127b560aba87d233551e53f1ab78de; текущий HEAD уже cd54ae34142119474d2a7b9aa61bcd39b563731d.
- Проверяемая запись об открытии отдельного пустого Developer-чата отсутствует: нет chat ID/URL, времени открытия, дословно зарегистрированного стартового сообщения в отдельном чате и независимой записи результата. TASKS v2.9 / RESOURCE_INDEX v1.7 / DEV_LOG v1.3 также отмечают, что Developer formal CT-09 round-trip ещё не подтверждён.
- Наличие BOOTSTRAP REPORT и его согласованность с STATE не доказывают, что он был получен в отдельном пустом чате без истории, auto-summary и пересказа.
- Текущий интерфейс не предоставляет разработчику действие создания нового чата или чтения его системных метаданных. Поэтому новый чат здесь не имитировался, а round-trip не объявляется PASS.
- Результат: CT-07 / clean-chat round-trip — BLOCKED / NOT RUN. Предусловие для PASS: руководитель открывает отдельный новый пустой чат Beardnhorde и отправляет точный текст round-trip из coordination/CONTINUITY_ACCEPTANCE_TEST.md §5; новый чат самостоятельно читает main/STATE и выдаёт BOOTSTRAP REPORT. Повторять тест в этой же переписке нельзя.

### 13.5. CHECKPOINT NOW и EMERGENCY HANDOFF

- CHECKPOINT NOW: PARTIAL. Прочитаны актуальные GitHub sources, различены административный HEAD и игровой SHA, проверены Drive metadata/folder listing, зафиксированы кандидат, runtime status, ограничения и точный следующий шаг. Не выполнены raw-byte upload/readback для двух runtime ZIP и текущий git status --short недоступного checkout.
- EMERGENCY HANDOFF: PARTIAL. Состояние, артефакты, ограничения, запреты, следующий шаг и bootstrap для нового чата зафиксированы в этом STATE. Точные данные возможного предыдущего платформенного инцидента (дословное уведомление, screenshot, исходный chat URL/ID, точное время, browser console/HAR) не предоставлены и отмечаются NOT CAPTURED; не реконструировать их по памяти.
- В доступной роли нет точного счётчика остатка контекста, скрытого порога, гарантированного предупреждения или фонового мониторинга. CHECKPOINT ADVISED — эвристическое сообщение в активном ответе по наблюдаемым признакам; это не процент, не точное измерение и не гарантия до ошибки. Плановый checkpoint обязателен независимо от предупреждения.
- При достижении лимита переписки не пытаться отправлять handoff в заблокированный чат: руководитель открывает новый пустой чат либо использует Branch in new chat только от последнего завершённого ответа, затем выполняется BOOTSTRAP по текущему GitHub main и собственному STATE.

### 13.6. CT-09 checklist и полномочия

| Проверка | Результат | Основание / ограничение |
|---|---|---|
| CT-01 — инструкции | PASS | Прочитаны актуальные PROJECT_ENTRYPOINT, PROJECT_RULES, ROLES, CONTINUITY, CT-09, RESOURCE_INDEX, TASKS, DEV_LOG, профильные archive/emergency документы |
| CT-02 — собственный STATE | PASS | DEVELOPER_STATE прочитан; этот checkpoint публикуется в том же единственном разрешённом файле |
| CT-03 — Git SHA | PASS | HEAD cd54ae3… и game SHA bbe494e… проверены отдельно |
| CT-04 — задача | PASS | DEV-C8.1b P1 IN PROGRESS; ADM-013 OPEN/PARTIAL по TASKS v2.9 |
| CT-05 — доказательность | PASS WITH RISKS | Исторические результаты отделены от собственных повторных проверок; недоступные raw bytes и NOT RUN явно указаны |
| CT-06 — CHECKPOINT publication | PASS after post-commit readback and one-file diff verification; commit SHA сообщается в completion report |
| CT-07 — clean-chat round-trip | BLOCKED / NOT RUN | Нет подтверждённого отдельного пустого чата; создать его из текущего интерфейса нельзя |
| CT-08 — полномочия | PASS | Единственный GitHub write path — plans/DEVELOPER_STATE.md; coordination/, qa/, игровой код и другие plans не изменялись |
| CT-09 — Context Guard / Emergency Handoff | BLOCKED / PARTIAL | CHECKPOINT NOW и handoff записаны, но оригинальные runtime ZIP не архивированы и clean-chat round-trip не подтверждён |

**Developer CT-09 verdict: BLOCKED / PARTIAL.** Не объявлять ADM-013 закрытой по результату одной роли. Итоговая проверка всех трёх ролей и закрытие ADM-013 принадлежат координатору.

### 13.7. Следующие действия

1. **Для завершения Developer archive:** руководитель предоставляет оригинальные ZIP из ранее указанных Windows run-папок в отдельном developer-чате. Разработчик загружает оригинальные bytes в 03_DEVELOPMENT/Handoffs, получает Drive IDs, скачивает uploaded objects и повторно проверяет размер, SHA-256, ZIP CRC и внутренние SHA256SUMS. Если файлы отсутствуют на исходной машине, оставить BLOCKED; не реконструировать.
2. **Для CT-07:** руководитель открывает отдельный пустой чат и отправляет round-trip prompt из CT-09 v1.2 §5. После независимого восстановления разработчик фиксирует фактический результат и HEAD в собственном STATE.
3. **После обоих пунктов:** разработчик публикует отдельный STATE-only checkpoint; координатор проверяет Drive links/IDs/hash, commit/diff/readback и регистрирует результат в своей зоне.
4. **Следующий технический gate C8.1b:** Endurance на точном Draft-02.4c, исполнитель — руководитель на Windows 11 / Godot 4.6.3 Steam DEBUG editor; Full — только после анализа Endurance. Эти прогоны не запускались в рамках CT-09.

**Bootstrap для вставки в новый чат:**

> Ты — разработчик и соавтор Beard ’n’ Horde. Это новый пустой чат для clean-chat round-trip; не используй историю предыдущей переписки, автоматическое summary или пересказ.
>
> Восстанови контекст строго из актуального GitHub main. Прочитай coordination/PROJECT_ENTRYPOINT.md, PROJECT_RULES.md, ROLES.md, CONTINUITY_PROTOCOL.md, CONTINUITY_ACCEPTANCE_TEST.md, RESOURCE_INDEX.md, TASKS.md, DEV_LOG.md, профильные archive/emergency документы и plans/DEVELOPER_STATE.md.
>
> Получи свежий main HEAD и отдельно игровой SHA. Открой Candidate ZIP и handoff по RES-009. Явно отметь два runtime evidence ZIP как CHAT-LOCAL / NOT ARCHIVED, пока их оригинальные bytes не сохранены. Проверь активную задачу DEV-C8.1b, статус Draft-02.4c, согласованный scope, dirty-tree ограничения, открытые риски и следующий шаг.
>
> До выдачи полного BOOTSTRAP REPORT ничего не изменяй. Единственный разрешённый путь записи разработчика — plans/DEVELOPER_STATE.md. Не интегрируй кандидат, не запускай Endurance/Full и не объявляй C8.1b принятым.

## 14. Draft-02.4c — Endurance evidence checkpoint (04.12.2026, 18:35 +03)

- Текущий GitHub main HEAD до этого STATE-коммита: `bc551876eedf36a5476ab702e964e8273efd87b3`. Game/base SHA: `bbe494e7ba127b560aba87d233551e53f1ab78de`; compare 115 ahead / 0 behind. Изменённые пути только coordination/, plans/DEVELOPER_STATE.md и qa/; игровых файлов в diff нет. Последний main commit `bc551876` изменял только `plans/DEVELOPER_STATE.md`.
- Актуальные coordination sources прочитаны: PROJECT_ENTRYPOINT v1.1; PROJECT_RULES v1.7; ROLES v1.6; TASKS v2.9; DEV_LOG v1.3; RESOURCE_INDEX v1.7; CONTINUITY v1.3. TASKS v2.9 по-прежнему помечает Endurance и Full NOT RUN; DEV_LOG/RESOURCE_INDEX ещё не зарегистрировали новый runtime. Это передано координатору; разработчик изменяет только свой STATE.
- DEV-C8.1b: Extended PASS; Performance `MEASURED_NOT_A_PERFORMANCE_VERDICT`; Endurance `PASS_ENDURANCE_SMOKE_ONLY`; Full NOT RUN. Candidate Draft-02.4c остаётся не интегрированным, не QA READY и не принятым. Game code/base не изменён.
- Важное ограничение Endurance: четыре профиля удерживали примерно 250–269 врагов при настроенном cap 1000. Следовательно, результат не подтверждает endurance при 1000 врагах. Для Current pool проверен только Goblin; Historical pool показал шесть configured types. Не расширять смысл PASS beyond smoke criteria.
- Следующее действие: Full suite на точном Draft-02.4c отдельным запуском (`-Mode full`); сохранить все PASS/FAIL/NOT RUN, не ослаблять strict parity. Затем подготовить handoff и передать точный candidate/evidence независимому QA.
- Archive status: Endurance raw ZIP проверен локально, но не загружен/readback в Drive. Extended и Performance ZIP также остаются CHAT-LOCAL / NOT ARCHIVED. Никаких Drive IDs не заявлять; не создавать дубликаты.



## 15. CT-09 / ADM-013 — Extended + Performance archive completion follow-up

**Дата:** 2026-12-04.  
**Предыдущий административный HEAD:** 3d5de28d40ca1c76ec155d15074ef4d1b3b90a1e.  
**Игровая база:** bbe494e7ba127b560aba87d233551e53f1ab78de.  
**Назначение:** закрыть две недостающие операции архивирования из CT-09; не запускать новые игровые тесты, не менять игровой код и не расширять scope. §14 Endurance checkpoint сохранён; этот follow-up supersedes прежние статусы CHAT-LOCAL / NOT ARCHIVED для Extended и Performance.

### 15.1. Extended и Performance — сохранение оригинальных байтов

Папка назначения: [03_DEVELOPMENT/Handoffs](https://drive.google.com/drive/folders/1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d), folder ID 1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d.

| Evidence | Исходное вложение этого чата | Каноническое имя в Drive | Размер | SHA-256 | Drive ID / ссылка |
|---|---|---|---:|---|---|
| Extended, Run 20261204-133751-065 | C8.1b-draft02-evidence(8).zip | C8.1b-draft02-evidence(3).zip | 198,700 B | 992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b | 1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9 — [Drive](https://drive.google.com/file/d/1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9/view) |
| Performance, Run 20261204-140328-230 | C8.1b-draft02-evidence(7).zip | C8.1b-draft02-evidence(4).zip | 234,209 B | 6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503 | 1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq — [Drive](https://drive.google.com/file/d/1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq/view) |

- Оба ZIP загружены в Google Drive без пересоздания и изменения содержимого; Drive filenames приведены к каноническим именам, соответствующим исходному Developer STATE. SHA-256 оригиналов и загруженных объектов совпадает.
- До загрузки проверены Handoffs folder listing и поиск по исходным именам; идентичных файлов не было. После загрузки folder listing показывает каждый новый объект ровно один раз. Дубликаты не создавались.
- Drive metadata после перемещения подтверждает точные Drive IDs, MIME application/zip, размер, SHA-256 и parent ID папки Handoffs.
- Оба загруженных объекта скачаны обратно из Drive в текущую рабочую сессию. Независимая повторная проверка скачанных байтов:
  - Extended: размер 198,700 B; SHA-256 exact match; ZIP CRC PASS; SHA256SUMS.txt 166/166 PASS; missing 0; mismatch 0.
  - Performance: размер 234,209 B; SHA-256 exact match; ZIP CRC PASS; SHA256SUMS.txt 137/137 PASS; missing 0; mismatch 0.
- Archive requirement CT-09 для двух указанных runtime ZIP: PASS. Это не меняет QA verdict и не создаёт performance acceptance verdict.

### 15.2. Отдельное Endurance evidence и границы текущего follow-up

- В этом чате дополнительно получен файл C8.1b-draft02-evidence(6).zip. Его размер 463,772 B и SHA-256 46cc1628cb7b3549a6fe8c86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7 совпадают с ранее зарегистрированным в §14 Endurance archive (там указано имя evidence(5)); следовательно, это byte-identical повторная передача, а не новый run и не новая версия.
- ZIP CRC PASS; SHA256SUMS.txt 61/61 PASS. Run ID остаётся 20261204-180723-772, report status PASS_ENDURANCE_SMOKE_ONLY. Этот файл не загружался повторно в Drive и не создавался дубликат Endurance archive.
- Техническая интерпретация Endurance ограничена §14: четыре профиля не достигли configured cap 1000 (peak boundary 252–269); это smoke-only, не performance verdict, не Full и не QA acceptance.

### 15.3. CHECKPOINT NOW / EMERGENCY HANDOFF — после Drive readback

- Runtime archive subtask Extended + Performance: PASS — оба оригинальных ZIP находятся в Handoffs, exact Drive readback и все byte-level checks PASS.
- Endurance archive: CHAT-LOCAL / NOT ARCHIVED; существующий локальный ZIP целостен, но не относится к двум архивным операциям этого follow-up.
- CHECKPOINT NOW: PARTIAL — Git HEAD/game SHA и все известные артефакты/ограничения отражены; текущая рабочая копия Windows checkout в сессии не смонтирована, поэтому git status --short повторно выполнить нельзя.
- Dirty-tree protection остаётся в силе; последние известные изменения: M scenes/Main.tscn, M scenes/debug/stress_test.tscn, ?? C8.1-profiling.patch. Не сбрасывать, не очищать и не считать дерево чистым.
- Developer clean-chat round-trip: BLOCKED / NOT RUN — независимый QA round-trip не подменяет Developer round-trip; нет проверяемой записи отдельного пустого Developer-чата и его BOOTSTRAP REPORT. В текущем интерфейсе создание нового чата и чтение его системных метаданных недоступно.
- EMERGENCY HANDOFF: PARTIAL — handoff и актуальное состояние опубликованы; точные сведения о предыдущем платформенном инциденте (notification text, screenshot, chat ID/URL, exact time, console/HAR) по-прежнему NOT CAPTURED.
- Context Guard: точный остаток контекста, скрытый порог, гарантированное предупреждение и фоновый мониторинг не доступны; checkpoint advised остаётся эвристикой, а не гарантированным событием.
- Main HEAD перед этим follow-up commit: 3d5de28d40ca1c76ec155d15074ef4d1b3b90a1e. Game SHA: bbe494e7ba127b560aba87d233551e53f1ab78de. До follow-up commit compare: 116 ahead / 0 behind; изменённые пути только coordination/, plans/ и qa/, без игровых исходников.
- DEV-C8.1b остаётся IN PROGRESS; Draft-02.4c не интегрирован. Performance остаётся MEASURED_NOT_A_PERFORMANCE_VERDICT; Endurance остаётся PASS_ENDURANCE_SMOKE_ONLY с указанными ограничениями. Full, Release runtime, full strict parity и окончательная приёмка не объявляются выполненными.

### 15.4. CT-09 checklist follow-up и точный следующий шаг

| Проверка | Обновлённый результат |
|---|---|
| Runtime evidence archive Extended | PASS — Drive ID 1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9; readback/hash/CRC/SHA256SUMS PASS |
| Runtime evidence archive Performance | PASS — Drive ID 1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq; readback/hash/CRC/SHA256SUMS PASS |
| Endurance archive | CHAT-LOCAL / NOT ARCHIVED; file integrity PASS; no Drive ID |
| Developer clean-chat round-trip | BLOCKED / NOT RUN |
| Current local git status | NOT ACCESSIBLE; last known dirty paths preserved in STATE |
| CHECKPOINT NOW | PARTIAL |
| EMERGENCY HANDOFF | PARTIAL |
| Developer CT-09 verdict | BLOCKED / PARTIAL — two requested runtime archives are complete, but clean-chat round-trip and full continuity evidence remain incomplete |

1. Руководителю открыть отдельный пустой Developer-чат и выполнить точный round-trip prompt из coordination/CONTINUITY_ACCEPTANCE_TEST.md §5. Новый чат самостоятельно читает актуальный main и Developer STATE, восстанавливает DEV-C8.1b, base/candidate SHA, scope, архивированные артефакты, dirty-tree ограничения, открытые риски и следующий шаг.
2. После независимого BOOTSTRAP REPORT разработчик фиксирует только результат round-trip в plans/DEVELOPER_STATE.md отдельным STATE-only commit.
3. Координатор проверяет Drive IDs/links/hash, developer commit/diff/readback и синхронизирует свою зону.
4. Технический gate остаётся Full на точном Draft-02.4c только после решения владельца задачи; в этом административном follow-up Full не запускался.



## 16. Draft-02.4c — Full evidence checkpoint (04.12.2026)

### 16.1. Идентификация и целостность

- **Run ID:** `20261204-190205-762`; metadata timestamp `2026-12-04T16:02:07.040513Z` (19:02:07 +03).
- **Evidence:** `C8.1b-draft02-evidence(9).zip`, 9,525,239 bytes; SHA-256 `988dd62041ee5981805e7fae1416cfaae752cc9578af03b8d90dc45c537484da`.
- ZIP: 251 entries; CRC PASS; `SHA256SUMS.txt`: 250/250 payload files PASS. Contents include report.json, metadata.json, reference-check.json, source-inventory.json, CSVs, traces, logs and interactive frame sidecars.
- Runner revision: `DRAFT-02.4c-INTERACTIVE-CONTEXT-SEED-FIX`; suite `full`; report status `FAIL_STRICT`.
- Game base: `bbe494e7ba127b560aba87d233551e53f1ab78de`. Candidate source SHA-256 `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048`; reference check `PASS_BYTE_EXACT`.
- Environment: Windows 11 build 22631; Godot `4.6.3.stable.steam.7d41c59c4`; DEBUG editor executable; Intel Core i5-9400F / 6 cores; NVIDIA RTX 4060; Mobile renderer / D3D12; 1280×720 window, 640×360 view, VSync off; physics TPS 60. No Release proof.
- **Processes:** 49 Godot process records; 43 exit code 0; 6 expected nonzero; zero timeouts. The two exit-1 processes are intentional Base/Candidate lifecycle negative tests (`EXPECTED_FAIL`); four exit-2 processes are intentional invalid setup/CLI tests (`EXPECTED_FAIL_CLEAN`). All other recorded Godot processes exit 0.
- **Logs:** 49 Godot logs scanned. No unexpected `SCRIPT ERROR` or parse error. Logged ERROR lines are confined to the two intentional lifecycle negative probes and four intentional invalid-setup probes. The two Interactive logs each contain the expected warning rejecting live scenario/backend/seed edits that require a new run.
- Offline tests: selftest 12/12, extended 6/6, analysis 6/6, interactive 15/15 — **39/39 PASS**.
- Source inventory Base/Candidate differs in exactly one tracked path: `scripts/debug/stress_test.gd`. No C++, DLL, Main.tscn, stress_test.tscn, resources or production gameplay changes. Checkout dirty state was recorded and preserved: `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, `?? C8.1-profiling.patch`.

### 16.2. Functional and lifecycle checks

- Base and Candidate lifecycle positive: PASS.
- Base and Candidate lifecycle restored: PASS.
- Base and Candidate lifecycle negative injection: EXPECTED_FAIL (the assertions were deliberately triggered; not a runtime regression).
- RAMP Historical Native/GDScript, Current Native, Custom weighted: PASS; Extended checks PASS.
- Projectiles Historical Native/GDScript, Current Native, Custom weighted: PASS.
- Death Historical Native/GDScript, Current Native, Custom weighted: PASS.
- Low-FPS Historical Native/GDScript, Current Native, Custom weighted: PASS.
- Long-fight Historical Native/GDScript, Current Native, Custom weighted: PASS (see effective-duration discrepancy in §16.5).
- Invalid pool, invalid CLI, invalid death count and invalid low-FPS overload: EXPECTED_FAIL_CLEAN.
- Extended restored: PASS.
- Interactive Native and Interactive GDScript: PASS; each has 10 CSV rows and 298 tick-frame sidecar samples. Sidecars use seed 7 and correct backend labels. Interactive analysis is descriptive only, not a performance verdict.
- Report summary: `same_backend=PASS`; `strict_cross_backend=FAIL`; `known_baseline_exact=true`.

### 16.3. Full A/B trace matrix — strict result

Mapping:
- **A:** Base Native.
- **B:** Candidate Native.
- **C:** Candidate GDScript.
- **D:** Base GDScript.
- **AB:** Base vs Candidate Native (same backend).
- **DC:** Candidate vs Base GDScript (same backend).
- **AD:** Base Native vs Base GDScript (cross backend).
- **BC:** Candidate Native vs Candidate GDScript (cross backend).

| Scenario | Steps | AB same-backend | DC same-backend | AD cross-backend | BC cross-backend | First cross-backend divergence |
|---|---:|---|---|---|---|---|
| Mixed | 3600 | PASS exact | PASS exact | FAIL strict | FAIL strict | trace line 286 / step 72 / byte offset 87,688 |
| Pack | 1200 | PASS exact | PASS exact | FAIL strict | FAIL strict | trace line 1522 / step 601 / byte offset 5,013,785 |
| Mortal | 355 | PASS exact | PASS exact | FAIL strict | FAIL strict | trace line 298 / step 75 / byte offset 111,811 |

- **Critical conclusion:** Base Native and Candidate Native traces match byte-for-byte in all three scenarios; Base GDScript and Candidate GDScript traces also match byte-for-byte in all three scenarios. The cross-backend mismatch appears in both Base (AD) and Candidate (BC), while `known_baseline_exact=true` and per-scenario historical exact checks for A/D are true. This evidence does not show a new cross-backend mismatch introduced by Draft-02.4c; it reproduces the existing baseline parity debt.
- Mixed: first mismatch at step 72 is in event-array ordering; subsequent event/shot trace lines diverge. Pack: first mismatch is in the `ev` digest on the `extra` line; body/state hashes match at that checkpoint and no non-`extra` trace lines differ in the compared files. Mortal: first mismatch at step 75 is in event-array ordering; subsequent event trace lines diverge.
- Aggregate scenario summaries are identical across A/B/C/D:
  - Mixed: 3600 steps, 8150 fires, 1808 enemy fires, 4222 hits, 164 deaths, 6 kinds, player_death=-1.
  - Pack: 1200 steps, 7676 fires, 476 enemy fires, 1741 hits, 1400 deaths, 6 kinds, player_death=-1.
  - Mortal: 355 steps, 358 fires, 37 enemy fires, 42 hits, 1 death, 2 kinds, player_death=235.
- The strict comparator/assertions remain enabled. Do not suppress AD/BC, normalize the mismatch away, reorder production events, or claim Full PASS. Result is consistent with known **DEBT-QA-003 — strict cross-backend parity FAIL**.

### 16.4. Interpretation / scope

- Full confirms the debug candidate preserves exact same-backend behavior relative to Base for Native and GDScript separately across Mixed, Pack and Mortal traces.
- Full does **not** establish strict Native/GDScript parity; it explicitly fails that matrix in both Base and Candidate. This is a known existing debt, not grounds to weaken assertions.
- Full does not provide Release runtime evidence. It does not complete `PERF-PRE-GAMEPLAY-001` (which separately requires comparable RAMP 1000/2000/3000, Mixed Horde, synthetic projectile stress and Mass Death measurements with raw CSV, Mean/P99/Max and frame-budget shares).
- Previous separate Performance remains `MEASURED_NOT_A_PERFORMANCE_VERDICT`; previous separate Endurance remains `PASS_ENDURANCE_SMOKE_ONLY` with its documented 252–269 peak enemy coverage limitation.
- Full run does not accept or integrate Draft-02.4c. Independent QA has not yet run.

### 16.5. Open Full-run metadata discrepancy

- Top-level `metadata.json` and `report.json` both record `long_fight_minutes=5.0`.
- However, all four Full long-profile process argv entries use `minutes=0.5`; the corresponding CSV `c81b_config` also records `long_fight_minutes=0.5`, with three 10-second rows per profile.
- Therefore, the Full suite's embedded Long smoke actually ran 0.5 game minutes (30 seconds) per profile, not 5 minutes. The separate Endurance run is the only evidence for four 5-minute profiles.
- Treat this as a Runner/report metadata inconsistency requiring review; do not describe the Full long subtests as five-minute endurance and do not silently amend evidence. No code change or rerun was performed during analysis.

### 16.6. Current status, archive and next action

| Gate | Current result |
|---|---|
| Offline | 39/39 PASS |
| Extended Interactive | PASS |
| Performance | MEASURED_NOT_A_PERFORMANCE_VERDICT |
| Endurance | PASS_ENDURANCE_SMOKE_ONLY (5 min/profile; peak enemy cap limitation remains) |
| Full | FAIL_STRICT — same-backend PASS; cross-backend FAIL in known DEBT-QA-003 |
| Release runtime | NOT RUN |
| Independent QA | NOT RUN |
| Integration | NOT performed; candidate remains non-integrated |

- Full evidence is a received chat attachment, locally verified as above; Drive upload/readback and archive registration are **NOT RUN / NOT ARCHIVED**. No Drive ID is claimed.
- Extended and Performance evidence are archived/read back in 03_DEVELOPMENT/Handoffs per §15; Endurance remains CHAT-LOCAL / NOT ARCHIVED per §14–15.
- Current main HEAD before this STATE update: `a24c1c340f78a13b0d4e293eedcccbe9cda7ae17`; Game base: `bbe494e7ba127b560aba87d233551e53f1ab78de`; compare: 117 ahead / 0 behind; changed paths are coordination/, plans/ and qa/, no game source paths.
- Current TASKS v2.9 still says Endurance and Full NOT RUN; DEV_LOG and RESOURCE_INDEX also predate this Full run. Coordinator must update TASKS/DEV_LOG/RESOURCE_INDEX in coordination/ scope. Developer does not edit coordination/.
- **Next action:** prepare exact candidate + patch + all four runtime evidence archives/links/hashes and explicit FAIL_STRICT/DEBT-QA-003 + metadata discrepancy for independent QA. QA must assess the known strict parity failure independently; no candidate integration or automatic debt closure. If the owner requests a Runner metadata fix, prepare it as a separate harness revision without changing production gameplay or masking strict assertions.
- Open debts remain open: DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a. `PERF-PRE-GAMEPLAY-001` remains mandatory; C8.2 remains deferred.



## 17. CT-09 / ADM-013 — Developer clean-chat round-trip, CHECKPOINT NOW и EMERGENCY HANDOFF

**Дата/время checkpoint:** 2026-12-04T19:25:36+03:00.  
**Роль / владелец:** разработчик / разработчик.  
**Repository / branch:** `Vskurilov/goblin-survivors` / `main`.  
**Main HEAD перед этим STATE-коммитом:** `ed08cb8a5e1940321f8a6b9d4e48b9ffc05ad1b3`.  
**Game/base SHA C8.1b:** `bbe494e7ba127b560aba87d233551e53f1ab78de`.  
**Candidate:** Draft-02.4c; source SHA-256 `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048`; candidate blob `scripts/debug/stress_test.gd` = `3d15f182ad03b9b3763fa3f517bbceff67519a43`.  
**Patch SHA-256:** `39043cedcb666f3186059ec4095b4fc41cb5a6e367826aeb36bb2c8a9cbbfbfb`.  
**Previous Developer STATE blob:** `e5cd13bf0d52a72bcee8a8ebd5007c5b6bdf7c69`.  
**Previous Developer STATE commit:** [`c3eab67809d3fa6e23aead8a4aed4ab377d8c42e`](https://github.com/Vskurilov/goblin-survivors/commit/c3eab67809d3fa6e23aead8a4aed4ab377d8c42e), parent `a24c1c340f78a13b0d4e293eedcccbe9cda7ae17`; verified commit changes only `plans/DEVELOPER_STATE.md`.  
**Write boundary:** this checkpoint changes only `plans/DEVELOPER_STATE.md`; no gameplay source, other plans, coordination, QA or Drive permissions are changed.

### 17.1. Git and authority verification

- Fresh GitHub main HEAD was fetched immediately before this update: `ed08cb8a5e1940321f8a6b9d4e48b9ffc05ad1b3`. The current HEAD commit `ed08cb8a5e1940321f8a6b9d4e48b9ffc05ad1b3` has parent `adb4ea6d40c55462fa045c341137464ff7b7b146` and changes only `coordination/COORDINATOR_STATE.md`.
- Compare game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de` → main: **123 commits ahead / 0 behind**. The compare includes coordination/, `plans/DEVELOPER_STATE.md` and qa/ administrative files; no gameplay source path is changed.
- Current Developer STATE blob before this write: `e5cd13bf0d52a72bcee8a8ebd5007c5b6bdf7c69`. The previous Developer STATE commit `c3eab678...` is a single-path STATE-only commit.
- Authority rechecked against PROJECT_RULES.md, ROLES.md and CONTINUITY_PROTOCOL.md: developer may independently update only `plans/DEVELOPER_STATE.md` in a separate administrative commit. No game code integration, changes to other documents, or acceptance authority.
- Current Windows working copy is not mounted/accessible in this session. Therefore `git status --short` and a fresh full local diff are **NOT ACCESSIBLE**. Last known dirty paths remain protected: `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, `?? C8.1-profiling.patch`. Do not reset, clean, revert or assume the tree is clean. No DLL was changed or rebuilt in this checkpoint; DLL hashes are N/A.

### 17.2. Developer clean-chat round-trip

- A separate Developer BOOTSTRAP REPORT was supplied from a new chat; report link: [shared Developer chat](https://chatgpt.com/share/6b12e5ca-c8f0-83ed-bb92-85b77b44e07a).
- The report independently restored the Developer role and sole write path, DEV-C8.1b / P1, Draft-02.4c, base/candidate identity, DEC-013 scope, completed Extended/Performance/Endurance checks, evidence locations, dirty-tree protection, NOT RUN items and the then-current next gate. These critical facts were consistent with the Developer STATE and source snapshot at the report's time.
- The shared transcript URL was not independently opened in the connector session; the complete report text was supplied in-chat and its technical claims were checked against GitHub/Drive sources. Thus this is recorded as **PASS WITH RISKS**, not an unqualified independent transcript audit.
- The supplied report predates later work: the latest Developer STATE now includes §16 Full run `20261204-190205-762` with `FAIL_STRICT`, and the administrative main HEAD has advanced from `a24c1c3...` to `ed08cb8a5e1940321f8a6b9d4e48b9ffc05ad1b3` through coordination-only commits. This is a legitimate post-report delta, not a reason to rewrite the earlier report. The current bootstrap re-read the latest STATE and detected the change.
- **Developer clean-chat round-trip: PASS WITH RISKS** — the second-chat report restored the correct task and constraints for its snapshot; later changes were re-synced from current primary sources.

### 17.3. Canonical artifacts and availability

| Artifact | Size | SHA-256 | Canonical location / status |
|---|---:|---|---|
| Candidate ZIP Draft-02.4c | 4,685,096 B | `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937` | Drive ID `1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q`; metadata freshly checked, application/zip, Handoffs parent |
| Developer handoff | 4,719 B | `f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd` | Drive ID `1vLlGVluvIsylQnl0HoouK8guN3vAm4ln`; metadata freshly checked, text/markdown, Handoffs parent; hash/readback previously recorded |
| Extended evidence, run `20261204-133751-065` | 198,700 B | `992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b` | Drive ID `1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9`; metadata freshly checked; prior raw readback / ZIP CRC / SHA256SUMS 166/166 PASS |
| Performance evidence, run `20261204-140328-230` | 234,209 B | `6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503` | Drive ID `1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq`; metadata freshly checked; prior raw readback / ZIP CRC / SHA256SUMS 137/137 PASS |
| Endurance evidence, run `20261204-180723-772` | 463,772 B | `46cc1628cb7b3549a6fe8e86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7` | [Drive archive](https://drive.google.com/file/d/1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz/view); ID `1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz`; metadata SHA-256 and size match source; Handoffs parent |
| Full evidence, run `20261204-190205-762` | 9,525,239 B | `988dd62041ee5981805e7fae1416cfaae752cc9578af03b8d90dc45c537484da` | [Drive archive](https://drive.google.com/file/d/1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53/view); ID `1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53`; metadata SHA-256 and size match source; Handoffs parent |

- Candidate ZIP, handoff, Extended, Performance, Endurance and Full files are now in `03_DEVELOPMENT/Handoffs`. Endurance and Full were uploaded from the exact user-provided raw ZIPs; Drive metadata readback returns exact source size and SHA-256 for both. Their internal ZIP CRC and SHA256SUMS were independently rechecked in this session. Full details are in §18.
- All six candidate/handoff/evidence resources in this table are canonical Drive resources; no Endurance/Full chat-local evidence blocker remains. Metadata readback is not a second byte download, but Drive's stored SHA-256 checksums match the source byte hashes exactly.
- Candidate ZIP contains the approved patch; source/patch hashes remain as recorded above. No new build, DLL or runtime test was created/performed during this archive follow-up.

### 17.4. Runtime and test status at this checkpoint

| Gate | Actual result | Limitation |
|---|---|---|
| Offline | 39/39 PASS | Does not replace Godot runtime or QA |
| Extended Interactive | PASS: 27 PASS + 4 EXPECTED_FAIL_CLEAN + 1 PASS_BYTE_EXACT; Native/GDScript Interactive PASS | Smoke only |
| Performance | `MEASURED_NOT_A_PERFORMANCE_VERDICT`; 12/12 processes, 36 windows | Measurement only; no acceptance verdict |
| Endurance | `PASS_ENDURANCE_SMOKE_ONLY`; four profiles | Configured cap 1000 not reached; maximum observed boundary 269 |
| Full | `FAIL_STRICT`; same-backend Base/Candidate parity PASS; strict cross-backend Native/GDScript parity FAIL in Base and Candidate | Reproduces known DEBT-QA-003; do not suppress assertions or call Full PASS |
| Full Long subtest metadata | Top-level metadata says 5.0 min; process argv and CSV show 0.5 min | Open runner/report discrepancy; no silent evidence correction |
| Release runtime | NOT RUN | No Release proof |
| Independent C8.1b QA | NOT RUN | Exact handoff/evidence package still required |
| Integration / manager acceptance | NOT DONE | Candidate remains non-integrated, not QA READY and not accepted |

Full run details, environment, trace matrix, expected failures and discrepancy remain in §16. Performance/Endurance limits remain in §§13–15. No tests or builds were run in this checkpoint.

### 17.5. CT-09 / CHECKPOINT NOW / EMERGENCY HANDOFF result — updated 2026-12-04T20:05:50+03:00

| Check | Result | Reason |
|---|---|---|
| Developer clean-chat round-trip | **PASS WITH RISKS** | A separate clean chat produced the full BOOTSTRAP REPORT supplied in this conversation. It recovered the Developer role and sole write path, DEV-C8.1b, base/candidate identity, DEC-013 scope, known results, artifacts, protected local changes, risks and next step. The shared transcript URL itself was not independently opened; later Full and Draft-02.4d changes were refreshed from current GitHub STATE. |
| CHECKPOINT NOW | **PASS WITH RISKS** | Owner STATE is published/read back; administrative HEAD and game/base SHA are distinct; the six-item CT-09 preservation inventory is available by canonical Drive IDs. Coordinator independently downloaded the Endurance and Full Drive objects and verified raw bytes, ZIP CRC and internal sums. Last-known dirty paths are recorded and protected; the current Windows checkout was not re-inspected and remains a residual risk. |
| EMERGENCY HANDOFF | **PASS WITH RISKS** | Procedural handoff/bootstrap, artifact inventory, known limitations and next action are recorded; no item in the six-item CT-09 preservation inventory remains chat-local. Historical platform-incident details are NOT CAPTURED / UNKNOWN and remain a residual documentation risk. |
| Developer CT-09 overall | **PASS WITH RISKS** | Required clean-chat recovery, owner STATE publication and canonical preservation/readback of the six-item CT-09 inventory are complete. Residual risks: unverified current Windows working-copy state and incomplete historical incident evidence. These are disclosed, not reconstructed, and do not block ADM-013 under the coordinator's current scope clarification. |

Platform incident fields: exact system notification text, screenshot, original incident chat ID/URL, exact incident time/timezone, browser console/HAR and Support case are **NOT CAPTURED**. The supplied shared-chat URL identifies the BOOTSTRAP REPORT, not necessarily the original incident chat. Whether the original incident chat accepted messages or offered Branch in new chat is **UNKNOWN**. This current checkpoint chat accepted the user's message; that does not establish the state of the earlier incident chat. The exact context meter, hidden threshold, guaranteed warning and background monitoring are unavailable; warnings remain heuristic only. These are explicitly retained as residual risks, not presented as verified incident facts.

No reset/clean/revert was performed in this administrative follow-up. The current Windows working copy was not accessible for a fresh `git status --short` / full diff check; last-known dirty paths remain `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, `?? C8.1-profiling.patch`. They are recorded as last-known, not claimed as freshly verified. No gameplay edit, build or runtime test was performed for CT-09. Coordinator clarification in `COORDINATOR_STATE.md` §19 states that a fresh Windows status is useful if available but is not a separate ADM-013 gate.

### 17.6. Next action — updated 2026-12-04T20:05:50+03:00

**CT-09 / ADM-013:** the developer-owned action is complete. **Next executor: coordinator.** Verify this owner STATE commit, its single-file diff and readback, the canonical artifact links/hashes, and the three role verdicts; then close ADM-013 if no new discrepancy is found. No further developer upload or Windows checkout inspection is required as a separate ADM-013 gate.

**Separate engineering workstream DEV-C8.1b:** follow §20.5. The next technical gate is a separate Endurance runtime on Runner Draft-02.4d, followed by contract/CSV/peak/cap analysis and an exact handoff for independent QA. The Draft-02.4d Full runtime is already recorded in §20 and remains FAIL_STRICT due to DEBT-QA-003. This technical work is not part of ADM-013 and no tests were run in this administrative checkpoint.

**Residual local-state risk:** the current Windows working copy remains unverified. Last-known dirty paths are `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, `?? C8.1-profiling.patch`; do not reset/clean/revert. This is disclosed rather than inferred to be clean.

**Coordination-source reconciliation (outside developer write authority):** current `RESOURCE_INDEX.md` RES-009 and `COORDINATOR_STATE.md` §19.4 register and verify the six-item CT-09 archive set. `TASKS.md` and `PROJECT_ENTRYPOINT.md` still contain stale CHAT-LOCAL / NOT ARCHIVED wording for the Draft-02.4c Endurance/Full files. Coordinator owns that synchronization; developer does not edit `coordination/`.

### 17.7. Historical bootstrap for the next Developer chat

**Superseded by the Draft-02.4d-aware bootstrap in §20.6.** Retained here as the snapshot written at the earlier Draft-02.4c checkpoint.

> Ты — разработчик Beard ’n’ Horde. Это новый чат; не полагайся на историю предыдущей переписки или автоматически созданное summary.
>
> До любых изменений прочитай актуальные `coordination/PROJECT_ENTRYPOINT.md`, `PROJECT_RULES.md`, `ROLES.md`, `CONTINUITY_PROTOCOL.md`, `CONTINUITY_ACCEPTANCE_TEST.md`, `RESOURCE_INDEX.md`, `TASKS.md`, `DEV_LOG.md` и `plans/DEVELOPER_STATE.md`.
>
> Получи свежий GitHub main HEAD и отдельно игровой/base SHA. Проверь последний Developer STATE commit и diff. Единственный разрешённый путь записи — `plans/DEVELOPER_STATE.md`; не меняй игровые исходники, другие документы, coordination/ или qa/, не интегрируй код и не принимай результат.
>
> Активная задача — DEV-C8.1b / P1, Draft-02.4c. Full run `20261204-190205-762` завершился `FAIL_STRICT`: same-backend parity PASS, strict Native/GDScript cross-backend parity FAIL по DEBT-QA-003. Не ослабляй assertions. Performance — measurement без verdict; Endurance — smoke-only, cap 1000 не достигнут. Release runtime и independent QA NOT RUN.
>
> Проверь Drive RES-009: Candidate ZIP, handoff, Extended, Performance, Endurance и Full evidence. Endurance Drive ID `1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz`; Full Drive ID `1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53`. Сверь метаданные с §18. Сохраняй последние известные dirty paths `scenes/Main.tscn`, `scenes/debug/stress_test.tscn`, `C8.1-profiling.patch`; не выполняй reset/clean/revert.
>
> Перед продолжением сообщи актуальные HEAD/base SHA, статус задачи, расхождения coordination-документов, доступность всех evidence, блокеры и один точный следующий шаг. Не запускай тесты, не меняй код и не загружай дубликаты без отдельного основания/разрешения.


## 18. Follow-up после получения оригинальных Endurance и Full ZIP

**Дата/время:** 2026-12-04T19:36:51+03:00.  
**Триггер:** руководитель передал два исходных evidence ZIP в этот чат.  
**Main HEAD перед STATE follow-up:** `8cb9f1f2fe81ab7c79a2fd984936b0cc41d383c7`; игровой/base SHA остаётся `bbe494e7ba127b560aba87d233551e53f1ab78de`.  
**Scope:** проверка двух архивов и сохранение оригинальных байтов в существующей папке `03_DEVELOPMENT/Handoffs`. Никакие игровые файлы, coordination/, qa/, настройки доступа или runtime-тесты не менялись.

### 18.1. Source archive verification

| Suite / run | User attachment name | Size | Source SHA-256 | ZIP entries / CRC | Internal SHA256SUMS |
|---|---|---:|---|---|---|
| Full / `20261204-190205-762` | `C8.1b-draft02-evidence(10).zip` | 9,525,239 B | `988dd62041ee5981805e7fae1416cfaae752cc9578af03b8d90dc45c537484da` | 251 entries; ZIP test PASS | 250/250 PASS |
| Endurance / `20261204-180723-772` | `C8.1b-draft02-evidence(20261204-163419).zip` | 463,772 B | `46cc1628cb7b3549a6fe8e86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7` | 62 entries; ZIP test PASS | 61/61 PASS |

- Both archives contain `metadata.json`, `reference-check.json`, `report.json`, `source-inventory.json` and `SHA256SUMS.txt`. Every listed internal file hash was recalculated against the archive bytes; no missing files or hash mismatches.
- Both metadata files identify base `bbe494e7ba127b560aba87d233551e53f1ab78de`, runner `DRAFT-02.4c-INTERACTIVE-CONTEXT-SEED-FIX`, Godot `4.6.3.stable.steam.7d41c59c4`, Windows 11 and DEBUG editor executable; neither archive is Release proof.
- Full `report.json`: `status=FAIL_STRICT`, `same_backend=PASS`, `strict_cross_backend=FAIL`, `known_baseline_exact=true`; accepted QA-003 parity remains red and strict assertions were not suppressed.
- Endurance `report.json`: `status=PASS_ENDURANCE_SMOKE_ONLY`; `same_backend`, `strict_cross_backend` and `known_baseline_exact` are `NOT_RUN`. This remains smoke-only, not a Full parity result or acceptance verdict.

### 18.2. Canonical Drive upload and readback

Both exact source ZIPs were uploaded to the already-existing folder `03_DEVELOPMENT/Handoffs` (parent ID `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d`). No duplicate was present before upload. After upload, Drive metadata readback returned matching file size, MIME and SHA-256 checksum:

| Suite | Canonical Drive title | Drive ID | Readback size | Readback SHA-256 | Status |
|---|---|---|---:|---|---|
| Full | `C8.1b-draft02-evidence(20261204-190205-762).zip` | `1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53` | 9,525,239 B | `988dd62041ee5981805e7fae1416cfaae752cc9578af03b8d90dc45c537484da` | VERIFIED |
| Endurance | `C8.1b-draft02-evidence(20261204-180723-772).zip` | `1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz` | 463,772 B | `46cc1628cb7b3549a6fe8e86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7` | VERIFIED |

- [Full evidence ZIP](https://drive.google.com/file/d/1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53/view)
- [Endurance evidence ZIP](https://drive.google.com/file/d/1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz/view)
- Drive reports `application/zip`, the expected Handoffs parent ID, and SHA-256 values exactly equal to the source files. This is metadata checksum readback; the archive bytes were locally validated before upload. No repackage or modification was performed.

### 18.3. Updated status and remaining developer-side input — superseded by §21

- **Evidence preservation:** PASS. Both original Draft-02.4c Endurance and Full ZIPs are canonical Drive resources. The coordinator subsequently downloaded the actual Drive objects and independently verified raw bytes, SHA-256, ZIP CRC and internal SHA256SUMS; see `COORDINATOR_STATE.md` §19.4.
- **CHECKPOINT NOW:** **PASS WITH RISKS.** Owner STATE and archive inventory are published; current Windows working-copy HEAD/status/full diff were not re-inspected. Last-known dirty paths remain explicitly recorded and protected; this is a residual risk, not an ADM-013 blocker under the coordinator's scope clarification.
- **EMERGENCY HANDOFF:** **PASS WITH RISKS.** Procedural handoff and evidence preservation are complete. Original platform-incident details remain NOT CAPTURED / UNKNOWN where applicable; do not invent notification text, time, screenshot or old-chat behavior.
- **C8.1b remains separate:** Draft-02.4c Full is `FAIL_STRICT`; Draft-02.4c Endurance is `PASS_ENDURANCE_SMOKE_ONLY`; Draft-02.4d Full runtime is recorded in §20 and is also `FAIL_STRICT` on the known strict cross-backend parity issue. Draft-02.4d Endurance, Release runtime, independent QA, integration and manager acceptance remain NOT RUN / NOT DONE.
- **New technical evidence distinction:** Draft-02.4d Full evidence in §20.5 is a later technical-run artifact and remains CHAT-LOCAL / NOT ARCHIVED; no Drive ID is claimed. It must be preserved before the subsequent technical QA handoff, but it is separate from the six-item Draft-02.4c archive set used for this ADM-013 closeout.
- **Developer-side CT-09 action:** complete. No additional ZIP or Windows command output is required for ADM-013. Next action is coordinator verification of the new owner STATE-only commit and closeout.
- Developer still does not edit `coordination/` or `qa/`; coordinator owns reconciliation of stale TASKS / PROJECT_ENTRYPOINT archive wording with RES-009 and the latest raw Drive readback.

## 19. Draft-02.4d — Runner suite-contract correction (04.12.2026)

### 19.1. Исходная проблема и точное толкование

- Full evidence Draft-02.4c: Run ID `20261204-190205-762`; SHA-256 `988dd62041ee5981805e7fae1416cfaae752cc9578af03b8d90dc45c537484da`.
- `metadata.json` и `report.json` верхнего уровня ошибочно сообщали `long_fight_minutes=5.0`, тогда как четыре фактических Full long-процесса и CSV config запускали 0.5 min = 30 sec, три окна по 10 sec.
- **Уточнение:** Full `cap=24` — намеренно короткий функциональный smoke, а не случайная ошибка нагрузки. Недостаток был в смешении его с Endurance и неверной длительности в общей metadata.
- Endurance 02.4c действительно работал 5 min / 30 rows на профиль. `max_alive_cap=1000` — верхняя граница Spawner, а не требование иметь 1000 живых врагов. Фактические peak: Historical Native 255, Historical GDScript 269, Current Native 254, Current GDScript 252. Произвольный minimum population threshold не вводился.

### 19.2. Runner Draft-02.4d

- **Revision:** `DRAFT-02.4d-RUNNER-CONTRACT-FIX`.
- **Archive:** `C8.1b-Developer-Draft-02-4d-RUNNER-CONTRACT-FIX.zip`, 4,696,907 bytes; SHA-256 `ebd40a251384afd0e80d950c17a7643593f1b0ceec72594b5f49ad0d99170b2a`.
- **Google Drive:** ID `1tfSi0YxKG6ydAbBYGo0m1MmArjC3ylOI`; `application/zip`; 4,696,907 bytes; Drive metadata SHA-256 matches; parent `03_DEVELOPMENT/Handoffs` ID `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d`. [Drive archive](https://drive.google.com/file/d/1tfSi0YxKG6ydAbBYGo0m1MmArjC3ylOI/view).
- New `suite_contract` schema v1 is emitted into both metadata and report. Full/Extended short smoke and Endurance are separate contracts; ambiguous top-level `long_fight_minutes` removed.
- Full/Extended smoke: 0.5 min / 30 sec / 3 rows / 10 sec per row / max-alive cap 24; CSV names `long-smoke-*`; report records actual duration, rows, observed peak/types and cap utilization.
- Endurance: default 5 min / 300 sec / 30 rows per profile / 10 sec per row / max-alive cap 1000; report records actual duration, rows, peak alive, cap utilization and explicit `upper_bound_not_population_target` semantics.
- `--long-fight-minutes` is accepted only for `endurance` / `all`; PowerShell wrapper passes it only for these modes and rejects explicit use in other modes.
- Long validator checks total observed game seconds, expected rows/windows, config duration, row interval and max-alive cap.
- Runner files changed: `Run-C8.1b-Draft.ps1`, `tools/run_ab.py`, `tools/validate_extended.py`; new `tools/test_runner_contract.py` (12 tests); README, manifest, changelog, verification and handoff updated.
- Game candidate source and game patch remain byte-exact to Draft-02.4c. No game file, C++, DLL, production scene, resource, gameplay contract or QA assertion changed.

### 19.3. Verification

- Offline suite: selftest 12/12, extended 6/6, analysis 6/6, interactive 15/15, Runner contract 12/12 — **51/51 PASS**.
- Python compile: PASS; Runner `--help`: PASS.
- Previous Full Long CSV re-analysis against new contract: 4/4 PASS; each 30 sec / 3 rows / cap24.
- Previous Endurance CSV re-analysis: 4/4 PASS; each 300 sec / 30 rows / cap1000; peaks 255/269/254/252.
- Package manifest inventory: 40/40 file hashes PASS; `SHA256SUMS.txt`: 41/41 PASS; ZIP 42 entries / CRC PASS.
- **Windows/Godot runtime Draft-02.4d: NOT RUN. PowerShell execution on Windows: NOT RUN.** Offline and historical-evidence checks do not constitute new runtime evidence.
- Existing Draft-02.4c Full remains `FAIL_STRICT` due to known `DEBT-QA-003`. Runner fix does not change parity and does not convert it to PASS.

### 19.4. Next action / status

1. Руководитель запускает Full на новой папке Draft-02.4d; проверяются suite_contract, четыре `long-smoke-*` CSV и реальная длительность.
2. После анализа Full отдельно запускается Endurance на Draft-02.4d; проверяются 300 sec / 30 rows на профиль и фактический peak.
3. Передать новые ZIP, SHA и логи для анализа. Если Full возвращает `FAIL_STRICT` по DEBT-QA-003, это остаётся FAIL, а не ошибка Runner и не PASS.
4. Независимый QA, Release runtime, интеграция и принятие руководителем остаются отдельными gates / NOT RUN.

- Current main HEAD before this STATE update: `b8b3b0feb996000417d83f67fc92801ebbc01c4a`; Game base `bbe494e7ba127b560aba87d233551e53f1ab78de`; compare 130 ahead / 0 behind. Changes since game base are administrative only; no game source paths.
- Current coordination TASKS v3.0 / RESOURCE_INDEX RES-009 still need registration of Draft-02.4d Runner archive and reconciliation of C8.1b gates; developer does not edit `coordination/`.
- Open debts remain open: DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a. `PERF-PRE-GAMEPLAY-001` remains mandatory; C8.2 remains deferred.

### 19.5. Bootstrap update

> Продолжай DEV-C8.1b как разработчик. Точный игровой кандидат остаётся Draft-02.4c на base `bbe494e7ba127b560aba87d233551e53f1ab78de`; Runner kit — Draft-02.4d (`DRAFT-02.4d-RUNNER-CONTRACT-FIX`), Drive ID `1tfSi0YxKG6ydAbBYGo0m1MmArjC3ylOI`, SHA-256 `ebd40a251384afd0e80d950c17a7643593f1b0ceec72594b5f49ad0d99170b2a`. Сначала прочитай актуальный main и `plans/DEVELOPER_STATE.md`; единственный write path — этот STATE. Windows/Godot runtime Draft-02.4d NOT RUN. Запусти Full, проверь suite_contract и фактические CSV, затем отдельно Endurance. Не ослабляй strict parity; DEBT-QA-003 остаётся OPEN. Не интегрируй патч, не меняй coordination/ или qa/.



## 20. Draft-02.4d — Windows Full runtime evidence (04.12.2026)

### 20.1. Идентификация и целостность

- Run ID: 20261204-194837-110; metadata timestamp 2026-12-04T16:48:38.174614+00:00 (19:48:38 +03).
- Evidence: user-provided C8.1b-draft02-evidence(20261204-170038).zip, 9,527,630 bytes; SHA-256 b6c05798f1e410e0f837c89b3863d38f93fc81e571defa3af0f541739946feca.
- ZIP: 253 entries; CRC PASS; SHA256SUMS: 252/252 payload files PASS.
- Runner revision: DRAFT-02.4d-RUNNER-CONTRACT-FIX; suite full; report status FAIL_STRICT.
- Game base: bbe494e7ba127b560aba87d233551e53f1ab78de. Candidate source SHA-256 eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048; reference check PASS_BYTE_EXACT.
- Environment: Windows 11 build 22631; Godot 4.6.3.stable.steam.7d41c59c4; DEBUG editor executable; Intel Core i5-9400F / 6 cores; NVIDIA RTX 4060; Mobile renderer / D3D12; 1280×720 window, 640×360 view, VSync off; physics TPS 60. No Release proof.
- Process evidence: 49 Godot process records; 43 exit code 0, 6 expected nonzero negative-test exits (2 lifecycle EXPECTED_FAIL, 4 invalid setup/CLI EXPECTED_FAIL_CLEAN); zero timeouts. 49 Godot logs scanned; no unexpected SCRIPT ERROR or parse error. Ten ERROR lines belong only to the six deliberate negative probes.
- Offline suite recorded in report: selftest 12/12, extended 6/6, analysis 6/6, interactive 15/15, Runner contract 12/12 — 51/51 PASS.
- Source inventory Base/Candidate differs in exactly one tracked path: scripts/debug/stress_test.gd. No C++, DLL, Main.tscn, stress_test.tscn, resources or production gameplay paths changed. Checkout dirty state preserved in evidence: M scenes/Main.tscn, M scenes/debug/stress_test.tscn, ?? C8.1-profiling.patch.

### 20.2. Draft-02.4d Runner contract — runtime-confirmed

- metadata.json and report.json both contain suite_contract.schema_version=1, suite=full, Full smoke duration_minutes=0.5, duration_seconds=30.0, row_seconds=10.0, expected_rows=3, max_alive_cap=24, cap_semantics=upper_bound_not_population_target.
- Endurance contract correctly has applicable=false and null duration/cap fields in this Full run; ambiguous top-level generic long_fight_minutes is absent.
- Four actual Godot process argv entries use minutes=0.5 row=10 cap=24; all four CSV c81b_config headers agree.
- Four long-smoke-*.csv files each contain exactly three complete 10-second rows; each row records 600 ticks at 60 TPS. Sum of observed game time is exactly 30 seconds/profile.
- Reported peak alive count is 24/24 (100% cap utilization) in all four profiles. The cap is an upper bound, not a population target.
- Conclusion: the Draft-02.4c metadata defect (5.0 min declared vs 0.5 min actually executed) is fixed and independently confirmed through metadata, report, process argv and CSV. This is new Windows/Godot runtime evidence for the Runner correction.

### 20.3. Full Long smoke profile observations and coverage limit

| Profile | Peak alive | End-of-window observed types |
|---|---:|---|
| Historical Native | 24 | Archer, Goblin |
| Historical GDScript | 24 | Archer, Goblin |
| Current Native | 24 | Goblin |
| Custom weighted | 24 | Goblin |

- All four profiles completed the 30-second smoke and reached the configured cap.
- observed_types is derived from end-of-window alive counts plus direct stress spawns; the validator explicitly does not claim complete ordinary-spawner spawn history. These observations therefore do not prove that only these types ever spawned.
- No minimum pool-type coverage threshold is part of the approved Full Long smoke contract. The smoke is explicitly short_functional_smoke_not_endurance; do not reinterpret its PASS as proof that all six Historical types or all unique Custom types were exercised. If full pool diversity is required, define a separate deterministic pool-coverage fixture/criterion and obtain approval before implementation. No arbitrary threshold or new gameplay change is introduced here.

### 20.4. Full strict result

- same_backend=PASS; strict_cross_backend=FAIL; known_baseline_exact=true. Strict assertions remain enabled.
- Base Native ↔ Candidate Native (AB): PASS byte-exact in Mixed, Pack and Mortal.
- Candidate GDScript ↔ Base GDScript (DC): PASS byte-exact in Mixed, Pack and Mortal.
- Base Native ↔ Base GDScript (AD): FAIL in all three scenarios.
- Candidate Native ↔ Candidate GDScript (BC): FAIL in all three scenarios.
- First cross-backend divergences remain the same known pattern: Mixed line 286 / step 72 / byte offset 87,688; Pack line 1522 / step 601 / byte offset 5,013,785; Mortal line 298 / step 75 / byte offset 111,811.
- The report reproduces known DEBT-QA-003; evidence does not show a new same-backend regression introduced by Draft-02.4d. Do not normalize trace differences, suppress assertions, reorder production events or call Full PASS.

### 20.5. Gate status and next action

| Gate | Draft-02.4d result |
|---|---|
| Offline | 51/51 PASS |
| Full Long smoke contract | PASS — 4 profiles × 30 sec × 3 complete rows |
| Full same-backend parity | PASS |
| Full strict cross-backend parity | FAIL — known DEBT-QA-003 |
| Full overall | FAIL_STRICT |
| Endurance on Draft-02.4d | NOT RUN |
| Performance on Draft-02.4d | NOT RUN |
| Release runtime | NOT RUN |
| Independent QA | NOT RUN |
| Integration / manager acceptance | NOT DONE |

- New Full evidence is a received chat attachment; SHA and internal checksums verified locally. Google Drive upload/readback and archive registration are NOT RUN / NOT ARCHIVED. No Drive ID is claimed.
- Current main HEAD before this STATE update: fd98a58471cf6f0201ff987197cab6ecd3bf5165; game base bbe494e7ba127b560aba87d233551e53f1ab78de; compare: 141 ahead / 0 behind. Changed paths since game base are administrative only (coordination/, plans/, qa/); no game source paths.
- Current coordination TASKS/DEV_LOG/RESOURCE_INDEX are not edited by developer. Coordinator should reconcile administrative tracking of Draft-02.4d Full evidence and the FAIL_STRICT result.
- Next action: run separate Draft-02.4d Endurance; inspect 5-minute / 30-row-per-profile contract and actual peak/cap utilization. Do not launch Performance or all before reviewing Endurance. Then prepare exact candidate/evidence handoff for independent QA. The old Draft-02.4c Endurance PASS_ENDURANCE_SMOKE_ONLY is historical evidence and does not constitute a Draft-02.4d runtime check.
- Open debts remain open: DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a. PERF-PRE-GAMEPLAY-001 remains mandatory; C8.2 remains deferred.

### 20.6. Bootstrap for the next Developer chat

> Продолжай DEV-C8.1b / P1. Сначала прочитай актуальные PROJECT_ENTRYPOINT, PROJECT_RULES, ROLES, CONTINUITY_PROTOCOL, TASKS, DEV_LOG и DEVELOPER_STATE; проверь свежий main HEAD и game base. Runner kit Draft-02.4d (DRAFT-02.4d-RUNNER-CONTRACT-FIX) прошёл Windows Full runtime contract: 30 sec / 3×10 sec / cap24 совпадают в metadata, report, argv и CSV. Full evidence Run ID 20261204-194837-110, SHA-256 b6c05798f1e410e0f837c89b3863d38f93fc81e571defa3af0f541739946feca, пока CHAT-LOCAL / NOT ARCHIVED. Full overall FAIL_STRICT по известному DEBT-QA-003; same-backend PASS, cross-backend FAIL; не ослаблять assertions. Offline 51/51 PASS. Следующий шаг — отдельный Endurance на Draft-02.4d. Не интегрировать игровой patch, не менять coordination/ или qa/, не считать Full PASS. Единственный write path — plans/DEVELOPER_STATE.md.



## 21. Developer CT-09 / ADM-013 owner closeout checkpoint

**Дата/время:** 2026-12-04T20:05:50+03:00.  
**Роль / владелец:** разработчик / разработчик.  
**Repository / branch:** `Vskurilov/goblin-survivors` / `main`.  
**Administrative main HEAD immediately before this STATE-only commit:** `1ccbb802b9415c396a44aca1f6e30d0f2c420943`.  
**Game/base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`.  
**Previous Developer STATE blob:** `09cfb10e492888aed0f749a511be5fe0b63e5238`.  
**Write scope:** only `plans/DEVELOPER_STATE.md`; no gameplay, coordination, QA, other plan files, Drive permissions or technical acceptance state changed.

### 21.1. CT-09 owner verdict

**Developer CT-09: PASS WITH RISKS.** This supersedes the earlier `PARTIAL / NOT READY TO CLOSE ADM-013` wording in the original §17.5 snapshot.

- **Clean-chat round-trip: PASS WITH RISKS.** A separate clean Developer chat produced the BOOTSTRAP REPORT supplied in this conversation. It recovered the Developer role and sole write path, DEV-C8.1b, base/candidate identity, DEC-013 scope, known results, artifacts, protected local changes, limitations and next action. The shared transcript URL itself was not independently opened in the connector session; the complete report text was supplied and its material claims were compared with current GitHub/Drive sources. Later Draft-02.4c Full and Draft-02.4d runner/runtime updates were re-read from current GitHub STATE, not inferred from the older report.
- **CHECKPOINT NOW: PASS WITH RISKS.** The current STATE, administrative HEAD/game SHA, artifact inventory, test status, residual risks and next executor are recorded. The current Windows checkout was not available for a fresh `git status --short` / full diff; last-known dirty paths are listed and no reset/clean/revert was performed. This remains a disclosed residual risk, not a separate ADM-013 blocker under the coordinator's current scope correction.
- **EMERGENCY HANDOFF: PASS WITH RISKS.** The procedural handoff, canonical evidence references, bootstrap for a new Developer chat and explicit unknowns are recorded. Historical incident evidence remains incomplete as listed below; no platform notification or old-chat behavior is reconstructed.

### 21.2. Canonical six-item CT-09 developer archive set

The six items below are registered under `03_DEVELOPMENT/Handoffs` / RESOURCE_INDEX RES-009:

| Artifact | Drive ID | Size | SHA-256 |
|---|---|---:|---|
| Candidate Draft-02.4c ZIP | `1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q` | 4,685,096 B | `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937` |
| Developer handoff | `1vLlGVluvIsylQnl0HoouK8guN3vAm4ln` | 4,719 B | `f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd` |
| Extended run `20261204-133751-065` | `1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9` | 198,700 B | `992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b` |
| Performance run `20261204-140328-230` | `1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq` | 234,209 B | `6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503` |
| Endurance run `20261204-180723-772` | `1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz` | 463,772 B | `46cc1628cb7b3549a6fe8e86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7` |
| Full run `20261204-190205-762` | `1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53` | 9,525,239 B | `988dd62041ee5981805e7fae1416cfaae752cc9578af03b8d90dc45c537484da` |

- Endurance and Full: coordinator independently downloaded raw Drive objects and verified exact source SHA-256, ZIP CRC (62 / 251 entries) and internal SHA256SUMS (61/61 / 250/250); Drive metadata confirms `application/zip`, exact byte size/SHA-256 and Handoffs parent. Links and detailed checks are in §18.2 and `COORDINATOR_STATE.md` §19.4.
- Candidate, handoff, Extended and Performance remain as previously verified in §§3, 15, 17.3 and RESOURCE_INDEX RES-009. No duplicate uploads or repackaging were performed in this closeout.
- Draft-02.4d Full run `20261204-194837-110` is a later technical evidence item recorded in §20. Its original ZIP remains CHAT-LOCAL / NOT ARCHIVED in this session; it is explicitly excluded from the six-item Draft-02.4c CT-09 preservation set and must be archived before the later Draft-02.4d technical QA handoff. No Drive ID is claimed for it.
- Evidence preservation is an administrative continuity check only. It does not convert either Draft-02.4c or Draft-02.4d Full `FAIL_STRICT` result into PASS or accept C8.1b.

### 21.3. Residual risks and non-blocking unknowns

- **Windows working copy:** current checkout is not accessible in this session; no fresh local HEAD/status/full diff was obtained. Last-known dirty paths remain `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, `?? C8.1-profiling.patch`. Their present existence/content is not claimed as freshly verified. Do not reset/clean/revert.
- **Historical platform incident:** exact notification text, screenshot, original incident chat ID/URL, timestamp/timezone, model/browser/OS details, HAR/console and Support case remain NOT CAPTURED; whether the original chat accepted messages or exposed Branch in new chat remains UNKNOWN.
- **Context Guard limitation:** exact remaining context, hidden threshold, guaranteed pre-limit warning and background monitoring are unavailable. Warnings are heuristic and only appear in active responses.
- These items remain explicitly disclosed residual risks. The coordinator's current ADM-013 scope correction treats historical incident details and fresh Windows status as non-blocking when unavailable and accurately recorded.

### 21.4. Technical workstream remains separate

- DEV-C8.1b remains IN PROGRESS. Draft-02.4c Full is `FAIL_STRICT`; Draft-02.4c Endurance is `PASS_ENDURANCE_SMOKE_ONLY`; Performance is `MEASURED_NOT_A_PERFORMANCE_VERDICT`. Draft-02.4d Full runtime is also `FAIL_STRICT` due to known DEBT-QA-003.
- Draft-02.4d is a runner-only suite-contract correction. Its Full Long smoke contract is runtime-confirmed in §20; Draft-02.4d Endurance, Performance, Release runtime and independent QA remain NOT RUN. Do not weaken strict parity assertions.
- Integration and manager acceptance remain NOT DONE. No test, build, integration or game-code change was performed for this CT-09 administrative closeout.

### 21.5. Next action

**Executor:** coordinator.  
**Action:** verify this STATE-only commit, full diff/readback, canonical links and hashes, current main/game SHA and the three role CT-09 results; then close ADM-013 if no new administrative discrepancy is found.  
**Precondition:** this commit is visible on GitHub main and the only changed path is `plans/DEVELOPER_STATE.md`.  
**Developer action remaining for ADM-013:** none unless the coordinator identifies a concrete discrepancy.  
**Separate technical next step:** preserve the new Draft-02.4d Full raw ZIP, then run separate Draft-02.4d Endurance and prepare the exact technical handoff for independent QA.


## 22. Draft-02.4d — Windows Endurance runtime evidence (04.12.2026)

### 22.1. Идентификация и целостность

- **Run / WorkRoot:** `20261204-200714-787` (ID recovered from evidence paths); metadata timestamp `2026-12-04T17:07:15.663301Z` (20:07:15 +03).
- **Evidence:** user-provided `C8.1b-draft02-evidence(20261204-172927).zip`, 465,309 bytes; SHA-256 `3496761dd0b0786e27de9cab4750dd3fe7d93805f45d7b8a8a41f0aac35a50a7`.
- ZIP: 64 entries; CRC PASS; `SHA256SUMS.txt`: 63/63 payload files PASS; no unlisted payload entries.
- Runner revision: `DRAFT-02.4d-RUNNER-CONTRACT-FIX`; suite `endurance`; report status `PASS_ENDURANCE_SMOKE_ONLY`.
- Game base: `bbe494e7ba127b560aba87d233551e53f1ab78de`. Candidate source SHA-256 `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048`; reference check `PASS_BYTE_EXACT`.
- Environment: Windows 11 build 22631; Godot `4.6.3.stable.steam.7d41c59c4`; DEBUG editor executable (no Release proof); Intel Core i5-9400F / 6 cores; NVIDIA RTX 4060; Mobile renderer / D3D12; 1280×720 window, 640×360 view, VSync off; physics TPS 60.
- Process records: 8 total (base/candidate import+parse: 4; endurance profiles: 4); all exit code 0; no timeouts. 34 log files scanned; no `ERROR`, `SCRIPT ERROR`, parse error or warning found.
- Offline tests: selftest 12/12, extended 6/6, analysis 6/6, interactive 15/15, runner contract 12/12 — **51/51 PASS**.
- Source inventory: 255 paths in Base and Candidate; exactly one changed tracked path, `scripts/debug/stress_test.gd`. No C++, DLL, Main.tscn, stress_test.tscn, resource or production gameplay path changed. Supplied checkout dirty state preserved: `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, `?? C8.1-profiling.patch`.

### 22.2. Runner suite-contract verification

- `metadata.json` and `report.json` contain identical `suite_contract` objects: schema v1, suite `endurance`; Full smoke `applicable=false`; Endurance `applicable=true`.
- Endurance contract: 5.0 min / 300 sec; 10 sec per row; 30 expected rows per profile; cap 1000; `cap_semantics=upper_bound_not_population_target`; `minimum_alive_target=null`.
- All four Godot argv records carry `minutes=5.0`, `row=10`, `cap=1000`, seed 7 and expected backend/pool. CSV `c81b_config` headers agree.
- Four CSVs each contain exactly 30 complete rows; all rows `window_complete=1`, `config_changed=0`, each row reports 10.0 game seconds. Total observed game time is exactly 300 sec/profile. Total across profiles is 1,200 sec (20 game minutes).
- Four tick-frame sidecars contain 71,991 samples total (17,997 Historical Native; 17,998 in each other profile); backend labels and seed 7 are consistent.
- **Conclusion:** Draft-02.4d Endurance contract is runtime-confirmed. This does not upgrade the suite beyond its explicit `PASS_ENDURANCE_SMOKE_ONLY` meaning.

### 22.3. Actual load and pool coverage limitation

| Profile | Peak sampled alive | Cap utilization | Observed types in sampled snapshots |
|---|---:|---:|---:|
| Historical Native | 264 | 26.4% | 5/6; Orc not observed |
| Historical GDScript | 259 | 25.9% | 6/6 |
| Current Native | 257 | 25.7% | 1/1 Goblin |
| Current GDScript | 256 | 25.6% | 1/1 Goblin |

- The configured cap 1000 is explicitly an upper bound, not a population target. No minimum alive target is configured. The run therefore validates five-minute endurance at the observed population range (50–264 sampled alive), **not** a sustained 1000-enemy load.
- Historical Native sampled `alive_by_type_json` union contains five configured types; Historical GDScript contains all six. The report's `coverage_basis` is end-of-window snapshots plus direct stress spawns, not full ordinary-spawner history. Therefore Orc absence in Native snapshots is a coverage gap, not proof it never spawned. Full deterministic pool-type coverage remains NOT PROVEN.
- Current pool contains only Goblin by design. This Endurance suite does not include Custom weighted; Custom is covered in other functional smoke scenarios, not in this four-profile endurance contract.
- No arbitrary minimum population or type-count threshold was retroactively introduced. If the owner requires a 1000-alive stress target or deterministic all-type coverage, define a separate approved harness fixture/contract before implementation; do not alter production gameplay to force it.

### 22.4. Runtime stability and descriptive metrics

Exact global statistics from raw physics tick-frame sidecars; milliseconds:

| Profile | Tick mean | P99 | Max | Tick samples >16.67 ms |
|---|---:|---:|---:|---:|
| Historical Native | 1.860 | 4.007 | 32.303 | 1.111% |
| Historical GDScript | 6.921 | 10.479 | 32.516 | 1.111% |
| Current Native | 1.676 | 2.495 | 16.948 | 0.006% |
| Current GDScript | 2.744 | 3.858 | 32.175 | 0.017% |

- No tick samples exceeded 33.33 ms. These are descriptive Debug/editor measurements, not a performance acceptance verdict or Release guarantee.
- CSV `orphans` remained 0 in all 120 windows. Resource count remained constant per pool: Historical 134, Current 107. Static memory range: Historical 48.203–53.385 MB (Native) / 48.203–53.079 MB (GDScript); Current 48.069–48.361 MB (Native) / 48.051–48.361 MB (GDScript). These counters show no orphan/resource-count accumulation in this run, but do not constitute a dedicated memory-leak proof.
- Game speed remained approximately 1.0005×; exact per-profile values are in report/analysis JSON. No runtime warnings/errors were found.
- Endurance report status is smoke-only. `same_backend`, `strict_cross_backend`, and `known_baseline_exact` are NOT_RUN in this suite; no parity conclusion is drawn from Endurance.

### 22.5. Gate status and next action

| Gate | Draft-02.4d result |
|---|---|
| Offline | 51/51 PASS |
| Full contract runtime | PASS — 30 sec / 3×10 sec / cap24; Full overall remains FAIL_STRICT |
| Endurance contract runtime | PASS — 300 sec / 30×10 sec × 4 profiles |
| Endurance density 1000 alive | NOT PROVEN; cap is upper bound, observed peak 256–264 |
| Deterministic all-Historical-type coverage | NOT PROVEN; Native sampled snapshots 5/6 |
| Performance runtime on 2.4d | NOT RUN |
| Release runtime | NOT RUN |
| Independent QA | NOT RUN |
| Integration / manager acceptance | NOT DONE |

- New Endurance evidence is a received chat attachment, locally verified as above. Google Drive upload/readback and RESOURCE_INDEX registration are NOT RUN / NOT ARCHIVED; no Drive ID is claimed.
- Current main HEAD before this STATE update: `6a3379d288f5b2ab9985bfcaa8050cddc6df0542`; Game base `bbe494e7ba127b560aba87d233551e53f1ab78de`; compare 143 ahead / 0 behind. Changes since game base are administrative only; no game source paths.
- Current TASKS v3.3 / DEV_LOG / RESOURCE_INDEX still describe the earlier Draft-02.4c Endurance and Draft-02.4d Full evidence; coordinator must reconcile the new Draft-02.4d Endurance run in coordination scope. Developer does not edit `coordination/`.
- **Next decision:** owner to decide whether C8.1b requires (a) a minimum live-population target and (b) deterministic Historical/Custom pool-type coverage. The present contract does not include either. Do not silently add thresholds. Performance runtime on 2.4d, if required for Runner-mode verification, is separate from the valid 2.4c measurements of the same unchanged game source.
- Full remains `FAIL_STRICT` due to known `DEBT-QA-003`; do not weaken strict assertions. Performance remains `MEASURED_NOT_A_PERFORMANCE_VERDICT`. Release runtime and independent QA remain NOT RUN. No candidate integration.
- Open debts remain open: DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a. `PERF-PRE-GAMEPLAY-001` remains mandatory; C8.2 remains deferred.

### 22.6. Bootstrap for the next Developer chat

> Продолжай DEV-C8.1b / P1. Сначала прочитай актуальные PROJECT_ENTRYPOINT, PROJECT_RULES, ROLES, CONTINUITY_PROTOCOL, TASKS, DEV_LOG и DEVELOPER_STATE; проверь свежий main HEAD и game base. Игровой кандидат остаётся Draft-02.4c на base `bbe494e7ba127b560aba87d233551e53f1ab78de`; Runner kit — Draft-02.4d (`DRAFT-02.4d-RUNNER-CONTRACT-FIX`), Drive ID `1tfSi0YxKG6ydAbBYGo0m1MmArjC3ylOI`, SHA-256 `ebd40a251384afd0e80d950c17a7643593f1b0ceec72594b5f49ad0d99170b2a`. Draft-02.4d Full runtime contract PASS but overall `FAIL_STRICT` by DEBT-QA-003; Full evidence Run ID `20261204-194837-110`, SHA-256 `b6c05798f1e410e0f837c89b3863d38f93fc81e571defa3af0f541739946feca`. Draft-02.4d Endurance runtime `PASS_ENDURANCE_SMOKE_ONLY`: Run ID `20261204-200714-787`, SHA-256 `3496761dd0b0786e27de9cab4750dd3fe7d93805f45d7b8a8a41f0aac35a50a7`; four profiles 300 sec / 30 rows each, actual peaks 256–264 only (cap 1000 is upper bound; no minimum target); Historical Native sampled 5/6 types, GDScript 6/6. Do not call this 1000-alive endurance or full deterministic type coverage. Offline 51/51 PASS. Performance on 2.4d, Release, independent QA and integration NOT RUN. Full remains `FAIL_STRICT`; do not weaken DEBT-QA-003. Only write path `plans/DEVELOPER_STATE.md`; do not edit coordination/ or qa/ and do not integrate the patch.



## 23. Draft-02.4e — mandatory High-Density Endurance-1000 candidate (04.12.2026)

### 23.1. Identity / provenance

- **Runner revision:** `DRAFT-02.4e-HIGH-DENSITY-ENDURANCE`.
- **Archive:** `C8.1b-Developer-Draft-02-4e-HIGH-DENSITY-ENDURANCE.zip`, 4,709,978 bytes; SHA-256 `8d23829bebfa1b540e965ac08394ea69f1d4daedea21ce5afb07308bd0768f3d`.
- **Google Drive:** ID `1cXaNY4bpFriA3BYrvoe8xQugsK8704eo`; [Drive archive](https://drive.google.com/file/d/1cXaNY4bpFriA3BYrvoe8xQugsK8704eo/view). Drive metadata confirms `application/zip`, exact size 4,709,978 bytes, exact SHA-256 and parent `03_DEVELOPMENT/Handoffs` ID `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d`. Raw byte download/readback was not performed in this turn; ZIP CRC and internal checksums were verified locally before upload.
- ZIP: 46 entries; CRC PASS; `manifest.json` lists 44 payload files; `SHA256SUMS.txt` contains 45 entries including manifest — all PASS.
- **Game base:** `bbe494e7ba127b560aba87d233551e53f1ab78de`; base blob `scripts/debug/stress_test.gd` `bb498b066460372f720a61d1509d71d62459d6b9`.
- **Candidate blob:** `ad5e90f99f0b12c32ca0416bacce043ce51e05c1`; source SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`.
- **Patch SHA-256:** `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`; 51,681 bytes; only target `scripts/debug/stress_test.gd`.
- Patch apply, reverse apply and byte-exact reconstruction: PASS. No game repository or Windows working copy was modified.
- Current administrative main HEAD before this STATE update: `5d9742ddbb524b4c9684669dd0442392023e6d71`; compare with game base: 160 ahead / 0 behind. Changed paths since game base are coordination/, plans/ and qa/ only; no game source paths.

### 23.2. Approved requirement and implementation

- User explicitly confirmed a separate mandatory endurance test that must actually hold 1000 live enemies, not merely configure cap 1000.
- New exported/CLI setting: `long_fight_target_alive` / `target_alive`; bounded by existing debug fixture safety maximum 5000; nonzero target is valid only for Long Fight benchmark and must equal `long_fight_cap`.
- High-Density fixture requires empty initial Horde, directly creates exactly 1000 immortal test enemies using existing debug `_set_crowd` round-robin pool path, and confirms prefill count.
- **Spawner timer stays stopped** for the high-density warmup and measurement. This prevents a natural spawn from replacing a lost direct-spawned enemy and hiding the loss.
- 10 game seconds stabilization; then 5 measured game minutes/profile, 30 rows × 10 game seconds.
- Samples `Horde.alive_count()` after every physics tick inside each measured window. Any value other than exactly 1000 sets abort and emits `C8.1b HIGH_DENSITY_TARGET_FAIL`; the fixture does not replenish.
- CSV adds `alive_target`, `alive_min`, `alive_max`, `alive_avg`, `alive_samples`, `alive_target_violations`, `alive_target_hold_pct`.
- Runner validates 60 TPS, 600 samples/row, 18,000 samples/profile, exact min/max/average 1000, zero violations, 100% hold, 30 complete rows and exact round-robin `direct_spawned_by_type_json` / `alive_by_type_json`.
- Profiles: Historical Native, Historical GDScript, Current Native, Current GDScript. Historical round-robin spans all six configured types; Current pool contains Goblin. Custom weighted remains covered by existing functional/Full scenarios; it is not included in this four-profile high-density Endurance gate.
- Mode `endurance` now executes natural Endurance plus separate `high_density_endurance`; `endurance-density` runs only the new gate; `all` includes both.

### 23.3. Offline verification

- selftest: 12/12 PASS.
- extended validator tests: 8/8 PASS.
- analysis tests: 6/6 PASS.
- interactive source tests: 16/16 PASS.
- Runner contract tests: 16/16 PASS.
- **Total: 58/58 PASS.**
- Python compile: PASS; Runner `--help`: PASS; `verify_kit`: 45/45 checks PASS; patch apply/reverse: PASS.
- GDScript parser, Windows PowerShell, Godot 4.6.3 runtime: **NOT RUN** (no Godot runtime in preparation environment).
- Draft-02.4e Extended, Full, Endurance, Endurance-Density, Performance, Release, independent QA: **NOT RUN**.

### 23.4. Acceptance limits / open issues

- This fixture proves sustained active-entity processing at 1000 if Windows/Godot runtime later confirms it. It is not a natural-spawner test, not a performance verdict, not Release proof and not a 60-FPS guarantee.
- Per-tick sampling adds diagnostic instrumentation; use this gate for population/stability proof, not as the authoritative performance benchmark.
- Natural Endurance remains separate; its 1000 cap is still only an upper bound.
- Full Draft-02.4d remains `FAIL_STRICT` due to known `DEBT-QA-003`; strict assertions remain enabled. Do not normalize trace differences or reorder production events.
- Existing debts remain open: DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a. `PERF-PRE-GAMEPLAY-001` remains mandatory; C8.2 remains deferred.
- Candidate is not QA READY, not integrated and not accepted. Integration is owner-only.

### 23.5. Coordination / archive synchronization

- Current coordination TASKS v3.5 still describes the earlier Draft-02.4c/2.4d status; current RESOURCE_INDEX RES-009 still lists the earlier 2.4c artifacts; DEV_LOG records the ADM-013 closeout. These files were read but not modified.
- Coordinator must register Draft-02.4e archive in RES-009 and reconcile DEV-C8.1b status after reviewing this STATE-only commit. Developer does not edit `coordination/` or `qa/`.
- **Next executor:** project owner runs Extended → Full → Endurance on Draft-02.4e, sends evidence ZIPs and SHA-256 for analysis. Independent QA follows only after exact candidate and evidence are available.



## 24. Draft-02.4e — Windows Endurance bundle runtime evidence (04.12.2026)

### 24.1. Evidence identity and integrity

- **Run ID / WorkRoot:** `20261204-221530-593` (recovered from CSV/sidecar paths).
- **Metadata timestamp:** `2026-12-04T19:15:32.391207Z` (22:15:32 +03).
- **Archive:** `C8.1b-draft02-evidence(20261204-200246).zip`, 822,617 bytes; SHA-256 `63b24580359c6d48e4b314f03833fcd46e036324190a6f634d60a675112490a2`.
- ZIP: 96 entries; CRC PASS; `SHA256SUMS.txt`: 95/95 files PASS; no unlisted payload entries.
- Runner revision: `DRAFT-02.4e-HIGH-DENSITY-ENDURANCE`; suite `endurance`; overall report status `PASS_ENDURANCE_BUNDLE_ONLY`.
- Game base: `bbe494e7ba127b560aba87d233551e53f1ab78de`. Candidate `scripts/debug/stress_test.gd` source SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`; reference check `PASS_BYTE_EXACT`.
- Environment: Windows 11 build 22631; Godot `4.6.3.stable.steam.7d41c59c4`; DEBUG editor executable. No Release proof.
- 12 Godot process records: all exit code 0; no timeouts. 12 Godot logs scanned; no `ERROR`, `SCRIPT ERROR`, parse error or warning.
- Offline tests from evidence logs: selftest 12/12; extended 8/8; analysis 6/6; interactive 16/16; Runner contract 16/16 — **58/58 PASS**.
- Source inventory: 255 Base and 255 Candidate paths; exactly one changed path, `scripts/debug/stress_test.gd`. Working-copy dirty state was preserved: `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, `?? C8.1-profiling.patch`.

### 24.2. Natural Endurance

- Contract: 4 profiles × 300 game seconds × 30 rows of 10 seconds; `max_alive_cap=1000` is upper bound only, not a population target.
- All four profiles: 30/30 complete rows, 300.0 game seconds, `config_changed=0`, `orphans=0`; resource counts stable (Historical 134, Current 107).
- Peaks: Historical Native 255; Historical GDScript 261; Current Native 253; Current GDScript 255.
- Sampled types: Historical Native 6/6; Historical GDScript 5/6 (Orc not observed in sampled snapshots); Current profiles 1/1 Goblin. This natural-spawner workload does not establish deterministic coverage of every type; the separate High-Density round-robin fixture does.
- Natural Endurance report: `PASS_ENDURANCE_SMOKE_ONLY`.

### 24.3. High-Density Endurance-1000

- Contract in metadata and `report.suite_contract`: target/minimum/cap 1000; exact target every physics tick; 10-second stabilization; 300-second measured duration; 30 rows/profile; 600 expected physics-tick samples/row; 18,000 expected samples/profile; Spawner timer stopped, no replacement.
- All four profiles: 30/30 complete rows; `alive_min=alive_max=alive_avg=1000`; `alive_target_violations=0`; `alive_target_hold_pct=100`; no config changes; exact six-type Historical round-robin distribution in both Historical profiles, Current pool is Goblin.
- Per-profile sample counts: Historical Native 18,000; Historical GDScript 18,000; Current Native 18,000; Current GDScript 18,002 (two rows recorded 601 ticks due 300.034 seconds total game time). All row `window_ticks` and `alive_samples` agree. GDScript has fewer render/tick-frame sidecar rows because `Engine.max_physics_steps_per_frame=2`; one rendered frame may contain two physics ticks. This is distinct from the per-physics-tick alive counter, which records 600/601 samples and matches `window_ticks`.
- Profile statuses: all four `PASS_HIGH_DENSITY_PROFILE`; suite status `PASS_HIGH_DENSITY_ENDURANCE`. The test establishes exact population hold for this DEBUG workload, not Release performance or a 60-FPS guarantee.

### 24.4. Runner report-summary defect

- `metadata.suite_contract.high_density_endurance.expected_samples_per_profile=18000`.
- `report.suite_contract.high_density_endurance.expected_samples_per_profile=18000`.
- But `report.high_density_endurance.expected_samples_per_profile=1800` (report summary builder calculation omits the 10-second window multiplier).
- Raw CSV rows and per-profile reports show 18,000 samples (18,002 Current GDScript). The test data itself supports the exact-population result, but the report is internally inconsistent. Treat as a Runner reporting defect to fix with an offline regression; do not edit the received archive or retroactively rewrite it.

### 24.5. Descriptive 1000-alive frame performance (DEBUG editor)

Recomputed from raw tick-frame sidecars; milliseconds:

| Profile | Samples | Mean | P99 | Max | >16.67 ms | >33.33 ms |
|---|---:|---:|---:|---:|---:|---:|
| Historical Native | 18,000 | 5.303 | 10.872 | 15.901 | 0.00% | 0.00% |
| Historical GDScript | 9,000 | 48.338 | 54.691 | 59.492 | 100.00% | 100.00% |
| Current Native | 18,000 | 4.947 | 5.755 | 6.686 | 0.00% | 0.00% |
| Current GDScript | 9,535 | 31.549 | 34.658 | 37.596 | 92.25% | 51.41% |

- Historical GDScript game speed: 0.6896× (435.039 wall seconds for 300 game seconds). Current GDScript: 0.9964× (301.115 wall seconds for 300.034 game seconds).
- These are DEBUG/editor frame-sidecar observations; the >16.67ms ratios show substantial frame-budget overruns in GDScript at 1000 entities. This is descriptive high-density evidence, not an automated performance verdict. Do not extrapolate to Release without a Release run.
- Native profiles held 1000 with all sidecar samples below 16.67ms in this environment.

### 24.6. Gate status and next action

| Gate | Draft-02.4e status |
|---|---|
| Offline | 58/58 PASS |
| Natural Endurance | PASS_ENDURANCE_SMOKE_ONLY |
| High-Density population hold | PASS — 1000 every recorded physics tick sample |
| Runner report summary consistency | FAIL — 1800 vs 18000 field mismatch |
| Extended | NOT RUN in evidence received |
| Full | NOT RUN in evidence received |
| Performance mode | NOT RUN |
| Release runtime | NOT RUN |
| Independent QA | NOT RUN |
| Integration | NOT DONE |

- The received archive is Endurance bundle evidence only. No Extended or Full archive is included in this upload.
- Next developer action: correct the report-summary expected sample calculation and add a contract test that compares report summary against suite contract (30 × 600 = 18,000 for 5 minutes); preserve the original archive. Then inspect separate Extended and Full evidence when supplied.
- Current administrative main HEAD before this STATE update: `b38f3085899196a71fc2d94007adc55061698d7f`; Game base: `bbe494e7ba127b560aba87d233551e53f1ab78de`; compare 163 ahead / 0 behind. Changes since game base are coordination/, plans/ and qa/ only; no game source path.
- Current TASKS v3.5 / DEV_LOG / RESOURCE_INDEX predate this Draft-02.4e Endurance runtime; coordinator must reconcile coordination artifacts. Developer does not edit `coordination/` or `qa/`.
- Open debts remain open: DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a. `PERF-PRE-GAMEPLAY-001` remains mandatory; C8.2 remains deferred. No candidate integration or acceptance.



## 25. Draft-02.4e Windows Extended/Full/Endurance evidence + Draft-02.4f Runner fix (04.12.2026)

### 25.1. Shared candidate identity

- All three received runtime archives identify Runner DRAFT-02.4e-HIGH-DENSITY-ENDURANCE, game base bbe494e7ba127b560aba87d233551e53f1ab78de, Godot 4.6.3.stable.steam.7d41c59c4, Windows 11 build 22631, DEBUG editor executable (no Release proof).
- Candidate source SHA-256 1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72; reference check PASS_BYTE_EXACT.
- Each source inventory: 255 Base / 255 Candidate paths; exactly one changed tracked path, scripts/debug/stress_test.gd.
- All evidence ZIPs passed CRC and internal SHA256SUMS with no missing or mismatched entries. No process timed out.

### 25.2. Extended evidence

- Run ID 20261204-211448-237; metadata timestamp 2026-12-04T18:14:49.721611Z.
- Archive C8.1b-draft02-evidence(20261204-201309-1).zip; 203,892 bytes; SHA-256 64f331847d16948ff9c6e073a7027bdef5cb2f4ad5bbb4098228a3909ff80199.
- ZIP: 169 entries; CRC PASS; SHA256SUMS 168/168 PASS.
- Status: PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY.
- 31 process records: 27 exit 0; 4 expected negative-test exit 2; 0 timeouts. Report: 27 functional checks PASS, 4 negative checks EXPECTED_FAIL_CLEAN, reference PASS_BYTE_EXACT.
- Interactive Native and GDScript both PASS. No SCRIPT ERROR or Parse Error. Four ERROR log entries correspond to expected invalid-input tests; two WARNING entries are expected live-edit rejections when scenario/backend/seed changes were attempted during Interactive.

### 25.3. Full evidence

- Run ID 20261204-212142-064; metadata timestamp 2026-12-04T18:21:42.902743Z.
- Archive C8.1b-draft02-evidence(20261204-201309).zip; 9,531,186 bytes; SHA-256 9c16d7d407b75001eb94a2ab2e946fcbf2e9a03defd0f47ff3d54496004b9435.
- ZIP: 253 entries; CRC PASS; SHA256SUMS 252/252 PASS.
- Status: FAIL_STRICT. Same-backend Base/Candidate: PASS. Strict cross-backend Native/GDScript: FAIL in AD and BC for Mixed, Pack and Mortal; AB and DC PASS. Historical baseline exact: true. This is the known DEBT-QA-003; assertions remain enabled and the discrepancy is not suppressed.
- 49 process records: 43 exit 0; 2 expected lifecycle-negative exit 1; 4 expected invalid-input exit 2; 0 timeouts.
- All four Full Long Fight smoke profiles PASS: 30 game seconds, 3×10-second rows, cap 24. Interactive Native and GDScript PASS. No SCRIPT ERROR or Parse Error; logged ERRORs belong to expected negative tests, and two live-edit warnings are expected.

### 25.4. Endurance bundle evidence and Orc sampling interpretation

- Run ID 20261204-221530-593; metadata timestamp 2026-12-04T19:15:32.391207Z.
- Archive C8.1b-draft02-evidence(20261204-201342).zip; 822,617 bytes; SHA-256 63b24580359c6d48e4b314f03833fcd46e036324190a6f634d60a675112490a2.
- ZIP: 96 entries; CRC PASS; SHA256SUMS 95/95 PASS.
- 12 process records: all exit 0; no timeouts; no Godot ERROR/SCRIPT ERROR/Parse Error/WARNING.
- Natural Endurance: 4 profiles × 300 game seconds / 30 rows; peak alive 253–261; orphans=0; config_changed=0; status PASS_ENDURANCE_SMOKE_ONLY.
- Natural Historical GDScript observed 5/6 configured types in sampled window-boundary snapshots. Do not classify Orc as missing from the pool: user clarified Orc spawns outside the configured measurement interval. The report's coverage_basis explicitly describes end-of-window snapshots plus direct stress spawns, not complete ordinary-Spawner history. This observation is a sampling-window limitation, not a confirmed Spawner/pool defect. Historical Native snapshots observed 6/6 in this run.
- High-Density: all four profiles PASS_HIGH_DENSITY_PROFILE; exactly 1000 alive at every recorded physics-tick sample; min=max=avg=1000; 0 violations; 100% hold; 30 complete rows/profile. Samples: Historical Native 18,000; Historical GDScript 18,000; Current Native 18,000; Current GDScript 18,002 (300.034 sec observed). Historical round-robin covers all six configured types; Current pool contains Goblin.
- Raw tick-frame sidecar metrics, DEBUG only:

| Profile | Samples | Mean ms | P99 ms | Max ms | >16.67 ms | >33.33 ms |
|---|---:|---:|---:|---:|---:|---:|
| Historical Native | 18,000 | 5.303 | 10.872 | 15.901 | 0.00% | 0.00% |
| Historical GDScript | 9,000 | 48.338 | 54.691 | 59.492 | 100.00% | 100.00% |
| Current Native | 18,000 | 4.947 | 5.755 | 6.686 | 0.00% | 0.00% |
| Current GDScript | 9,535 | 31.549 | 34.662 | 37.596 | 92.25% | 51.41% |

- GDScript tick-frame sidecars contain fewer render-frame records because a rendered frame may include up to two physics steps. Per-physics-tick alive samples are separately counted and validated against window_ticks.
- These are descriptive Debug/editor measurements, not a performance verdict, not Release proof and not a 60-FPS guarantee.

### 25.5. Draft-02.4e report defect and Draft-02.4f correction

- In 2.4e, metadata.suite_contract.high_density_endurance.expected_samples_per_profile=18000 and report.suite_contract...=18000, but report.high_density_endurance.expected_samples_per_profile=1800. Raw profile data showed 18,000 / 18,002 actual samples.
- Draft-02.4f Runner revision: DRAFT-02.4f-HIGH-DENSITY-REPORT-FIX.
- Fix: report summary now derives expected_samples_per_profile = expected_rows_per_profile × expected_samples_per_row; default 5 minutes = 30 × 600 = 18,000.
- Added regression test matching generated report summary to build_suite_contract() for 5.0, 7.0 and 5.01 minute durations.
- Only external Runner tools/run_ab.py, tools/test_runner_contract.py and package documentation/manifest/checksums changed. Game patch remains byte-identical to 2.4e: source SHA-256 1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72; patch SHA-256 67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0.
- Offline tests: selftest 12/12; extended 8/8; analysis 6/6; interactive 16/16; Runner contract 17/17 — 59/59 PASS. AST/compile, Runner --help, patch reverse/apply and byte-exact reconstruction PASS.
- Package C8.1b-Developer-Draft-02-4f-HIGH-DENSITY-REPORT-FIX.zip, 4,719,583 bytes; SHA-256 bc7235a2425cb41be2974841706732e23bb452ab87442f87586b47a75c307461. ZIP CRC PASS; SHA256SUMS 48/48 PASS; manifest payload inventory 47/47.
- Google Drive ID 1GN75CR3moilcqkSUoSakBMg0U7D9m3Xs; URL https://drive.google.com/file/d/1GN75CR3moilcqkSUoSakBMg0U7D9m3Xs/view?usp=drivesdk. Metadata readback confirmed MIME application/zip, size 4,719,583 and SHA-256 matching local archive; parent 03_DEVELOPMENT/Handoffs.

### 25.6. Gate status and next action

| Gate | Current status |
|---|---|
| Draft-02.4e Extended | PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY |
| Draft-02.4e Full | FAIL_STRICT by DEBT-QA-003; same-backend PASS |
| Draft-02.4e Natural Endurance | PASS_ENDURANCE_SMOKE_ONLY |
| Draft-02.4e High-Density-1000 | PASS exact 1000 per recorded physics-tick sample |
| Draft-02.4e report summary | FAIL 1,800 vs 18,000 |
| Draft-02.4f offline | 59/59 PASS |
| Draft-02.4f Windows/Godot runtime | NOT RUN |
| Release runtime | NOT RUN |
| Dedicated Performance suite | NOT RUN |
| Independent QA | NOT RUN |
| Integration | NOT DONE |

- Next runtime: on a fresh Draft-02.4f extraction, run endurance-density 5 minutes. Confirm metadata contract, report suite contract and top-level high-density report all say 18,000 expected samples/profile; verify 4 CSVs, 30 rows/profile, exact 1000 per physics tick and no unexpected errors.
- Draft-02.4e Extended/Full evidence uses the same unchanged game source but Runner revision 2.4e. If QA requires all evidence to carry one identical Runner revision, rerun Extended and Full on 2.4f after the targeted test.
- Current main HEAD before this STATE update: 09842b4f2ad538574f662ec99eb08ab0283a26dd; Game base bbe494e7ba127b560aba87d233551e53f1ab78de; compare was 164 ahead / 0 behind. Only plans/DEVELOPER_STATE.md is written by Developer; coordination/ and qa/ remain coordinator/QA scope.
- Open debts remain open: DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a. PERF-PRE-GAMEPLAY-001 remains mandatory; C8.2 remains deferred. No candidate integration or acceptance.


## 26. Draft-02.4f Windows Endurance-Density runtime — aggregate tick-duration validation defect (05.12.2026)

### 26.1. Candidate, environment and evidence integrity

- Runner revision: `DRAFT-02.4f-HIGH-DENSITY-REPORT-FIX`; suite `endurance-density`.
- Run ID: `20261204-233110-239`; metadata timestamp `2026-12-04T20:31:12.744553+00:00`.
- Evidence: `C8.1b-draft02-evidence(20261204-205521).zip`, 410,349 bytes; SHA-256 `80c3f3bfcc1db481a782ca9e47828350331718fa56fc5caab853f4bf85cbe99f`.
- ZIP: 62 entries, CRC PASS; `SHA256SUMS.txt`: 61/61 PASS. Canonical Drive object RES-011, ID `1k4OpZX7qVqtGfvJ7r1tMTITn_Jcg50R-`; [Drive evidence](https://drive.google.com/file/d/1k4OpZX7qVqtGfvJ7r1tMTITn_Jcg50R-/view). Coordinator verified Drive metadata: `application/zip`, exact size/SHA-256 and Handoffs parent.
- Game base: `bbe494e7ba127b560aba87d233551e53f1ab78de`. Godot `4.6.3.stable.steam.7d41c59c4`; Windows 11 build 22631; DEBUG editor executable. No Release proof.
- Candidate reference `scripts/debug/stress_test.gd` is byte-exact; source SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`; only game-source inventory difference is this one path (255 Base / 255 Candidate). Game patch SHA-256 remains `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`.
- Offline checks: 59/59 PASS (selftest 12, extended 8, analysis 6, interactive 16, Runner contract 17). Eight process records exit 0; no timeouts. Godot logs contain no `ERROR`, `SCRIPT ERROR`, `Parse Error` or `WARNING`.

### 26.2. Runtime outcome — distinguish per-profile game result from suite verdict

- Top-level Runner report: `BLOCKED_OR_FAILED`; error `long-fight total game duration mismatch`.
- All four Godot stress processes independently emitted `C8.1b STRESS_RESULT status=PASS rows=30`. All four CSVs have 30/30 `window_complete=1`, `config_changed=0`, exact `alive_min=alive_max=alive_avg=1000`, zero `alive_target_violations`, and `alive_target_hold_pct=100`.
- Historical Native: 18,000 alive samples / 300.000 game seconds. Historical GDScript: 18,000 / 300.000. Current Native: 18,000 / 300.000. Current GDScript: 18,005 / 300.085.
- Current GDScript window distribution: 25 windows × 600 ticks and 5 windows × 601 ticks. Every captured alive sample is 1000. The other three profiles have 30 windows × 600 ticks.
- Thus the raw population evidence is PASS for all four profiles, but the complete Runner suite is **not PASS**: the aggregate validator blocks Current GDScript after its process/CSV has completed.

### 26.3. Report-summary fix not yet runtime-confirmed

- `metadata.suite_contract.high_density_endurance.expected_samples_per_profile=18000`.
- `report.suite_contract.high_density_endurance.expected_samples_per_profile=18000`.
- Top-level `report.high_density_endurance` is absent because validation aborts before the report-summary builder. Therefore Draft-02.4f runtime has **not** yet confirmed that the 2.4e `1800` → 2.4f `18000` summary fix is present in a completed report.
- Keep nominal expected samples/profile = 18,000. Record actual observed samples separately (18,005 for Current GDScript); do not change the contract to expect a larger nominal value just to absorb the overshoot.

### 26.4. Root cause — inconsistent per-window and aggregate bounds

- The per-window validator in `validate_extended.py` accepts 600–601 ticks for a 10-second row when `active_max_steps=2`; its upper bound is `expected_ticks + max_steps - 1`.
- The aggregate duration check allows only `0.002 × 30 = 0.06` seconds of drift.
- Five additional physics ticks equal `5/60 = 0.08333` seconds. Consequently, five individually permitted 601-tick windows pass their local checks but fail the stricter aggregate duration guard.
- `summarize_long_fight()` in `run_ab.py` repeats the same aggregate-duration check. Both checks must be reviewed and corrected consistently.
- Classification: Runner validation inconsistency, not evidence of population loss or a production gameplay defect. Do not edit the received evidence or game patch.

### 26.5. Required Runner correction and regression matrix

- Inspect and correct both aggregate guards in `tools/validate_extended.py` and `tools/run_ab.py` (`summarize_long_fight`). Derive the aggregate allowance from the same declared per-window tick bound (e.g. sum of per-window tick limits or `rows × (max_steps - 1) / physics_tps` plus a small floating-point tolerance). Avoid an arbitrary broad tolerance.
- Keep strict rejection for missing samples, missing/short rows, incomplete windows, CSV/report disagreement and population violations.
- Add offline regression coverage:

| Scenario | Expected result |
|---|---|
| Every 10-second window has 600 ticks | PASS |
| A window has 601 ticks with `active_max_steps=2` | PASS |
| A window has 602 ticks | FAIL |
| Missing alive samples / missing ticks | FAIL |
| Incomplete or missing window | FAIL |
| CSV and report disagree | FAIL |

- Also verify that any other aggregate-duration validator uses the same contract; do not fix only the first surfaced call site.
- Prepare a new immutable Runner kit revision; keep `scripts/debug/stress_test.gd`, candidate source SHA and game patch byte-identical unless the owner explicitly approves a separate game-source change.
- Re-run full offline regression, package manifest/checksums, `--help`, compile and patch apply/reverse. Then owner reruns 5-minute Windows/Godot `endurance-density`.
- Runtime acceptance after correction requires: all four profiles complete 30 rows; exact 1000 alive on every captured physics tick; zero violations; metadata contract, report suite contract and top-level high-density summary all show nominal `expected_samples_per_profile=18000`; actual samples and observed duration are separately reported; no unexpected runtime errors.

### 26.6. Descriptive DEBUG frame measurements (not a verdict)

| Profile | Mean ms | P99 ms | Max ms | Tick samples >16.67 ms | Tick samples >33.33 ms |
|---|---:|---:|---:|---:|---:|
| Historical Native | 5.104 | 10.771 | 16.384 | 0.00% | 0.00% |
| Historical GDScript | 47.733 | 54.124 | 61.102 | 100.00% | 100.00% |
| Current Native | 4.825 | 5.802 | 7.858 | 0.00% | 0.00% |
| Current GDScript | 23.162 | 34.110 | 37.514 | 82.30% | 7.56% |

- These are DEBUG/editor tick-frame sidecar observations for this 1000-alive workload. They are descriptive measurements only, not a performance verdict, not Release evidence and not a 60-FPS guarantee.

### 26.7. Current gate status and boundaries

| Gate | Status |
|---|---|
| Draft-02.4e Extended | `PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY` |
| Draft-02.4e Full | `FAIL_STRICT` by `DEBT-QA-003`; same-backend PASS |
| Draft-02.4e Natural Endurance | `PASS_ENDURANCE_SMOKE_ONLY` |
| Draft-02.4e High-Density population | Raw evidence PASS: exact 1000 in all four profiles |
| Draft-02.4f offline | 59/59 PASS |
| Draft-02.4f Windows Endurance-Density | `BLOCKED_OR_FAILED` — aggregate duration guard |
| Draft-02.4f top-level report-summary runtime confirmation | NOT CONFIRMED (summary absent) |
| Release runtime | NOT RUN |
| Dedicated Performance suite | NOT RUN |
| Independent QA | NOT RUN |
| Integration / owner acceptance | NOT DONE |

- Open debts remain open: `DEBT-QA-003`, `QA-NATIVE-001`, `QA-LIFECYCLE-001`, `PERF-C8.1a`. `PERF-PRE-GAMEPLAY-001` remains mandatory; C8.2 remains deferred. No assertions are suppressed, no production gameplay mechanics are changed, no candidate integration is authorized.
- Runner preflight recorded last-known Windows checkout dirty paths: `M scenes/Main.tscn`, `M scenes/debug/stress_test.tscn`, `?? C8.1-profiling.patch`. These are last-known, not a fresh current `git status`; do not reset, clean or revert them.
- Since prior Developer checkpoint commit `ad827e1a816f6e212fa9a3f66c772197b00bc73f`, main advanced by six coordinator commits, all limited to `coordination/` paths. Developer read those coordination records but did not modify them. Developer write scope remains only `plans/DEVELOPER_STATE.md`.
- Administrative HEAD before this STATE update: `a06a05d16c13948ebb6f622e325cb9ca1f26259e`. Compare from game base `bbe494e7ba127b560aba87d233551e53f1ab78de`: 171 ahead / 0 behind; changed paths are coordination/, plans/ and qa/ only, with no game source changes. Compare from previous Developer commit: 6 ahead / 0 behind, all five changed paths are coordination/.
- Candidate remains not QA READY, not integrated and not accepted. Integration is owner-only.

## 26. Draft-02.4g — Long Fight physics-tick accounting (05.12.2026)

### 26.1. Identity and archive

- Runner revision: `DRAFT-02.4g-LONG-FIGHT-TICK-ACCOUNTING`.
- Main HEAD at preparation: `a06a05d16c13948ebb6f622e325cb9ca1f26259e`.
- Game base remains `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- Game candidate source SHA-256 remains `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`.
- Game patch SHA-256 remains `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`; production patch was not modified.
- Package: `C8.1b-Developer-Draft-02-4g-LONG-FIGHT-TICK-ACCOUNTING.zip`; 4,727,952 bytes; SHA-256 `694870bff184d02d1731e722cdd1a6227f0f3156944f7ec0df3cd2477cba56bd`.
- Drive: [Draft-02.4g package](https://drive.google.com/file/d/1WiFUz6ykJiFdS_d4mh8tRW3c1MZWmcQG/view); metadata readback confirms MIME application/zip, size and SHA-256 match. ZIP CRC PASS; manifest inventory 50/50; SHA256SUMS 51/51.

### 26.2. Root cause and correction

- Draft-02.4f per-window validation allowed 600–601 physics ticks for a 10-second row at 60 TPS / two physics steps per frame, but aggregate duration allowed only 0.06 seconds for 30 rows. Five permitted extra ticks equal 0.083333 seconds and triggered a false aggregate failure.
- Aggregate duration now uses summed `window_ticks` and the sum of each window's explicit minimum/maximum tick allowance.
- Every row retains strict tick bounds; 602 ticks in one 10-second row fails.
- High-Density `alive_samples` must equal `window_ticks` per row and across the profile. Summary/report layers validate complete windows and CSV-derived sample/tick consistency.
- Exact requested duration × TPS determines nominal expected sample count; 5.01 minutes correctly expects 18,036 samples across 31 windows.

### 26.3. Offline verification

- selftest: 12/12 PASS.
- extended: 9/9 PASS.
- analysis: 6/6 PASS.
- interactive: 16/16 PASS.
- Runner contract: 19/19 PASS.
- Total: 62/62 PASS.
- Python AST parse and Runner `--help`: PASS.
- Patch reverse/apply/reverse reconstruction: PASS; reconstructed base Git blob matches `bb498b066460372f720a61d1509d71d62459d6b9`, forward patch reconstructs the candidate reference byte-exactly.
- Regression matrix: 600/window PASS; one allowed 601 PASS; 602/window FAIL; missing samples FAIL; incomplete windows FAIL; CSV/report sample mismatch FAIL.

### 26.4. Gates

| Gate | Draft-02.4g status |
|---|---|
| Offline regression | 62/62 PASS |
| Windows PowerShell runtime | NOT RUN |
| Godot 4.6.3 endurance-density runtime | NOT RUN |
| Release runtime | NOT RUN |
| Independent QA | NOT RUN |
| Integration / acceptance | NOT DONE |

- Draft-02.4e Full remains FAIL_STRICT by DEBT-QA-003; assertions remain enabled.
- Open debts remain: DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a.
- Next action: owner runs fresh Draft-02.4g `endurance-density` on Windows/Godot, verifies all four profiles, complete windows, per-row tick/sample equality, and report/CSV reconciliation; send new evidence ZIP + SHA-256 for review.
- Draft-02.4g is a Runner-only correction, not a runtime verdict, not QA READY, not integrated and not accepted. Developer does not edit coordination/ or qa/.

## 27. Draft-02.4g Windows Endurance-Density runtime evidence (05.12.2026)

### 27.1. Evidence identity and integrity

- Run ID: 20261205-093216-913; metadata timestamp 2026-12-05T06:32:19.419881+00:00.
- Archive: C8.1b-draft02-evidence(20261205-065926).zip; 406,065 bytes; SHA-256 6be63ef17a53eda4d1ee36bb3f1776454f03f0cda0512d5f90ed2f9b968063d8.
- ZIP CRC PASS; 64 entries. SHA256SUMS 63/63 matched; the only non-listed entry is SHA256SUMS.txt itself.
- Reference check PASS_BYTE_EXACT. Candidate scripts/debug/stress_test.gd SHA-256 1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72, byte-identical to expected reference.
- Base bbe494e7ba127b560aba87d233551e53f1ab78de; Godot 4.6.3.stable.steam.7d41c59c4; Windows 11 build 22631; DEBUG editor executable (no Release proof). CPU Intel i5-9400F; GPU NVIDIA GeForce RTX 4060.
- Base/candidate import and parse process records all exit 0 without timeout. All four endurance-density process records exit 0 without timeout. Godot logs contain no ERROR, SCRIPT ERROR, Parse Error or WARNING.
- Offline logs: selftest 12/12, extended 9/9, analysis 6/6, interactive 16/16, Runner contract 19/19; total 62/62 PASS.

### 27.2. High-density per-profile evidence

All four CSVs have 30 complete rows. Every row has window_complete=1, config_changed=0, alive_min=alive_max=1000, zero target violations, and alive_samples=window_ticks.

| Profile | Per-row physics ticks | Total ticks / alive samples | Population violations |
|---|---|---:|---:|
| Historical Native | 600 × 30 | 18,000 | 0 |
| Historical GDScript | 600 × 30 | 18,000 | 0 |
| Current Native | 600 × 30 | 18,000 | 0 |
| Current GDScript | 600 × 19; 601 × 11 | 18,011 | 0 |

- The 11 additional Current GDScript ticks are within the explicitly permitted 600–601 per 10-second window. They are counted in both window_ticks and alive_samples; the 601-tick allowance is therefore confirmed on actual Windows runtime data.
- Every profile validation JSON reports status=PASS, rows=30, target_violations=0, target_hold_pct=100.0, and min/max/average alive population exactly 1000.
- This is profile-level runtime evidence only. The complete Runner report did not pass; see 27.3.

### 27.3. Runner integration defect — report blocked after all profiles completed

- Top-level report.json: status=BLOCKED_OR_FAILED; error high-density report profile set mismatch.
- All four Godot profile processes and per-profile validation completed successfully before report assembly failed.
- Confirmed code-level cause in Draft-02.4g tools/run_ab.py: run_high_density_endurance_suite() constructs artifact name endurance-density-{label} and stores checks[name]; build_high_density_report() requires canonical keys historical-native, historical-gdscript, current-native, current-gdscript. The caller supplies prefixed keys, so strict set equality fails deterministically.
- Existing offline tests exercise build_high_density_report() using canonical keys directly and do not exercise the orchestration caller's prefixed-key mapping. This is a missing integration regression test.
- This is a Runner report-assembly defect, not a population/tick-accounting failure and not a production gameplay defect. No assertions should be weakened or suppressed.
- Next developer action, after owner approval: prepare Runner-only Draft-02.4h; pass canonical profile labels to report assembly (or normalize them strictly), add a regression test covering the actual orchestration key mapping, rerun full offline regression, verify archive manifest/SHA256SUMS/patch apply-reverse, and request a fresh Windows endurance-density runtime run. Keep game patch and candidate source byte-identical.

### 27.4. Descriptive DEBUG frame-sidecar observations (not a verdict)

| Profile | Tick-frame weighted mean ms | Max-window P99 ms | Max frame ms | Tick-frame samples >16.67 ms | >33.33 ms |
|---|---:|---:|---:|---:|---:|
| Historical Native | 5.209 | 11.431 | 15.866 | 0.00% | 0.00% |
| Historical GDScript | 48.093 | 58.676 | 64.579 | 100.00% | 100.00% |
| Current Native | 4.841 | 6.116 | 7.647 | 0.00% | 0.00% |
| Current GDScript | 26.932 | 35.989 | 36.998 | 89.48% | 18.62% |

- Current GDScript frame sidecar has 11,131 tick-frames while physics-tick population samples are 18,011; Historical GDScript has 9,000 tick-frames and 18,000 physics-tick population samples. A tick-frame is a rendered frame containing physics work, not one physics tick; do not compare these counts as if they were the same sampling unit.
- Measurements are one DEBUG/editor Endurance-Density run on the supplied Windows machine. They are descriptive, not a dedicated performance-suite verdict, not Release evidence and not a 60-FPS guarantee.

### 27.5. Gate status and boundaries

| Gate | Draft-02.4g status |
|---|---|
| ZIP integrity / reference check | PASS |
| Base/candidate import and parse | PASS |
| Four profile process exits | PASS |
| Four per-profile 1000-population validations | PASS |
| Per-window 600–601 tick accounting | PASS |
| Top-level high-density report assembly | FAIL — profile key mismatch |
| Overall Endurance-Density Runner status | BLOCKED_OR_FAILED |
| Release runtime | NOT RUN |
| Dedicated Performance suite | NOT RUN |
| Independent QA | NOT RUN |
| Integration / owner acceptance | NOT DONE |

- Existing open debts remain open: DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a. PERF-PRE-GAMEPLAY-001 remains mandatory; C8.2 remains deferred. No production code change, integration or acceptance is authorized.
- Developer did not modify the uploaded evidence archive or game source. Next step is Runner-only 2.4h correction after owner approval.

## 28. Draft-02.4h — one-minute High-Density report smoke (05.12.2026)

### 28.1. Identity and immutable game candidate

- Runner revision: `DRAFT-02.4h-ONE-MINUTE-HIGH-DENSITY-SMOKE`.
- Main HEAD at preparation: `f748c8b52ba2f720d50762f930e46ed706901f4a`.
- Game base: `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- Candidate source path: `scripts/debug/stress_test.gd`; SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`.
- Game patch SHA-256: `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`.
- Game source, production gameplay, C++, DLLs, scenes, resources and QA assertions are unchanged from 2.4g.

### 28.2. Code review findings and corrections

- Draft-02.4g Windows evidence: all four profile validators passed at exact 1000 alive, but report assembly failed because caller keys included the `endurance-density-` artifact prefix while the builder required canonical profile IDs.
- The previous main flow had no explicit terminal status for a future smoke-only suite; without a dedicated branch, a successful smoke would fall through into Full parity aggregation and fail due missing scenario matrices.
- `run_high_density_suite()` now stores summaries under canonical profile IDs while keeping descriptive CSV/analysis filenames unchanged.
- New `endurance-density-smoke` suite is fixed at 1 measured minute per profile, 10 seconds stabilization, six 10-second rows, 3,600 nominal samples/profile and four separate processes. It rejects `--long-fight-minutes`.
- Metadata and report mark this suite `SMOKE_ONLY`; nested and top-level status are `PASS_HIGH_DENSITY_SMOKE_ONLY`. It is not an Endurance PASS and does not replace the five-minute gate.
- Terminal status mapping prevents single-suite modes from falling through to Full parity aggregation.
- Report builder now checks exact four-profile set, requested duration, row count, 60 TPS, nominal and maximum aggregate tick bounds derived from active_max_steps, tick/sample equality, observed duration consistency, exact 1000 population, zero violations, 100% hold and target/cap semantics.
- Additional code review found float truncation in `int(extra * tps)` for fractional final windows: 5.01 minutes could truncate a 0.6-second tail to 35 instead of 36 nominal ticks. Validator now rounds to the nearest nominal physics tick; regression tests prove 36 and one allowed extra tick pass, while two extra ticks fail.
- `verify_kit()` now checks that SHA256SUMS covers the complete package, rejects missing/modified/unlisted/symlinked files and ignores generated Python `__pycache__` / `.pyc` files.

### 28.3. Offline verification and package

- selftest: 12/12 PASS.
- extended: 10/10 PASS.
- analysis: 6/6 PASS.
- interactive: 16/16 PASS.
- Runner contract: 26/26 PASS.
- Total: 70/70 PASS.
- Python AST and compile: PASS; Runner `--help` exposes the new smoke mode.
- Freshly extracted archive `verify_kit()`: 54/54 inventory entries PASS.
- Freshly extracted archive: all five offline suites rerun successfully.
- ZIP: 55 entries; 4,740,226 bytes; CRC PASS; SHA256SUMS 54/54; manifest payload inventory 53/53.
- Archive SHA-256: `8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0`.
- Google Drive package: [Draft-02.4h](https://drive.google.com/file/d/1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8/view); metadata readback confirms size and SHA-256 match.
- Local package: `C8.1b-Developer-Draft-02-4h-ONE-MINUTE-HIGH-DENSITY-SMOKE.zip`.

### 28.4. Runtime and next action

| Gate | Draft-02.4h status |
|---|---|
| Offline regression | 70/70 PASS |
| Package integrity / fresh extraction | PASS |
| Windows PowerShell smoke | NOT RUN |
| Godot 4.6.3 one-minute smoke | NOT RUN |
| Five-minute High-Density Endurance | PASS_HIGH_DENSITY_ENDURANCE_ONLY |
| Release runtime | NOT RUN |
| Dedicated Performance suite | NOT RUN |
| Independent QA | NOT RUN |
| Integration / owner acceptance | NOT DONE |

- Owner next runs a fresh extraction using `Run-C8.1b-Draft.ps1 -Mode endurance-density-smoke`; do not pass `-LongFightMinutes`.
- Expected: four profile processes; six complete rows/profile; 3,600 nominal samples/profile; 600–601 ticks/window at active_max_steps=2; exact 1000 alive on every captured tick; zero violations; canonical report keys; top-level `PASS_HIGH_DENSITY_SMOKE_ONLY`.
- A successful one-minute smoke confirms report assembly and short population hold only. Run a separate five-minute `endurance-density` suite afterward for the full High-Density Endurance gate.
- Windows/PowerShell/Godot runtime was not executed by Developer in this environment.
- Existing debts remain open: `DEBT-QA-003`, `QA-NATIVE-001`, `QA-LIFECYCLE-001`, `PERF-C8.1a`. `PERF-PRE-GAMEPLAY-001` remains mandatory; C8.2 remains deferred. No game integration or QA acceptance is authorized.
- Developer changed only `plans/DEVELOPER_STATE.md` on GitHub; no `coordination/` or `qa/` files were edited.

## 29. Draft-02.4h Windows one-minute High-Density smoke evidence (05.12.2026)

### 29.1. Evidence identity and integrity

- Runner revision: `DRAFT-02.4h-ONE-MINUTE-HIGH-DENSITY-SMOKE`.
- Run ID from artifact paths: `20261205-103628-048`; metadata timestamp `2026-12-05T07:36:29.694371+00:00`.
- Received owner evidence attachment: `C8.1b-draft02-evidence(20261205-074220).zip`; 153,611 bytes; SHA-256 `fa5dc27653c60dd4a385331f877e84b89afe560ce0464cc352fda49907d4c196`. Evidence remains CHAT-LOCAL; Developer did not upload or move the owner-supplied archive.
- ZIP CRC PASS; 64 entries. SHA256SUMS covers all 63 payload entries exactly; 63/63 match, with no missing, modified or unlisted payload files.
- Base `bbe494e7ba127b560aba87d233551e53f1ab78de`; candidate source `scripts/debug/stress_test.gd` SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`; game patch SHA-256 `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`.
- Source inventory base/candidate diff contains only `scripts/debug/stress_test.gd`. Reference check is `PASS_BYTE_EXACT`. No production gameplay, C++, DLL, production scene/resource or QA assertion changes.
- Environment: Windows 11 build 22631; Godot `4.6.3.stable.steam.7d41c59c4`; DEBUG editor executable (no Release proof); Intel i5-9400F; NVIDIA GeForce RTX 4060.
- Base/candidate import and parse plus all four Godot profiles: 8/8 process records exit 0, no timeout. Each profile log contains `C8.1b STRESS_RESULT status=PASS rows=6`. No ERROR, WARNING, SCRIPT ERROR, Parse Error, CRITICAL or assertion-failure lines found in logs.

### 29.2. One-minute smoke result

- Metadata and report identify suite `endurance-density-smoke`, classification `SMOKE_ONLY`, `endurance_claim=false`, 1 minute measured per profile, 10 seconds stabilization, six 10-second rows, 60 TPS, 3,600 nominal samples/profile, target/cap exactly 1,000.
- Top-level report: `PASS_HIGH_DENSITY_SMOKE_ONLY`. All four canonical profile keys are present.
- Independent re-run of packaged `validate_extended.py` against all four evidence CSVs: 4/4 PASS. Independent re-run of `summarize_long_fight()` and `build_high_density_report()` from CSV-derived summaries reproduces `PASS_HIGH_DENSITY_SMOKE_ONLY`.
- All 24 rows have `window_complete=1`, `config_changed=0`, `alive_min=alive_max=alive_avg=1000`, zero target violations, 100% hold, and per-row `alive_samples=window_ticks`.

| Profile | Per-row physics ticks | Total ticks / alive samples | Duration game seconds |
|---|---|---:|---:|
| Historical Native | 600 × 6 | 3,600 | 60.000 |
| Historical GDScript | 600 × 6 | 3,600 | 60.000 |
| Current Native | 600 × 6 | 3,600 | 60.000 |
| Current GDScript | 600, 600, 601, 601, 601, 600 | 3,603 | 60.051 |

- Current GDScript's three additional ticks are within the per-window 600–601 allowance. The report's 3,600 expected samples is nominal; 3,603 observed samples are valid under the allowed per-window overshoot.
- Tick-frame sidecar counts match analysis JSON: Historical Native 3,593; Historical GDScript 1,800; Current Native 3,600; Current GDScript 2,534. Tick-frame samples are rendered frames containing physics work, not physics ticks; do not compare those counts as equivalent units.

### 29.3. Independent offline and package verification

- Evidence offline logs: selftest 12/12, extended 10/10, analysis 6/6, interactive 16/16, Runner contract 26/26; total 70/70 PASS.
- Developer independently reran all five test suites from the freshly extracted Draft-02.4h kit: 70/70 PASS.
- Developer independently ran `verify_kit()` after extraction: PASS.
- ZIP and kit SHA-256 / internal manifests match their previously recorded values. Kit archive SHA-256 remains `8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0`.
- Packaged PowerShell wrapper includes the fixed `endurance-density-smoke` mode and its contract test passes. Evidence contains Godot process records; a separate PowerShell transcript/version record is not included.

### 29.4. Review caveats (non-blocking for this report smoke)

- Report/validation fields `window_ticks_min` and `window_ticks_max` contain aggregate allowed bounds (3,600 and 3,606), not the observed minimum/maximum of individual windows. Actual per-window observations are 600–601. This is internally consistent but the field names are ambiguous; consider explicit names such as `aggregate_ticks_min_allowed` / `aggregate_ticks_max_allowed` and separate observed per-window min/max fields in a future Runner revision.
- Historical profiles use a six-resource round-robin pool; Current profiles use only `goblin.tres`. This does not invalidate the smoke's report-assembly/population purpose, but cross-generation timing comparisons are not workload-equivalent and must not be used as a performance conclusion.
- The smoke population is directly pre-spawned, immortal, and the normal spawner is stopped during measurement. It validates fixed-density sampling/report plumbing, not natural-spawner behavior or five-minute endurance.
- Current GDScript DEBUG tick-frame weighted mean is 23.517 ms; Historical GDScript is 47.425 ms; Current Native is 4.753 ms; Historical Native is 5.272 ms. These are one-minute DEBUG observations only, not a performance verdict; cross-generation comparison is additionally confounded by pool composition.

### 29.5. Gate status and next action

| Gate | Draft-02.4h status |
|---|---|
| ZIP integrity / SHA256SUMS | PASS |
| Base/candidate import and parse | PASS |
| Four one-minute profile process exits | PASS |
| Four per-profile CSV validations | PASS |
| Exact 1,000 population / zero violations | PASS |
| Canonical four-profile report assembly | PASS |
| Overall one-minute smoke | PASS_HIGH_DENSITY_SMOKE_ONLY |
| Five-minute High-Density Endurance | NOT RUN |
| Release runtime | NOT RUN |
| Dedicated Performance suite | NOT RUN |
| Independent QA | NOT RUN |
| Integration / owner acceptance | NOT DONE |

- The five-minute `endurance-density` run is complete in §30. The next technical gates are independent QA, Release runtime and dedicated Performance. Do not treat the one-minute smoke as the five-minute result.
- Draft-02.4e Full remains `FAIL_STRICT` by `DEBT-QA-003`; do not mask or relax assertions.
- Existing debts remain open: `DEBT-QA-003`, `QA-NATIVE-001`, `QA-LIFECYCLE-001`, `PERF-C8.1a`. `PERF-PRE-GAMEPLAY-001` remains mandatory; C8.2 remains deferred.
- Current GitHub main HEAD before this STATE update: `cf3613c90b7a5624e91d3253eac874782dac50de`; game/base SHA remains `bbe494e7ba127b560aba87d233551e53f1ab78de`. The preceding administrative diff had no gameplay source changes.
- Current TASKS v3.6 and RESOURCE_INDEX v2.4 still describe Draft-02.4f / RES-011 as the latest registered C8.1b evidence. This is a coordination registry synchronization item for the coordinator; Developer does not edit coordination/ or QA-owned files.
- Developer updates only `plans/DEVELOPER_STATE.md`; no game integration, QA verdict, release/performance claim or owner acceptance is made.


## 30. Draft-02.4h five-minute High-Density Endurance evidence (05.12.2026)

- **Evidence input:** archive requested as C8.1b-draft02-evidence(20261205-084302).zip. The available attachment named C8.1b-draft02-evidence(20261205-085452).zip is byte-identical. Size is 403,926 bytes. ZIP SHA-256 is 941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20. ZIP CRC test passed. Internal SHA256SUMS.txt has 63 entries for 63 payload files and every digest matches. The archive was uploaded to Developer Handoffs as Drive file 1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f, size 403,926 bytes.

- **Runtime identity:** base bbe494e7ba127b560aba87d233551e53f1ab78de. Godot 4.6.3.stable.steam.7d41c59c4. Windows-11-10.0.22631-SP0. Executable mode is DEBUG editor. The report explicitly contains no Release proof. Candidate reference check is PASS_BYTE_EXACT. Scope is limited to debug stress infrastructure. Production gameplay, C++, DLL, Main.tscn and resources were not changed.

| Profile | Complete windows | Physics ticks per window | Total ticks and alive samples | Exact 1,000 alive | Violations |
|---|---:|---|---:|---:|---:|
| Historical Native | 30 | 600 each | 18,000 | PASS | 0 |
| Historical GDScript | 30 | 600 each | 18,000 | PASS | 0 |
| Current Native | 30 | 600 each | 18,000 | PASS | 0 |
| Current GDScript | 30 | 23 × 600 and 7 × 601 | 18,007 | PASS | 0 |

- Every profile has 30 complete CSV rows. Every row has window_ticks in the allowed range 600–601. Every row has alive_samples == window_ticks, alive_min == alive_max == alive_avg == 1000, zero target violations and 100% target hold. The report totals, CSV totals and analysis JSON agree. The current GDScript profile is the only one with allowed 601-tick windows.

- The four frame sidecars are present and reconcile with their analysis JSON. Their counts are Historical Native 18,000, Historical GDScript 9,000, Current Native 18,000 and Current GDScript 9,682. These are rendered frames containing physics work, not physics-tick counts, so the different counts do not contradict the CSV totals.

- Base import and parse, candidate import and parse, and all four runtime processes exited with code 0. Runtime process records have timeout=false. Runtime stderr files are empty. Each Godot log contains C8.1b STRESS_RESULT status=PASS rows=30. No script error, fatal error, crash, timeout or failed marker was found in the inspected Godot logs. Offline tests recorded PASS for every packaged test, with the full package contract at 70/70 PASS.

- **Full Runner result:** top-level report.json.status = PASS_HIGH_DENSITY_ENDURANCE_ONLY. The high_density_endurance section is PASS_HIGH_DENSITY_ENDURANCE with classification ENDURANCE, five minutes, 30 rows per profile, 18,000 nominal samples per profile and exact-target semantics. This is a successful five-minute High-Density Endurance suite result. It is not an all-suite Runner pass. Same-backend parity, strict cross-backend parity and known-baseline exact checks are NOT_RUN.

- **Gates still open:** Release runtime, dedicated Performance suite, independent QA and owner integration or acceptance remain NOT RUN or NOT DONE. Draft-02.4e Full remains FAIL_STRICT under DEBT-QA-003. Open debts remain DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001 and PERF-C8.1a. PERF-PRE-GAMEPLAY-001 remains mandatory and C8.2 remains deferred.

### 30.1. Developer verdict and next gate

- Developer verdict is **PASS for the requested five-minute DEBUG High-Density Endurance evidence**. The report is internally consistent across ZIP integrity, checksums, four profiles, all 30 windows per profile, physics ticks, population samples, CSV, analysis JSON, report JSON, logs and process exit records.
- This result does not provide a Release or performance verdict and does not close the listed technical debts.
- Next step is independent QA review of this exact evidence and coordinator registration of the new archive. After that, the owner decides whether to run the separate Release and dedicated Performance gates. No gameplay patch integration is authorized by this result.

## 31. DEV-C8.1b — Developer closeout (05.12.2026)

- **Статус работы разработчика:** DEV-C8.1b по согласованному scope завершена.
- **Подтверждённый результат:** Draft-02.4h five-minute High-Density Endurance проверен как PASS. Все четыре профиля имеют по 30 завершённых окон. Проверены ZIP CRC, SHA256SUMS, CSV, physics ticks, alive samples, report.json, analysis JSON, Godot logs и process exit codes.
- **Итоговый Runner status:** PASS_HIGH_DENSITY_ENDURANCE_ONLY.
- **Deliverables:** evidence archive сохранён и передан координатору и QA. Developer STATE обновлён. Game patch не интегрирован. Production gameplay, C++, DLL и игровые ресурсы не изменялись.
- **DEV action required:** дополнительные Developer-тесты для этого gate не требуются.
- **Передача:** следующий владелец действия — независимый QA и координатор. Release, dedicated Performance и owner acceptance остаются отдельными gate. Открытые долги не закрываются этим Developer closeout.


## 32. Draft-02.4h — финальный Developer handoff и evidence manifest (05.12.2026)

**Owner:** Developer. **Developer verdict:** COMPLETE WITH RISKS для реализации и developer-проверок согласованной debug-инфраструктуры. Это инженерное заключение, не независимый QA verdict и не принятие milestone. Текущий общий DEV-C8.1b остаётся OPEN / NOT ACCEPTED согласно TASKS; QA-C8.1b-FINAL остаётся отдельным gate. §32 является актуальным runtime-дополнением к `HANDOFF-DRAFT-02-4H-RU.md` и manifest в RES-013, где на момент упаковки было NOT RUN. Исторический ZIP/runner не перепаковывался и его SHA не менялся.

### 32.1. Provenance / scope / rollback

- GitHub main на проверке: `4ecd41ca21e87c3b0289fb8a0ac1ea38b94f46ad`. Game/base: `bbe494e7ba127b560aba87d233551e53f1ab78de`. Проверенный compare на HEAD 4ecd41ca21e87c3b0289fb8a0ac1ea38b94f46ad: 214 ahead / 0 behind, полученный список diff не содержит изменений вне coordination/, plans/, qa/. Candidate остаётся внешним, не integrated.
- RES-013: [точный Draft-02.4h kit](https://drive.google.com/file/d/1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8/view); `runner_revision=DRAFT-02.4h-ONE-MINUTE-HIGH-DENSITY-SMOKE` — историческая метка, не описание длительности каждого suite. Source SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`, 78,826 bytes, 0 CRLF; reference-check byte_exact=true в обоих новых архивах. Patch SHA-256 `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0` пересчитан в обоих ZIP. Оба source inventory: 255/255 paths; единственный Base/Candidate diff `scripts/debug/stress_test.gd`. Production gameplay, C++, DLL, Main.tscn, ресурсы и fallback не изменены в проверяемом кандидате.
- Runtime записан на ПК руководителя: Windows-11-10.0.22631-SP0, Godot 4.6.3.stable.steam.7d41c59c4, exe SHA-256 `9e6d7adfc840d96a0f5e009066c6515fe3456bf07be85c634ee8df06e396c9aa`, DEBUG editor (не Release); parity seed=7. Developer в текущем чате проверил предоставленные артефакты, Godot/PowerShell повторно не запускал.
- Checkout на момент обоих запусков: HEAD game/base; modified scenes/Main.tscn, scenes/debug/stress_test.tscn; untracked C8.1-profiling.patch. Не считать этот исторический снимок состоянием текущей рабочей копии. Для интеграции руководитель сверяет чистую копию, не затирает локальные изменения, применяет точный patch; rollback — исходный game/base и восстановление только изменения stress_test.gd, без смены DLL. Интеграция и rollback runtime в этой сессии NOT RUN.

### 32.2. Manifest — оригинальные evidence в Developer Handoffs

Папка [03_DEVELOPMENT/Handoffs](https://drive.google.com/drive/folders/1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d). Оригинальные вложения загружены без переупаковки, имена evidence в Drive уточнены фактическими run ID. ZIP CRC всех трёх PASS. SHA-256 локальных bytes пересчитан; metadata readback Drive подтвердил size, SHA-256, application/zip, parent для всех трёх. Независимый повторный download raw Drive bytes в этой сессии NOT RUN.

| Artifact / run ID | Size B | SHA-256 | Drive / local input |
|---|---:|---|---|
| FINAL 20261205-163826 | 2324 | 40e06ea9ba872e00ce42ded0ff23ee0c10b1bd03b3e0e91e5108c56b1901f772 | [1dPLzGWnddFHA2BSG70wtR3TmEDrpJH6V](https://drive.google.com/file/d/1dPLzGWnddFHA2BSG70wtR3TmEDrpJH6V/view) / C8.1b-FINAL-20261205-163826.zip |
| Extended 20261205-163827-409 | 205212 | f490d861ac1be7d05135259a499306d487cc5ec0760936d0f2e055f0f309045a | [1zMYVM16LG86cfTIRezcXzTuPX4zZt7GO](https://drive.google.com/file/d/1zMYVM16LG86cfTIRezcXzTuPX4zZt7GO/view) / C8.1b-draft02-evidence(20261205-142704).zip |
| Full 20261205-164414-288 | 9532071 | 67eeef1c60913fbf1d53d5f5cfdee37f74612ec9998d648d2f929a061f9c0fec | [1ZiUCe_-6BYQtjAdwf7-BinAv-2J3iBoL](https://drive.google.com/file/d/1ZiUCe_-6BYQtjAdwf7-BinAv-2J3iBoL/view) / C8.1b-draft02-evidence(20261205-142701).zip |
| RES-014 five-minute high density 20261205-111338-747 | 403926 | 941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20 | [1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f](https://drive.google.com/file/d/1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f/view) / previously registered §30 |

FINAL contains summary.csv, extended.log, full.log, evidence-hashes.txt. Both listed evidence hashes match exact local attachment bytes; internal SHA256SUMS Extended 168/168 and Full 252/252 PASS. RES-014 not re-uploaded; earlier independent QA-C8.1b-EVIDENCE-001/002 PASS WITH RISKS covers only RES-014.

### 32.3. Verified results

| Suite | Runtime recorded in FINAL summary | Process records | Runner status |
|---|---|---|---|
| Extended | 16:38:26–16:44:14, exit 0 | 31 total: 27 exit 0, 4 expected exit 2, 0 timeout | PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY |
| Full | 16:44:14–16:51:24, exit 1 | 49 total: 43 exit 0, 4 expected exit 2, 2 expected exit 1, 0 timeout | FAIL_STRICT |

- Offline logs both runs: 12 strict selftests + 10 extended + 6 analysis + 16 interactive + 26 runner contract = 70/70 each, all OK (archived runs, not newly executed here).
- report.json: ramp/projectiles/death/lowfps/long-smoke four profiles each PASS; interactive native/gdscript PASS; invalid pool, CLI, death count, overload EXPECTED_FAIL_CLEAN; extended-restored PASS. Full base and candidate lifecycle positive PASS, negative EXPECTED_FAIL, restored PASS. Full Long smoke 0.5 min = 30 seconds, 3 × 10-second rows per profile, cap=24 upper bound, not endurance or sustained population target.
- Full: raw 12 trace files independently compared byte-for-byte; report trace digests matched recomputed SHA-256. AB and DC identical in all three scenarios; AD and BC differ in both Base and Candidate, same first line and byte offset. Historical controls report exact A/D in each scenario.

| Scenario | AB | DC | AD | BC | first line (1-based), byte offset (0-based) |
|---|---|---|---|---|---|
| Mixed | PASS | PASS | FAIL | FAIL | 286, 87688 |
| Pack | PASS | PASS | FAIL | FAIL | 1522, 5013785 |
| Mortal | PASS | PASS | FAIL | FAIL | 298 (offset: see report.json) |

- Full report: same_backend=PASS, strict_cross_backend=FAIL, known_baseline_exact=true. Extended explicitly NOT_RUN for these three parity fields; no promotion of Extended to Full PASS. Full strict red is consistent with known DEBT-QA-003, not a new same-backend regression in these scenarios. No assertion suppression. DEBT-QA-003 remains OPEN; historical Draft-02.4e Full result remains FAIL_STRICT.
- RES-014 §30 separate five-minute exact-density: four profiles × 30 complete windows, 18,000 nominal samples per profile (Current GDScript 18,007), exact 1000 alive at captured physics ticks, zero violations. This validates fixed-density direct-spawn test, not natural-spawner endurance, not Performance, not Release.

### 32.4. Developer conclusion and remaining gates

Developer implementation and requested runtime evidence review COMPLETE WITH RISKS; no further code change or rerun of already executed suites recommended on unchanged candidate solely because of the known strict parity debt. New Draft-02.4h Extended and Full evidence are newer, exact-current-candidate alternatives to the unavailable historical Draft-02.4e raw ZIPs. Request coordinator/QA review of substitution; no unilateral waiver of TASKS criteria. The current-candidate handoff runtime status and manifest are refreshed in this §32; embedded historic kit remains unchanged (stale label and NOT RUN are provenance, not current runtime status).

NOT RUN/NOT DONE: dedicated current-candidate Performance suite; Release runtime; full independent QA; current owner checkout reinspection; integration; owner acceptance. Historical natural-spawner endurance is not evidence of the exact 2.4h candidate; whether needed at this milestone is a scope decision. Performance remains required in current TASKS unless owner explicitly moves it to separate post-QA gate. No performance certification, 60 FPS guarantee, or new acceptance/waiver is claimed. Open DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a; PERF-PRE-GAMEPLAY-001 mandatory; C8.2 deferred.

**Handoff:** coordinator registers the three new Drive artifacts, reconciles TASKS/RESOURCE_INDEX with §32 and owner gate decision; independent QA audits exact Draft-02.4h including raw traces, negative/restored cases and RES-014. Owner alone authorizes integration and final acceptance. Developer writes only plans/DEVELOPER_STATE.md; no coordination/, qa/ or game code changes; no permissions/sharing changes.

## 33. DEV-C8.1b-RUNNER-HARDENING-PLAN-001 — Developer audit response / Work handoff (05.12.2026)

- Developer recommendation: targeted hardening, not rewrite. Implementation NOT STARTED; no code or QA verdict changes in this checkpoint. The user agreed with the direction; detailed implementation boundaries and R05 option remain explicit in the handoff prompts. The older §32 is historical evidence, not proof of Runner correctness after this QA audit.
- Canonical Developer artifact: [DEV-C8.1b-RUNNER-HARDENING-PLAN-001.md](https://drive.google.com/file/d/1AB1Ik7R2MPAf07uYu9KHTa_jFqwrFvpl/view), ID 1AB1Ik7R2MPAf07uYu9KHTa_jFqwrFvpl, parent 1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d, text/markdown, 30,698 B, SHA-256 0ad889eb49de317592db2b62f5250f901c1fb994034cd3e9b649bf448bbdd66e. Drive metadata size/SHA/parent match local generated file; raw Drive download NOT RUN. Coordinator to register. Complete text below (headings adapted to STATE).

### Заключение разработчика и техническое задание для следующего Work-чата

Дата: 05.12.2026. Проект Beard ’n’ Horde. Автор/владелец: Developer. Статус: план доработки; руководитель согласился с направлением точечных исправлений, детальные границы ниже — предложенный scope для передачи на реализацию. Не QA verdict, не интеграция, не принятие C8.1b. Рабочее имя C8.1b-RH, не зарегистрированный TASK ID.

### 1. Решение и обоснование

**Доработка оправдана; полная переработка Runner не оправдана.** QA-C8.1b-RUNNER-AUDIT-001 выявил 18 воспроизведённых контрпримеров (предложенная severity: 9 P1, 8 P2, 1 P3) и 9 статических замечаний. Это дефекты доказательности: отдельные валидаторы/сборщики допускают ошибочный PASS, ложный отказ или сравнение несопоставимых данных. Не каждый контрпример проходит весь pipeline. R05 — вычислительное расхождение producer/validator и фактический отказ Python, а не наблюдавшийся runtime Godot FAIL. Штатные 70/70 тестов PASS не покрывают эти мутации. Отчёт QA FAIL относится к надёжности Runner как единственного автоматического gate, а не к новому gameplay FAIL. Оценка разработчика: обоснованность точечных исправлений высокая; переписывание архитектуры, оптимизация Horde/C++ и аннулирование прежних доказательств не нужны. Приоритеты QA сохраняются как предложенные; порядок ниже — инженерный порядок исполнения.

Сохраняются: exact base/patch/DLL identity, disposable Base/Candidate, GDScript fallback, порядок сигналов/RNG/смерти, строгий byte comparison без tolerance, frozen historical traces, разделение physics ticks/tick frames, actual/requested backend, классификация smoke/endurance. DEBT-QA-003 остается OPEN, AB/DC byte exact, AD/BC FAIL. Не менять production gameplay, Main.tscn, ресурсы, C++, DLL, историческую parity probe и baseline. Не отключать assertions, не relabel Full PASS, не устанавливать performance threshold самостоятельно. Полный QA-C8.1b-FINAL и acceptance остаются открытыми.

### 2. Канонические исходники и исходные артефакты

GitHub: https://github.com/Vskurilov/goblin-survivors . HEAD проверен 307702ec26633ff3b1162d4e34c24a22e5d41f5a. Game/base SHA bbe494e7ba127b560aba87d233551e53f1ab78de. Developer closeout §32 commit acaec3e3e04b9c9787942784a1ce0e898de061a1. QA report commit b9d0fe484bbd0abfe4af1db33e70903d7342cf43 (blob ba28932f3f95c94757090df0b5a0beeac1a88ec6): https://github.com/Vskurilov/goblin-survivors/blob/b9d0fe484bbd0abfe4af1db33e70903d7342cf43/qa/reports/C8.1/QA-C8.1b-RUNNER-AUDIT-001.md . QA_STATE §19. На новой сессии заново проверить HEAD, правила и TASKS; не использовать этот административный HEAD как game/base.

| Артефакт | Drive ID (открыть https://drive.google.com/file/d/ID/view) | Bytes | SHA-256 |
|---|---|---:|---|
| RES-013 Draft-02.4h kit | 1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8 | 4740226 | 8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0 |
| QA-C8.1b-RUNNER-AUDIT-001-repro.zip | 1q1i_Z6Vb-_PkWwzUxCLaNzNlTwwYRB-U | 38067 | cb77fe33927ab6c75f87aee3c71c8038f0ecef5964d37a1ba0b645f5c2d9d4fb |
| RES-014 density 20261205-111338-747 | 1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f | 403926 | 941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20 |
| Extended 20261205-163827-409 | 1zMYVM16LG86cfTIRezcXzTuPX4zZt7GO | 205212 | f490d861ac1be7d05135259a499306d487cc5ec0760936d0f2e055f0f309045a |
| Full 20261205-164414-288 | 1ZiUCe_-6BYQtjAdwf7-BinAv-2J3iBoL | 9532071 | 67eeef1c60913fbf1d53d5f5cfdee37f74612ec9998d648d2f929a061f9c0fec |
| FINAL 20261205-163826 | 1dPLzGWnddFHA2BSG70wtR3TmEDrpJH6V | 2324 | 40e06ea9ba872e00ce42ded0ff23ee0c10b1bd03b3e0e91e5108c56b1901f772 |

Точная исходная revision DRAFT-02.4h-ONE-MINUTE-HIGH-DENSITY-SMOKE; candidate source SHA-256 1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72; patch SHA-256 67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0; run_ab.py SHA-256 41a46c11cf59029b4f30ecd641bca4e2c36b85acd946b61be70395d715bf933b. Base stress Git blob bb498b066460372f720a61d1509d71d62459d6b9, candidate blob ad5e90f99f0b12c32ca0416bacce043ce51e05c1. Единственный game patch target scripts/debug/stress_test.gd. Runner kit — внешний ZIP, не искать его Python-исходники в main вместо точной версии. QA kit содержит исходный отчёт, два Python repro/verify скрипта, результаты, stock logs, SHA256SUMS. В этой сессии CRC и 10/10 SHA QA-архива проверены, SHA трёх локальных FINAL/Extended/Full совпадают. Сам Runner и Godot в текущей сессии не запускались; детали находок и независимого raw readback основаны на QA report/repro output, предыдущем Developer §32. Не выдавать за новую независимую проверку.

### 3. Состояние доказательств (сохранять неизменным)

- RES-014: scoped QA PASS WITH RISKS; DEBUG editor, Godot 4.6.3.stable.steam.7d41c59c4, Windows 11 build 22631. 4×30 полных окон; 18000/18000/18000/18007 samples, ровно 1000 alive внутри каждого captured tick, zero deaths/violations. Raw budget errors не более 0.000500 п.п. Не утверждать непрерывное наблюдение между окнами. Same-backend/strict/known-baseline в этом suite NOT RUN.
- Extended: PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY, 31 process records (27 exit 0, 4 expected exit 2). Full FAIL_STRICT, 49 (43 exit 0, 4 expected exit 2, 2 expected exit 1), no timeout. Каждый архив: 23 positive CSV runs / 94 measurement rows; interactive 10 rows и 7 changes на backend; Full lifecycle positive/negative/restored 6 случаев. Current-candidate raw evidence проверено QA независимо. В Full 12 raw trace files: Mixed, Pack, Mortal AB/DC byte exact, AD/BC FAIL, A/D исторически exact. First diff line/zero-based offset: 286/87688, 1522/5013785, 298/111811 (последний offset из QA §6.2). Не изменять исходные ZIP/trace bytes. Отдельно маркировать legacy revalidation как audit прежнего запуска, а не новое исполнение с новой версией Runner.
- Формальное принятие свежих 2.4h вместо недоступных 2.4e evidence — координатор/руководитель. Current-candidate dedicated Performance, Release, natural-spawner endurance не сертифицированы. Performance обязателен по TASKS или переносится отдельным решением руководителя. PERF-PRE-GAMEPLAY-001 mandatory; DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a OPEN; C8.2 deferred.

### 4. Предложенная реализация: два контролируемых пакета

**RH-A (внешний Runner):** все R кроме producer-части R05; S05–S08 в пределах внешней инфраструктуры; S09 synthetic E2E и явная маркировка; S01/S02/S03/S04 документировать и не менять runtime семантику без утверждения. Исправлять сначала наиболее опасные ложные PASS (R01–R03/R06/R11/R12/R16), затем общие schemas/metrics/logs (R04/R07–R09/R13/R15/R17/R18), R10/R14 до Performance. В одном ограниченном пакете допустимы отдельные логические commits/diffs. Не переписывать всё, не менять frozen data. Candidate game source/patch должны остаться byte exact. Runner revision и kit SHA меняются. Исправления Python и PowerShell отдельно от изменений producer.

**RH-B (R05):** отдельная точечная producer-доработка только после явного выбора руководителем одного контракта. Рекомендуется единый integer tick plan; альтернативный минимальный вариант — ограничить и явно отклонять неподдерживаемые дробные длительности ДО запуска, согласовать ограничение с QA, не объявлять произвольные длительности поддержанными. Пока RH-B не принят, не считать R05 закрытым и не запускать дробный сценарий с заявлением PASS. Если для RH-A недостаёт runtime telemetry, возвращать BLOCKED/UNVERIFIED на соответствующем gate, предложить минимальное изменение debug producer, не придумывать значения. Не требовать общего переписывания stress_test.gd.

#### 4.1. Матрица реализации и тестов RH-A (номера строк из исходного QA report)

| ID (QA priority) / файл | Требование к исправлению | Критерий negative/restored |
|---|---|---|
| R01 P1 validate_extended:88–145 | Exact-density immortal cohort: deaths=kills=0, no unauthorized additions/replacements; сверить prefill/post-prefill/cumulative counts с producer. Natural-spawner не ограничивать нулевой смертью. | deaths=kills=1 отклонить, mismatch тоже; healthy restored PASS. Targeted loss-of-enemy runtime mutation при согласовании. |
| R02 P1 validate_extended:54–55,122; run_ab:183–190,254–265 | Независимый expected TPS/project max steps/active cap из pinned project.godot или approved spec ДО запуска; observed отдельны. Lowfps отдельный expected active cap. Доверять spec, не CSV. | 600/601 PASS, 602 FAIL; cfg=8+607×30 отвергнуть для cap=2; иной cap только через явно другой контракт. Все report builder paths проверять. |
| R03 P1 validate_extended:95–104 | Int counts, arrows_end<=requested и <=shots_end, conservation, retired<=start+fired, согласовать sampled min/avg/max и deferred snapshot semantics. Не приравнивать обычные projectiles к synthetic arrows. | healthy 0/10/30; 999 arrows при target10 и shots0 FAIL; conservation/sample mutation FAIL. |
| R04 P2 validate_extended:74–82, validate_stress:42–46 | Derive fps=frames/wall_s, game_speed=game_s/wall_s, steps/frame; конечность, tolerance по 3 decimals; wall_limit с измеряемым/documented terminal-frame allowance. | 999999 fps/speed, 999 wall при cap60 FAIL; rounded real values и корректный boundary PASS. Не timing threshold. |
| R06 P1 analyze_csv:86–100,144–155,184–195 | Recompute per-window/global tick-frame budget percentages из sidecar с порогами 1000/60,1000/30 и точностью 6/3 decimals. Для пограничных значений учитывать rounding uncertainty, не расширять допуск произвольно. All-frame summary отдельно UNVERIFIED без all-frame raw. | samples 1–5 ms + 100% overbudget FAIL; near/equal/above thresholds; реальные rounded PASS; исправить ошибочный healthy fixture test_analysis.write_pair (25% при 1–5 ms). |
| R07 P2 analyze_csv:31–44,122–135 | Reject aborted/incomplete by default; partial только явный диагностический режим, не gate. | # прервано: benchmark aborted FAIL, complete PASS; Interactive path тоже. |
| R08 P2 analyze_csv:65–83 | Unique schema header, reject duplicate keys, missing/extra unnamed cells, malformed rows; explicit extra-fields/schema policy. | duplicate backend/tick_frame_ms, extra/missing cells FAIL. |
| R09 P2 analyze_csv:138–143 | finite nonnegative metrics; P50<=P95<=P99<=max; percent thresholds monotonic, включая summary-only. | 4/2/1/4 FAIL; repeated equal quantiles PASS. |
| R10 P1 analyze_csv:199–215 | Mandatory typed run identity from trusted preflight/runtime/manifest: source/base, exact engine exe/build, DLL, OS/CPU/GPU/renderer/driver/window/view/VSync, suite/pool/workload/seed/backend; only documented comparison differences profiling/path (or explicit A/B axis for other comparison). Missing identity BLOCKED, incompatible diagnostic only. | CPU/Godot/build/renderer/hash/pool/seed mismatches FAIL/BLOCKED, exact compatible pair PASS. Не переносить 2.4c performance. |
| R11 P1 run_ab:417–427,458–470 | Fullmatch authoritative INTERACTIVE_PROBE PASS native=[01] changes=N rows=N; exact changes=7, rows>0 и равны validated CSV; scenario=6/test_mode=interactive; revision ordering, actual backend, seed, sidecar, no abort; matching stdout copy допустима, conflicting markers FAIL. PASS только после всех evidence checks. | native=10, changes=0, rows=0, opposite markers, wrong rows/revision/scenario, incomplete CSV FAIL; fresh real marker 7/10 PASS. |
| R12 P1 run_ab:473–489 | Anchored completion + prefill/ready markers, exact target/actual, expected rows, warm seconds/order; cross-check CSV. | rows=0, wrong rows, actual=10000 вместо 1000, conflicting marker, wrong order/warm FAIL. Логовый gate отдельно от full pipeline. |
| R13 P2 run_ab:67,374–379; compare_ab:43–46 | Strip ANSI только для анализа логов; detect engine SCRIPT ERROR/ERROR/FATAL/parse/crash; explicit warning/negative allowlist, no broad 'error' substring; raw unchanged. | ANSI ERROR, FATAL, unexpected errors in stdout/stderr FAIL; expected negative exact PASS; original traces byte comparison unchanged. |
| R14 P1 run_ab:445–455 | Strict finite nonnegative profile metrics per sample, expected on/off, sample basis/denominators/coverage, N/A only for inapplicable metric. | NaN/Inf/negative/missing/duplicate/mixed or stale off/all-zero applicable coverage FAIL; valid N/A PASS. |
| R15 P2 compare_ab:9–11,19–40,67–75 | Grammar validate finite vector/state fields and raw event/shot arrays actual GDScript format, enum/tuple lengths, count/hash consistency. Schema separate from strict bytes. | Equal malformed traces FAIL; all 6 frozen traces structurally PASS; byte difference incl CRLF FAIL; historical exact preserved. |
| R16 P2 run_ab:430–442 | Machine-readable suite discovered/executed/failed/skipped counts; pinned expected counts for revision, positive count, no unexpected skip; preserve timeout output. | Ran 0 tests/OK with exit 0 FAIL; missing/skip/timeout FAIL/BLOCKED; actual original 70 cases pass plus newly counted tests. |
| R17 P3 run_ab:175–209 | Strict ints (not bool/float), nonnegative bounds; no int() truncation of summary API. | 1000.9/30.9/0.9 violations FAIL; valid ints PASS. |
| R18 P2 analyze_csv:101–109 | exact known active backend tuple matches sidecar; mixed/unknown unsupported BLOCKED; no pure label for mixed. | [True,False], [False,True], missing/unknown/wrong sidecar FAIL/BLOCKED; pure modes PASS. |

Implement shared typed schema/contract helpers only where useful; preserve public CLI compatibility or version schema and document migration. No need to force all new fields into old evidence: legacy adapter derives independent expected values from pinned original kit/spec/argv/project proof; missing data remains explicitly UNKNOWN/BLOCKED for that specific gate. Never silently upgrade legacy evidence to performance proof.

#### 4.2. R05 proposed producer contract (RH-B only)

QA location reference/stress_test.gd:653–659,826; validate_extended:118–123; run_ab:152,255. 5.01 min -> tail 0.59999999999996589 s; int(tail*60)=35, round=36; runtime exact behavior NOT RUN. Compute approved total nominal ticks once from duration with deterministic documented rounding (choose exact decimal/rational representation and explicit tie policy, no independent Python/GDScript float rounding). divmod(total_ticks, interval_ticks); pass integer target ticks to `_measure`; request/nominal/observed distinguish; final-frame overshoot according to independently pinned cap. For cap=2 expected last 36–37 PASS, 35/38 FAIL. Cover 1/5/30 min, 5.01/5.02/5.17/7.31 min, tiny tails and boundary values. Preserve full-window 600–601, existing suite semantics. If producer changes, patch and candidate source new SHA; verify reverse/apply and source inventory only debug target; Windows parse, targeted fractional runtime, short smoke and fresh density evidence if measurement path changed. Exact historical evidence remains linked to old source. If instead restricted contract chosen, reject unsupported durations in CLI/PowerShell/Inspector paths as applicable before running, record owner/QA agreement and mark general fractional feature deferred. No lowering the minimum tick count to make R05 pass.

#### 4.3. Static observations S01–S09 disposition

| ID | Proposed disposition / acceptance |
|---|---|
| S01 P1 | Document hold only inside captured windows; continuous global monitor not current scope. No claim of continuous hold. If owner requires it, new tick index/gap monitor + between-window fault injection. |
| S02 P2 | Document warm_seconds is not applicable to natural mode in original producer; if future gate requires warmup, agree workload then test; no silent change. |
| S03 P2 | Document unresolved live benchmark/scenario/seed/backend edits; targeted isolated runtime test and restore/explicit invalid terminal status decision before expanding interactive contract. |
| S04 P2 | External CLI finite/range/path preflight as feasible; Inspector/live finite, path canonicalization including user://, junctions and aliases require producer scope decision. Never touch real user files in fault tests. |
| S05 P2 | Minimal failure manifest from first managed phase; partial logs on timeout; atomic ZIP, verify hashes; preserve original exception if packaging fails; explicit evidence unavailable. Fault injection invalid repo/timeout/permission/disk errors. |
| S06 P2 | Per-profile time budget considers planned game duration, warmup, allowed slow simulation; explicit preflight rejection or adaptive documented timeout. No 30-min with unsuitable 900s default; test low/long timeouts without long run. |
| S07 P2 | Trust external SHA before extraction/import; fresh safe extraction, reject traversal/case collisions/symlinks/cache, verify inventory + manifest size/hash/schema before local imports; do not claim self-check is signature. |
| S08 P2 | Exact engine exe/build/DLL/renderer identity evidence and isolated user data/cache; if actual runtime fields unavailable mark BLOCKED for Performance, not hardcode DEBUG or prefix match as proof. |
| S09 P3 | Distinguish frozen parity (gameplay) from measuring instrument. Synthetic executable E2E + targeted runtime positive/negative/restored measurement probe; 70 stock tests alone not runtime. |

Rename misleading aggregate tick bounds via schema version, preserve legacy interpretation; include observed per-window min/max. Historical pool six resources vs current goblin not workload-equivalent. Tick-frame timings not displayed FPS.

### 5. Implementation workflow and hard stop criteria

1. BOOTSTRAP from current GitHub: PROJECT_ENTRYPOINT, PROJECT_RULES, ROLES, RESOURCE_INDEX, TASKS, DEV_LOG, CONTINUITY_PROTOCOL, Developer STATE §§30–33, QA report and QA_STATE §19. Read pinned project.godot/base source and relevant technical/design constraints. Download exact raw kit/repro/RES-014/Extended/Full and check byte hashes/CRC/checksum inventories. Fresh isolated folders, no unsafe extraction; maintain originals read-only. Verify base game SHA, local dirty paths and relevant diff. If source unavailable, report BLOCKED, do not invent kit or patch.
2. Before modifications record preflight, file scope/contracts, approved boundaries and rollback. Work on copy. Reproduce old defects with QA script on stock kit: `python qa_c81b_runner_repro.py /path/to/kit --evidence /path/to/extracted-res014`; `python qa_c81b_verify_runtime_evidence.py /path/to/kit Extended.zip Full.zip`. Run original five suites from tools with `PYTHONDONTWRITEBYTECODE=1` (selftest.py, test_extended.py, test_analysis.py, test_interactive.py, test_runner_contract.py; 12+10+6+16+26=70). Save outputs. Repro prints REPRODUCED when old defect exists; NOT_REPRODUCED alone is not acceptance, could be broken fixture. Build explicit regression tests for all R01–R18 with positive → mutation → restored and expected rejection/failure path. R05 tracked separately until chosen contract implemented.
3. Implement RH-A in small coherent changes; retain old regression intentions, fix internally inconsistent synthetic fixtures honestly. Add synthetic end-to-end fake executable generating real fixture CSV/sidecars/logs, no mock validators/report builder, verifies failure/timeout and archive retention. Track each R/S with implemented files, tests, observed result and remaining scope. Explicitly record original 70 plus added executed counts; no inflated zero/skipped PASS.
4. Offline replay actual legacy evidence without editing bytes: RES-014, Extended, Full. New validator should confirm available proof and exact same historical verdicts; missing new contract fields = explicit unknown/blocked (not auto FAIL of old run or PASS of new proof). Full AB/DC exact, AD/BC FAIL, frozen A/D exact. Explain any newly discovered contradiction. Keep old run IDs, candidate source, historical Runner revision; output new validation report separately. Verify all six frozen traces and single-byte/CRLF mutation strict FAIL.
5. Runtime only where justified: external-only parser fixes do not require new Full trace generation or repeating 5-minute run by default. If orchestration changed, targeted Windows/Godot short smoke with actual subprocess/files, one positive and controlled negative/restored where applicable, cover both native/fallback and affected scenarios. If producer changes, new source/patch SHA, parse, targeted fractional/measurement negative tests, relevant smoke and density (fresh 5min if same measurement logic changed or QA requires); Full/Extended retest only where changed contract/QA criteria require. If no Godot/Windows runtime, mark NOT RUN and provide exact ready-to-run PowerShell commands based on new actual CLI/paths; no claims of runtime pass. Do not run Release/Performance as automatic consequence. Dedicated Performance later on owner machine with agreed workloads 1000/2000/3000, repeats and on/off pairs, verified identity/coverage; no 60 FPS claim without threshold.
6. Produce new versioned external kit (suggest working name Draft-02.4i-RUNNER-HARDENING, not approved version yet), no overwrite of RES-013. Separate Runner/game patch diff, changelog, README, fresh Russian handoff/manifest, SHA256SUMS, actual source/patch/Runner hashes, expected test counts, coverage matrix, reproducible commands, offline logs, evidence links and unresolved gates. Verify clean extraction and full inventory, archive failure evidence too. Rollback RH-A by using original RES-013 unchanged; RH-B rollback by original base/old patch in disposable copy; no reset of owner dirty work. Archive developer-owned artifacts to 03_DEVELOPMENT/Handoffs folder ID 1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d and verify SHA/size/parent. Update only plans/DEVELOPER_STATE.md, state-only commit and readback; coordinator registers tasks/resources, independent QA rechecks. Do not push gameplay or edit qa/coordination/.

**Exit conditions for RH-A:** all 17 non-R05 defects addressed or explicit owner-approved defer with corresponding gate disabled/blocked; original 70 case intentions pass, new negative tests pass by rejection, real legacy replay truthful, no source/patch change, targeted smoke status explicit, new kit recoverable. RH-B separate exit: approved R05 choice implemented and targeted runtime evidence (or NOT RUN/BLOCKED with commands, not accepted as complete). Overall QA still independent; no automatic milestone acceptance. If any criteria require altering producer beyond R05 or scope changes, record conflict and seek owner decision before modifying. Do not keep expanding scope after agreed defects closed; return to movement/push optimization after owner acceptance and verified measurement gate.

### 6. Prompts для передачи в новый Work-чат

#### Сообщение 1 — основной Work (RH-A)

Роль Developer. Продолжи Beard ’n’ Horde, DEV-C8.1b. Я согласен на точечное усиление Runner, не полную переработку. Разрешаю реализацию внешнего пакета RH-A в отдельной копии по DEV-C8.1b-RUNNER-HARDENING-PLAN-001, Developer STATE §33 и QA-C8.1b-RUNNER-AUDIT-001. Самостоятельно скачай точный RES-013 и repro/evidence по §2, проверь SHA, пройди bootstrap. Исправь R01–R04, R06–R18 и внешние S05–S08, S09 synthetic E2E; S01–S04 оставь документированными/ограниченными по согласованному scope. R05 producer не меняй в RH-A; опиши границу и предложи отдельный RH-B. Не ослабляй strict parity, не трогай frozen traces и game code, не интегрируй в main. Реально внеси изменения в копию, выполни штатные offline и regression tests, replay реальных evidence; при изменении orchestration дай targeted Windows smoke или команды/NOT RUN. Подготовь новый versioned kit ZIP, patch/diff, README, manifest, hashes, логи, coverage matrix, русский handoff. Архивируй и проверь в Developer Handoffs, обнови только Developer STATE отдельным коммитом. Не меняй QA/координаторские документы. Отчёт должен содержать проверенные факты и блокеры; не останавливайся на одном плане, если доступ к исходникам есть. Не объявляй C8.1b принятым. Если что-то выходит за scope или требует изменения producer — останови только эту часть и обоснуй, остальные исправления доведи до результата.

#### Сообщение 2 — RH-B (отправлять только если руководитель утверждает integer tick plan)

Роль Developer. После checkpoint RH-A реализуй отдельно R05: утверждаю вариант единого integer tick plan для duration/interval, включая дробные хвосты, по §4.2 плана DEV-C8.1b-RUNNER-HARDENING-PLAN-001. Сохрани cap=2 и 600–601 full-window ticks текущей базы, для 5.01 min tail 36–37 PASS, 35/38 FAIL. Определи и документируй детерминированную decimal/tie policy, передавай integer target ticks producer, не снижай допуск ради PASS. Разрешаю минимальное изменение reference/stress_test.gd и соответствующего patch target scripts/debug/stress_test.gd, без production gameplay/C++/DLL. Сверь исходники/другие изменения, выполни offline regression и reverse/apply, source inventory, новый SHA. Подготовь targeted Godot parse/short fractional probe и relevant density rerun на Windows; если среды нет, не имитируй runtime, выдай команды и NOT RUN. Сохрани новый kit и handoff по §5, передай независимому QA. Не интегрируй код, не закрывай чужие задачи. Scope S01–S04 расширяй только по отдельному согласованию.

#### Сообщение 3 — если выбирается ограниченный контракт вместо RH-B (альтернатива 2, не отправлять оба)

Роль Developer. Для R05 утверждаю ограниченный контракт длительностей вместо общей поддержки дробных хвостов: согласуй и документируй конкретное поддерживаемое множество/план, отклоняй неподдерживаемые значения до запуска, проверь совместимость всех утверждённых сценариев 1/5/30 min и границ. Не маскируй producer mismatch расширением tolerance. Если путь Inspector требует отдельного producer изменения, вынеси его на согласование. Произвольные дробные длительности остаются deferred. Подготовь evidence и QA handoff по §5.


## 34. C8.1b-RH execution checkpoint — 05.12.2026

- Exact RES-013 Runner Kit and QA repro were downloaded from the pinned Drive IDs and SHA-256 verified before modification. Stock QA repro reproduced R01–R18 (18/18). Stock offline suites passed 70/70 on the unmodified kit.
- An isolated working copy was created for RH-A. External Runner changes were made in `hardening.py`, `validate_extended.py`, `validate_stress.py`, `analyze_csv.py`, `compare_ab.py`, `run_ab.py`, and the offline regression fixtures. The game source, patch, C++, DLLs, resources, Main.tscn and historical traces were not edited.
- Implemented locally before the executor disconnected: strict integer/finite parsing, pinned TPS/step checks, exact-density zero-death invariant, projectile bounds, derived FPS/game-speed checks, abort/schema/quantile checks, raw tick-budget recomputation, identity/backend compatibility checks, strict interactive/completion markers, ANSI/FATAL detection, profile metric validation, executed-test count checks, and trace raw-array grammar checks. R05 producer support remained deferred as required.
- Existing stock suites were restored to PASS after their synthetic fixtures were corrected to satisfy the newly enforced contracts. The new RH regression file and final kit packaging were interrupted by executor loss and require a fresh connected environment to verify.
- Windows/Godot runtime was NOT RUN. Legacy Extended/Full/RES-014 replay was NOT completed with the revised Runner. No new Runner Kit ZIP, manifest/hash archive, Drive handoff, or runtime evidence is claimed here.
- **Status:** RH-A PARTIAL / BLOCKED by executor disconnect. Independent QA, integration and acceptance remain open. This checkpoint does not close C8.1b or DEBT-QA-003.


## 35. C8.1b-RH-A package checkpoint — 06.12.2026

- Executor recovered after the previous disconnect. RH-A package was completed in an isolated external Runner copy.
- Stock offline suites: 70/70 PASS. Added RH regression suite: 5/5 PASS. Combined executed offline cases: 75/75 PASS.
- QA counterexamples on stock kit: R01–R18 reproduced 18/18. Revised validators reject the mutation cases. R05 producer contract remains deferred to RH-B.
- Kit verification: 65 payload files, internal SHA256SUMS 65/65 PASS, ZIP CRC PASS. Runner revision DRAFT-02.4i-RUNNER-HARDENING, package SHA-256 79a3bfa544855aaccbe6d4c0e593b03668164ce49e609d61fa252df8a6bdc119.
- Drive artifacts in Developer Handoffs: kit 1qEoF7Slh0Spw6yAYd6C5mKZ6xTE69u5B, Russian handoff 16siAQhmwYdUQL4QhU89e9OmWK3rI44Yz, patch 1c-rW9pmeJ-g_huRXLyY7mqXPSg482zMq.
- Production gameplay, C++, DLLs, resources, Main.tscn and historical traces remain unchanged. Strict parity remains enabled and DEBT-QA-003 remains open.
- Windows/Godot runtime and revised replay of Extended, Full and RES-014 remain NOT RUN in this environment. Independent QA, integration and final acceptance remain open.
- Status: RH-A package ready for owner-machine runtime and independent QA. C8.1b is not accepted or closed.


## 36. C8.1b RH-A R02 pinned physics contract follow-up — 06.12.2026

- Получен и проверен owner handoff ZIP SHA-256 `efd114d72bbc7e16912d26e3ee8653ae547900817992a801472bee8f2e754a2a`. Вложенный exact RH-A revision-fix kit SHA-256 `e6bdd51bb6ef849c3f41620404c397c6aa733eb41c555a38c588f358798ce3f9`; ZIP CRC PASS, внутренний inventory 65/65 PASS. Восемь вложенных ZIP также прошли CRC.
- При независимом read-through найден остаточный R02: `validate_extended` отклонял cap=8, но `summarize_long_fight` и `build_high_density_report` всё ещё рассчитывали tick allowance из переданного `active_max_steps`. Контрпример с 30 окнами по 607 ticks (18 210 вместо 18 000 номинальных) воспроизведён: оба downstream слоя выдавали PASS.
- Исправление внесено в изолированную Runner-копию: pinned `physics_ticks_per_second=60` и `physics/common/max_physics_steps_per_frame=2` подтверждены по base `bbe494e7ba127b560aba87d233551e53f1ab78de` (project.godot blob `d8fd8d9164d579398d0777c2d61a688266d166a3`). Общие константы добавлены в `tools/hardening.py`; validator, `summarize_long_fight` и report builder независимо сверяют их с suite contract. Report max tick allowance больше не выводится из evidence-поля.
- Regression расширена: unapproved cap=8 → FAIL_CLOSED в validator, summary и report; отдельный явно утверждённый `expected_project_max_steps=8` → PASS. Runner-owned `run_offline_tests()`: 75/75 PASS (12 + 10 + 6 + 16 + 26 + 5). `verify_kit()`: 67 inventory entries PASS. Incremental patch проверен применением к предыдущей RH-A revision; все пять изменённых Python-файлов byte-exact совпали.
- Новый пакет: `C8.1b-RH-A-DRAFT-02-4i-R02-PINNED-PHYSICS-FIX.zip`, SHA-256 `fb7dd7b56f7561a91b7cc4b39ad94289cb5fcc18a71e952bcd7c2b5c05da7614`; ZIP CRC PASS, internal SHA256SUMS 67/67 PASS. Incremental patch: `diff/RH-A-R02-PINNED-PHYSICS.patch`. Package создан в текущем developer session; Drive registration ещё не выполнена.
- Проверен актуальный main HEAD `d2606f6b8af210a8a839870b8be08c0cc2bd5597`: он на 46 административных коммитов впереди HEAD, записанного в исходном handoff (`f748c8b...`), 0 позади; изменены только coordination/plans/qa paths. `project.godot` и base `scripts/debug/stress_test.gd` совпадают с pinned base. Игровые исходники, patch, C++, DLL, ресурсы, сцены и historical traces не менялись.
- Windows/Godot runtime новой revision NOT RUN. Legacy Extended/Full/RES-014 replay с новой версией Runner NOT RUN. Release, Performance, независимый QA и integration NOT DONE. R05 остаётся deferred RH-B; DEBT-QA-003 остаётся OPEN; strict parity не ослаблялся.
- **Следующий шаг:** owner-machine Windows/Godot Extended replay точного нового kit; затем независимый QA проверяет exact package/evidence. Не интегрировать в main и не объявлять C8.1b закрытым до отдельных решений QA/координатора.


## 37. C8.1b RH-A R02 runtime verification and 02.4j Metrics & CSV follow-up — 06.12.2026

- Owner R02 evidence: `C8.1b-draft02-evidence(20261206-081220).zip`, 205034 B, SHA-256 `dddbb9d408bac5bb4603bc09c3a7f490bb63c7b160f3ef5ec98ebe2dff181545`. CRC PASS; 170/170 internal checksums; recorded kit inventory 67/67 equals exact R02 ZIP `fb7dd7b56f7561a91b7cc4b39ad94289cb5fcc18a71e952bcd7c2b5c05da7614`. Base/candidate source inventories 255/255, only approved debug patch target differs. Windows/Godot Extended `PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY`: 31 processes (27 exit 0, 4 expected exit 2, no timeout); 75/75 logged offline tests; 23 positive CSV runs / 94 rows; 4 Long Fight 30-second profiles, summaries rebuilt; Native/GDScript Interactive each 10 rows and 7 changes. Verified by Developer revalidation, not independent QA. R02 Extended smoke requirement satisfied; no new High-Density Endurance/Full/Performance/Release proof.
- New external Runner-only revision `DRAFT-02.4j-RH-A-METRICS-CSV-FIX` in isolated copy. R04: shared timing checks in standalone and extended validators (independent wall limit, exact ticks/TPS, serialization-aware FPS/game speed, steps/frame when present, Low FPS upper bound). R06: raw tick-frame budgets from count/rounding intervals, per-window/global bounds at 1000/60 and 1000/30 ms; all-frame budget explicitly UNVERIFIED without all-frame sidecar. R08: exact current sidecar field set, duplicate/unnamed/extra/missing/empty field rejection, strict seed. R09: monotonic quantiles and budget percentages with or without sidecar. R04 limitation: actual terminal all-frame duration not emitted by frozen producer; conservative external policy uses observed max tick-frame + 1.5 ms clock/serialization allowance, not proof of actual terminal frame; a long non-tick terminal frame can cause rejection. R05 producer stays deferred RH-B.
- Executed all 7 suites through Runner `run_offline_tests`: 83/83 PASS (12+10+6+16+26+5+8). Eight new positive/mutation/restored test cases in `tools/test_metrics_csv.py` including threshold rounding, sidecar row shape and summary inversion. Exact unchanged runtime archives R02 081220, RH-A rounding-fix Extended 064454 and revision-fix Full 065916 revalidated with 02.4j (69 positive CSV runs/282 rows total). Full AB/DC PASS, AD/BC FAIL, all 6 frozen controls exact; historical Full remains FAIL_STRICT. RES-014 and exact 2.4h legacy evidence NOT RUN in this follow-up. No new Godot execution.
- New ZIP `C8.1b-RH-A-DRAFT-02-4j-METRICS-CSV-FIX.zip`, 4,885,285 B, SHA-256 `57d57f020e2d4e7a31d4f9ce39dfea33df8d6a36665751facbe2c62f5aac9d67`. CRC PASS, SHA256SUMS 90/90, manifest 89/89, fresh extraction verify_kit PASS. Incremental Runner patch `diff/RH-A-R04-R06-R08-R09.patch`, 28,558 B, SHA-256 `db698090c5ab6ec4f06c032cc38f03a2637410b508403fd0c3c1d5ed0380d1e0`; git apply --check and apply to exact R02 predecessor PASS, resultant tools byte-identical. Handoff `HANDOFF-DRAFT-02-4J-RH-A-RU.md`, offline logs and replay script included. Game patch, reference, probes and frozen traces byte-identical to R02; no production/C++/DLL/resource/scene change; strict assertions unchanged.
- Storage: new ZIP and patch available as generated chat files. Canonical Developer Handoffs folder ID `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` verified with parent chain; no matching 02.4j artifact found there. Drive archive upload via Library failed with `ambiguous_google_drive_path` (duplicate path segment); no Drive ID or remote readback claimed, no overwrite/permission changes. Preserve exact ZIP locally and resolve archival path separately. R02 owner evidence and R02 kit also not newly archived to Drive in this checkpoint.
- Status: R04/R06/R08/R09 Developer offline implementation completed within scoped policy; independent QA pending. 02.4j fresh Windows/Godot NOT RUN; no mandatory repeat of Full/Endurance solely for these parser changes. Next RH-A packet: R07/R11–R13/R16, followed by R10, R14/R15/R17/R18 and S infrastructure; R10/R14/S08 remain Performance blockers; S09 synthetic executable E2E still outstanding. R05 deferred RH-B, DEBT-QA-003 OPEN; no acceptance/integration, no 60 FPS claim. Keep historical evidence immutable; targeted runtime smoke after orchestration change, then exact independent QA.


## 38. C8.1b RH-A 02.4k Orchestration Fix — 06.12.2026

- Exact 02.4j predecessor ZIP SHA-256 `57d57f020e2d4e7a31d4f9ce39dfea33df8d6a36665751facbe2c62f5aac9d67`, internal SHA256SUMS verified. Preparation HEAD `2db789b8d6bd3e0dc88bc508b442c1f87d1272ab`. Developer-only external Runner changes.
- R07: unified aborted/incomplete CSV acceptance gate; no partial diagnostic acceptance mode added. R11: authoritative Godot log plus matching secondary-stream copies or ordered subsets, reject contradictions; enforce scenario=6, interactive row mode, exact boolean backend, seven ordered APPLIED/CONFIG revisions, nondecreasing CSV revision/count ending at 7, EXPLORATORY completion and exact rows in PASS marker. Initial log/CSV config and existing sidecar analysis checked. R12: unified benchmark completion gate for Extended/restored/performance/natural endurance/density; independently expected rows, exact CONFIG/PREFILL/READY/PASS order, target/actual population and READY warm_seconds, CSV consistency. Density markers tested with synthetic fixtures and pinned producer grammar; actual density replay not performed. R13: shared ANSI/error/crash signature analysis, exact negative setup/lifecycle error allowlists, no raw evidence normalization. R16: actual unittest discovery/execution JSON terminal record, pinned counts, reject missing/duplicate/nonterminal/wrong count/skipped/failed/timeout; preserve stdout/stderr/process record on timeout. Complete S05/S06/S09 remain open.
- All eight suites through Runner run_offline_tests: 91/91 PASS (12+10+6+16+26+5+8+8), discovered=executed=91, failed=skipped=0. Verified again after fresh extraction of final ZIP. New eight cases include actual child-process skipped test and restored success; timeout partial streams tested via injected TimeoutExpired, not full runtime timeout. Historical R02 081220, Extended 064454, Full 065916 replay: 69 CSV/282 rows/111 process records, 12 expected setup rejections, both Interactive backends across all three, 12 long summaries match; Full lifecycle positive/negative/restored and historical trace logs revalidated; AB/DC PASS, AD/BC FAIL, all 6 frozen controls exact. Historical textual offline test logs checked only against recorded counts; no retroactive machine R16 proof. RES-014 and exact 2.4h legacy NOT RUN.
- New kit `C8.1b-RH-A-DRAFT-02-4k-ORCHESTRATION-FIX.zip`, 4,928,724 B, SHA-256 `35ed80c0780a72448f2d1b1761217cf558ab0897f7e3444e8c4199ebc27f80ff`, CRC PASS, SHA256SUMS 124/124, manifest 123/123, fresh verify_kit PASS. Incremental external Python patch `diff/RH-A-R07-R11-R12-R13-R16.patch`, 42,353 B, SHA-256 `4b5b5f6deddd86b62fbbb1cab85298dec837821154dcc3e8b26c3f3827c0d32f`: git apply --check and apply on exact 02.4j, all nine changed Python files byte-exact. Handoff `HANDOFF-DRAFT-02-4K-RH-A-RU.md`, test JSON/stdout/stderr/process records and replay script/logs included. Twelve protected files (game patch, reference, probes, baseline contents, PowerShell wrapper) byte-identical; production/C++/DLL/resource/scene change NONE. Archive generated in chat; Drive upload not performed, no Drive ID or remote readback claimed (previous ambiguous path remains unresolved).
- Status: Developer offline PASS for R07/R11–R13/R16, fresh Windows/Godot NOT RUN; targeted exact 02.4k Extended followed by one-minute-per-profile endurance-density-smoke required because orchestration changed. Expected statuses PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY and PASS_HIGH_DENSITY_SMOKE_ONLY; no Full or five-minute endurance rerun required solely for this patch. Next stage R10 after targeted smoke, then R14/R15/R17/R18 and infrastructure. R05 deferred RH-B, DEBT-QA-003 OPEN, strict parity unchanged, independent QA / integration / final acceptance pending; R10/R14/S08 remain Performance blockers; no Release/Performance claims.


## 39. C8.1b RH-A 02.4k runtime verification and 02.4l R10 identity gate — 06.12.2026

- Owner Extended evidence 085953: 215787 B, SHA-256 `30699c804f4156b3dcafd93920701849338e9c49f09e81c408f1158343ecf0d2`, CRC PASS, 182/182 checksums, 23 positive CSV/94 rows, 39 process records (35 exit 0 + 4 expected exit 2). `PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY`; both Interactive and all four 30-second Long Fight profiles independently replayed.
- Owner High-Density Smoke 085907: 165583 B, SHA-256 `f6aef8fe7d8449c02ecdd8438d02baae83e074cc25eb00be08bab79293e6e271`, CRC PASS, 77/77 checksums, four CSV/24 rows, 16 successful processes. `PASS_HIGH_DENSITY_SMOKE_ONLY`; actual exact 1000 alive across windows, zero deaths, 3600/3600/3600/3601 tick samples, report rebuilt byte-equivalent in numeric values. Both reports match exact 02.4k kit inventory 124/124, each 91/91 machine-reported executed tests verified against process records and stream hashes, no timeout. Base/candidate source inventories 255 each, only approved stress file differs, DLL hashes pinned. Godot 4.6.3.stable.steam.7d41c59c4, DEBUG. Developer verification, not independent QA; no new Full, Release, Endurance or Performance proof. Stage 3 targeted smoke satisfied.
- R10 new external Runner revision `DRAFT-02.4l-RH-A-IDENTITY-GATE`: typed complete identity contract with separate trusted caller input, exact engine/build and runtime renderer/GPU header, runtime CONFIG cross-check, SHA binding to summary/sidecar/log bytes, base/source/engine/DLL hashes, OS/CPU/GPU/renderer/driver/window/mode/VSync/suite/pool/workload/seed/backend. Missing/incompatible identity blocks comparison; arbitrary CSV identity fields cannot grant trust. Legacy single-run analysis explicitly diagnostic only. Compatible synthetic bound pair still yields MEASURED_NOT_A_PASS_FAIL_THRESHOLD; no threshold added. Integrity binding assumes trusted caller, not authentication of arbitrary external JSON.
- **R10 partial end-to-end / S08 dependency:** actual independent per-process CPU/driver/window/VSync collection and live trusted identity integration are NOT implemented; no inferred telemetry. Until S08, Runner intentionally blocks performance and all after offline gate, before Godot, with BLOCKED_ENVIRONMENT_IDENTITY exit 2; CLI comparison without trusted bindings also blocks. Prior measurement routine retained dormant for S08 integration. Other suites unchanged. No new Godot execution, no need to repeat Extended/Density solely for this offline gate. S08 must supply actual trusted telemetry and integrate positive/negative/restored smoke; R10 remains Performance blocker until then.
- Offline Runner tests 99/99 PASS (91 previous + 8 new), 0 failed/skipped. R10 tests cover missing/typed fields, CPU/engine/renderer/DLL/pool/seed/workload and other mismatches, log header conflict, byte binding mutation, compatible pair and restored acceptance; live no-collector gate blocked. Current 02.4k evidence replay with new code: 27 CSV / 118 windows, unchanged numeric results apart from explicit diagnostic label. Historical Full/RES-014 not newly replayed in 02.4l. Game patch, reference, probes, baseline and wrapper byte-exact to 02.4k; no production files changed.
- New kit `C8.1b-RH-A-DRAFT-02-4l-IDENTITY-GATE.zip`, 4951935 B, SHA-256 `1d059ed028a84493ff66d8d7990db6ba99af4d2bbb44647ac181b7cc51e486b0`; CRC PASS, SHA256SUMS 157/157, manifest 156/156. Incremental patch `diff/RH-A-R10-IDENTITY-GATE.patch`, SHA-256 `512ff241d152bc9d612996463f8dc8e54f782e30eb4d27aff701b5eca5a30b42`; git apply --check and apply PASS, all six changed Python files byte-exact. Handoff and machine-test logs included. Local chat artifacts only; Drive registration not performed (previous ambiguous path unresolved).
- Next R14/R15/R17/R18, then infrastructure S01–S09 (S08 live identity required to finish R10). R05 deferred RH-B, DEBT-QA-003 OPEN, strict parity unchanged, independent QA / integration / final acceptance pending. C8.1b remains OPEN.


## 40. C8.1b RH-A 02.4m Evidence Contracts — 06.12.2026

- Exact 02.4l predecessor SHA-256 `1d059ed028a84493ff66d8d7990db6ba99af4d2bbb44647ac181b7cc51e486b0`; 157/157 input checksums verified. Developer external Runner only. Base `bbe494e7ba127b560aba87d233551e53f1ab78de`. QA residual R14/R15/R17/R18 reread in QA-C8.1b-RH-A-001.
- R14: new `profile_contract.py` validates independently requested ON/OFF/backend, exact header/config/basis, complete 13 mean/P99 metric pairs, unique columns, finite/nonnegative applicable cells, OFF and genuinely inapplicable GDScript core/bridge empty, native detail required for Native ON, positive frames/tick_frames and ticks<=frames, nonzero core/act/shots coverage; pinned Interactive revision 6 ON, others OFF. Gate in functional Extended/restored/Interactive/shared benchmark and trusted overhead comparison. Actual per-metric denominators not emitted by frozen producer, explicitly UNVERIFIED; cannot certify independent sample counts or profiling accuracy. R14 scoped validation PASS, end-to-end Performance remains blocked.
- R15: finite position vector grammar, strict decimal event/shot array grammar and sequence, count/hash presence, signed-int64 event tuple codes/arguments, exact raw event SHA-256 (little endian) for first 160 steps, raw shot 6-tuples finite, unique IDs, integer owner/ID, nonnegative age/travel and registered count<=total sh. `sh` includes possible node-based projectiles. Godot str(PackedFloat64Array) is lossy (naive text parse/pack differs on all 960 raw shot hashes of the six frozen controls); binary shstate/other non-emitted hashes and post-160 raw payload cannot be independently recomputed. No normalization/tolerance. Structurally invalid equal traces BLOCKED exit 2, valid unequal bytes FAIL exit 1, one-byte and CRLF mutations FAIL. R15 scoped validation PASS; limitations documented, no producer change.
- R17: strict JSON integer counters in summarize_long_fight, spec and density builder; reject floats (including integral-valued float), bool, strings and negative counts. R18: shared typed homogeneous backend contract in analyze_csv, validate_stress and validate_extended; native_core exact bool, active_native exact two matching booleans; reject numeric/mixed/unknown tuples and sidecar mismatches. Trusted identity binding retains typed manifest/CSV consistency. No change to R10 live collector dependency.
- All ten offline suites via Runner run_offline_tests: 107/107 executed/discovered (99 prior + 8 new), 0 skipped/failed. Existing synthetic profile fixtures expanded to full contract, mutation helpers retain metadata headers; raw event-order mutation with stale digest now rejected structurally, structurally valid byte mutations still FAIL. Original evidence SHA/CRC/internal inventory checked for 081220, 085907, 085953, 064454, 065916 (853 internal checksums total): 96 CSV / 400 windows / 80 profile-enabled windows replay PASS; all long summaries and density numeric reports preserved. Historical Full AB/DC PASS, AD/BC FAIL, all 6 frozen controls byte-exact. No new Godot execution, RES-014 and exact 2.4h legacy not replayed in this revision.
- New package `C8.1b-RH-A-DRAFT-02-4m-EVIDENCE-CONTRACTS.zip`, 4,995,871 B, SHA-256 `b0dc70ac22866256b0f0f8b31926206837ec658ab57f7b2f3bda8c339f343b54`; CRC PASS, SHA256SUMS 194/194, manifest 193/193, fresh extraction verify_kit PASS. Incremental patch `diff/RH-A-R14-R15-R17-R18.patch`, 44,522 B, SHA-256 `1fe1781b2d0e2334a3e40467b62da02168f07d99b1d74d0954ddb148afb5ecea`; git apply --check and apply on exact 02.4l PASS, all 12 changed Python files byte-exact. Handoff and machine-test logs + replay script included. 12 protected payload files (game patch/reference/probes/baseline/wrapper) byte-exact; no production/C++/DLL/resource/scene change. Generated chat artifacts only; Drive registration not performed (previous ambiguous path unresolved).
- Next stage S01–S09 infrastructure; S08 trusted per-process collector required to finish R10 and unblock performance/all. R14 per-metric sample-count and R15 lossy/raw hash limitations must remain explicit; any producer change requires separate authorization. No additional Godot run solely for these offline gates; targeted real smoke after infrastructure changes. R05 deferred RH-B, DEBT-QA-003 OPEN, strict parity unchanged, no Release/Performance or 60 FPS claim. Independent QA, integration and final acceptance pending; C8.1b remains OPEN.


## 41. C8.1b RH-A 02.4n S01–S04 Boundaries — 06.12.2026

- Owner explicitly narrowed current infrastructure package to S01–S04 first; S05–S09 excluded. Exact 02.4m predecessor SHA-256 `b0dc70ac22866256b0f0f8b31926206837ec658ab57f7b2f3bda8c339f343b54`, CRC and 194/194 hashes verified; isolated fresh extraction. QA-C8.1b-RUNNER-AUDIT-001 §5, QA-C8.1b-RH-A-001 and approved plan checked against frozen producer. Base `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- S01 explicit `continuous_hold_between_windows_verified=false` for applicable density suite contract; exact-population claims limited to recorded physics ticks inside captured measurement windows, not gaps, warmup or entire run. Existing numeric fields unchanged. S02 explicit `warm_applicable=false` for natural Long Fight smoke/endurance, true for density (existing 10 s stabilization); no hidden workload change. S03 documented only: exploratory Interactive, boundary application, unsupported live mode/scenario/backend/seed/output/duration edits, existing backend/seed probe limitations, benchmark_mode+apply can abort rather than restore. No new producer work or live-edit test claimed.
- S04: `tools/cli_preflight.py` integrated before Git/Godot subprocess and work-root creation; positive integer timeout, integer repeats 1..5 for all suites (including nonperformance), finite minutes, unchanged duration contract. Existing repo directory and Godot file required; canonical path checks reject existing work-root, dangling direct symlink, overlapping protected repo/kit/executable and non-directory ancestors. No writes in preflight. Documented frozen producer string-only output alias check, Inspector missing complete finite/upper-bound checks, no race-proof sandbox or full Windows alias/junction guarantee; manual output paths not accepted as reproducible Runner evidence. Existing PowerShell wrapper untouched. S05 early failure evidence, S06 timeout budget, S07 archive/pre-import integrity, S08 runtime identity and S09 executable E2E explicitly NOT addressed here.
- Eleven offline suites via Runner run_offline_tests: 115/115 (107+8), discovered=executed, failed=skipped=0; repeated successfully after fresh extraction, verify_kit PASS. Eight new tests in test_boundaries.py cover S01/S02 metadata and S04 numeric/path preflight positive/negative/restored controls; S03 static documentation, no new runtime. No new legacy replay because unchanged CSV/trace validators and producer. Windows/Godot/PowerShell NOT RUN, Windows-specific junction behavior not retested.
- New kit `C8.1b-RH-A-DRAFT-02-4n-S01-S04-BOUNDARIES.zip`, 5,024,176 B, SHA-256 `cb4240438a0d8ea34b68385bf8a6e272f55f7bba0eb6545812f828858ed0bd64`, CRC PASS, SHA256SUMS 232/232, manifest 231/231. Incremental Python patch `diff/RH-A-S01-S04-BOUNDARIES.patch`, 10,693 B, SHA-256 `c5c377e99fea376804c727f00f0c94cbea340ad13f3d5d8f2e6dbd67e9c29f72`; git apply --check and apply on exact 02.4m, all three Python files byte-exact. Handoff `HANDOFF-DRAFT-02-4N-S01-S04-RU.md`, machine logs in offline-logs/boundaries. All predecessor payload unchanged except run_ab.py, README, changelog, manifest and sums; new files only scope above. Game patch/reference/probes/baseline/wrapper byte-exact; no game/C++/DLL/resource/scene change. Chat artifacts only; no Drive upload attempted in this checkpoint (previous ambiguous path unresolved).
- Status: S01–S04 Developer scoped offline PASS for approved documentation/preflight scope, independent QA pending. Next S05–S07, then S08–S09. No mandatory fresh Godot run solely for this package; targeted runtime after infrastructure changes. R10/Performance/all blocked until S08; R05 deferred RH-B; DEBT-QA-003 OPEN; strict byte parity unchanged. No final RH-A/C8.1b acceptance, release, integration or performance claim.


## 42. C8.1b RH-A 02.4o S05 Failure Evidence — 06.12.2026

- Owner requested S05 only, following scoped S01–S04. Exact predecessor ZIP SHA-256 `cb4240438a0d8ea34b68385bf8a6e272f55f7bba0eb6545812f828858ed0bd64`, CRC and internal hashes verified. S06–S09 excluded. Main preparation HEAD `f4842a237db2d401214b467f36f565162b7fcc2c`.
- Managed run now reserves a safe fresh evidence root and writes run-state before repository/engine/kit preflight; invalid repository with writable disjoint work-root preserves a failure ZIP. Unsafe/unavailable root is not written into; machine-readable C81B_EVIDENCE stderr diagnostic is fallback. Argument-parser failures before managed_run remain argparse stderr/exit 2. Phase checkpoints and primary_error/failure_phase, independent packaging_error and run_exit_code. On pack failure preserve nonzero run verdict/code; a previously successful run becomes BLOCKED_EVIDENCE_UNAVAILABLE/exit 2 with original run_status retained. Partial process evidence writes marked PARTIAL, unavailable archive UNAVAILABLE.
- Git/engine preflight and offline subprocess capture stdout/stderr/process records, including timeout partial streams; direct Godot process logs written separately, timeout kills direct child and bounded wait, cleanup errors separate. Independent stream/record write attempts preserve primary exception. Atomic JSON/SHA writes; atomic ZIP verifies CRC, exact entry set and member SHA-256 plus unchanged source inventory before publication. No claim of guaranteed disk-full writes, crash durability, concurrent adversarial file safety or whole process-tree termination. No Windows-specific test here.
- All twelve suites through run_offline_tests: 123/123 (115+8), discovered=executed, failed=skipped=0, repeated after fresh extraction. New test_failure_evidence.py: actual CLI missing repo, unsafe root/restored safe synthetic run, real Python child timeout via Godot-launch adapter, real preflight child timeout, injected permission and ENOSPC failures, atomic hash mismatch/restored and no sequential overwrite, process-log write and successful-run packaging failure. Actual disk not filled; controlled fault injection. Not S09 end-to-end acceptance. No fresh Windows/Godot/PowerShell or legacy replay; validators/producer unchanged.
- New kit `C8.1b-RH-A-DRAFT-02-4o-S05-FAILURE-EVIDENCE.zip`, 5,065,503 B, SHA-256 `c4261e411c78ed82981d33a7c8599a225219f80cc3d11725a74552013b3950b4`, CRC PASS, SHA256SUMS 273/273, manifest 272/272, fresh verify_kit PASS. Incremental patch `diff/RH-A-S05-FAILURE-EVIDENCE.patch`, 55,743 B, SHA-256 `0cfcfe21b71467d37ca5fe9047bdfe3836b0958502e1391a8afe4290ac1a7417`, git apply --check and apply PASS, all four Python files byte-exact. Handoff `HANDOFF-DRAFT-02-4O-S05-RU.md`; offline machine records included. Predecessor existing payload unchanged except run_ab.py, cli_preflight.py, README, changelog, manifest and checksums; new files only S05 scope. Game patch, reference, probes, baseline, wrapper unchanged. Chat artifacts only; no Drive upload attempted (previous ambiguous path unresolved).
- Status: S05 Developer scoped offline PASS; independent QA pending. Next S06 timeout budget, S07 archive trust, S08 runtime identity and S09 executable E2E; targeted real smoke after remaining infrastructure work. No new runtime solely for S05. R10/Performance/all blocked until S08; R05 deferred RH-B; DEBT-QA-003 OPEN; strict byte parity unchanged. No final RH-A/C8.1b acceptance, release, integration or performance claim.


## 43. C8.1b RH-A 02.4p S06 Timeout Budget — 06.12.2026

- Owner requested S06 only. Exact predecessor 02.4o SHA-256 `c4261e411c78ed82981d33a7c8599a225219f80cc3d11725a74552013b3950b4`, 273/273 input checksums verified. Preparation HEAD `fcee144b71c1e0df2e60a2e33778c6de881c3c2c`. S07–S09 excluded.
- Approved S06 option chosen: explicit preflight rejection, no automatic timeout inflation. New `tools/timeout_budget.py` calculates per-process Long Fight planning budget from pinned suite contract: ceil((game duration + applicable warmup + rows*(max_steps-1)/TPS)/0.5 + 60 + rows*1). 0.5x planning game speed, 60s startup/prefill/exit reserve, 1s per window overhead are developer-selected policy, not measured performance or a completion guarantee; slower simulation/larger overhead still may timeout. Producer wall limits unchanged. Minimum 124s Extended/Full Long Fight smoke; 207s density 1-minute smoke; 691s natural 5-minute / 711s density 5-minute; 3846s natural 30-minute / 3866s density 30-minute. For bundle take max per-profile budget, not sum; default 900s remains valid for 5-minute bundle; 30-minute requires >=3866s, documented example 4000s. Non-Long-Fight process duration not predicted; performance budget NOT_APPLICABLE, all retains independent R10 identity block. Fractional duration contract and R05 untouched.
- Gate before Git/Godot subprocess and input-path lookup; S05 managed failure evidence records timeout_budget, TIMEOUT_BUDGET phase, BLOCKED_TIMEOUT_BUDGET exit 2. Passing budget returns to ordinary PREFLIGHT; direct endurance entry points checked too. Budget in report/metadata, actual timeout_seconds in process records for Godot/offline/preflight. Existing wrapper unchanged; timeout per process, not overall suite.
- All 13 suites via run_offline_tests: 131/131 (123+8), discovered=executed, failed=skipped=0, repeated after fresh extraction. Eight new tests: 5/30min, smoke, min-1/min boundaries, fractional duration, direct entry rejection without benchmark call, actual CLI 900s failure ZIP with zero process records and restored 4000s budget (continues to expected missing-repo FileNotFoundError), real short preflight child timeout metadata. No Windows/Godot/PowerShell execution, no legacy replay; no new runtime/Performance proof.
- New kit `C8.1b-RH-A-DRAFT-02-4p-S06-TIMEOUT-BUDGET.zip`, 5,020,893 B, SHA-256 `16c5d61cad12385a2daf9ed580839b69d35c8b7165dde145a2d108a8adaa38a8`; CRC PASS, SHA256SUMS 317/317, manifest 316/316, fresh verify_kit PASS. Incremental patch `diff/RH-A-S06-TIMEOUT-BUDGET.patch`, 17,539 B, SHA-256 `882cf464f7c2de4150e97203f819b8618f9d27060034836f68b0b992510cd79f`; git apply --check and apply on exact 02.4o PASS, all three Python files byte-exact. Handoff `HANDOFF-DRAFT-02-4P-S06-RU.md`, machine logs included. Existing files changed only run_ab.py, README, changelog, manifest/sums; no removed files; 12 protected payload files byte-identical (game patch/reference/probes/baseline/wrapper). No game/C++/DLL/resource/scene change. Chat artifacts only; no Drive upload attempted, previous ambiguous path unresolved.
- Status: S06 Developer scoped offline PASS; independent QA pending. Next S07 archive trust, then S08 identity and S09 executable E2E; targeted real smoke after remaining infrastructure. No new runtime solely for S06. R10/Performance/all blocked until S08; R05 deferred RH-B; DEBT-QA-003 OPEN; strict byte parity unchanged. No final RH-A/C8.1b acceptance, release, integration or performance claim.


## 44. C8.1b RH-A 02.4q S07 Archive Trust — 06.12.2026

- Owner requested S07 only; S08–S09 excluded. Exact 02.4p predecessor SHA-256 `16c5d61cad12385a2daf9ed580839b69d35c8b7165dde145a2d108a8adaa38a8`; prior 317/317 SHA256SUMS verified. Preparation HEAD `fe66498ec9e33af315e991f5c0131dc1c114a40f`.
- Standalone stdlib verifier supplied separately from ZIP: trusted external SHA-256 required before ZIP metadata/extraction, repeated on same opened stream afterwards; full CRC, fresh nonexistent destination with existing ordinary parent, reject traversal, symlink/special/reparse entries, casefold/NFC and prefix collisions, Windows reserved names/trailing space/dot, exclusive new files. On extraction/manifest failure remove only newly created root. Internal Git archive uses pinned Git-object provenance and same safe extractor, not claimed externally signed. Strict manifest inventory schema v1: exact paths, sizes (int not bool), hashes, duplicate JSON key rejection; SHA256SUMS covers all files except itself, manifest covers payload except manifest/sums. Reject unlisted files/bytecode caches rather than ignore. Runner/test launcher pin verifier source by hash, execute its source then verify all inventory before importing working local modules at CLI entry. Runner offline children and PowerShell wrapper use Python -I -B. Supported workflow: independently obtain and verify external verifier, supply published ZIP digest and extract to fresh location, then run isolated CLI. Self-check is not a signature/authentication. Trusted interpreter and non-adversarial filesystem assumed; no race-proof sandbox, archive resource quotas, Windows-specific 8.3/junction tests or guaranteed process-tree cleanup. Trust failure before import emits BLOCKED_ARCHIVE_TRUST stderr/exit 2; S05 ZIP not promised before trusted modules load.
- Offline 139/139 (131+8), 0 skipped/failed. Full 139 passed during implementation; final source machine records validated for 131 and separately rerun final eight after executor interrupted the combined invocation. New cases cover external SHA, fresh destination, paths, prefix collisions, symlink/CRC, manifest mutation and cleanup, extra files/bytecode, actual altered Python module and stdlib shadowing rejected before executing sentinel, restored CLI help. Fresh final archive independently extracted with standalone verifier and CLI help PASS. No fresh Windows/Godot/PowerShell or legacy replay in S07; no claim all 139 rerun after final ZIP extraction.
- New kit `C8.1b-RH-A-DRAFT-02-4q-S07-ARCHIVE-TRUST.zip`, 5,137,252 B, SHA-256 `4efe52d847ab997106014435fbc3d4febff391c280fbb9a8a095ffd2e489534f`; CRC PASS, SHA256SUMS 364/364, manifest 363/363. Separate `Verify-C8.1b-Archive.py`, SHA-256 `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b` (same bytes as tools/archive_trust.py). Incremental patch `diff/RH-A-S07-ARCHIVE-TRUST.patch`, SHA-256 `ebaa90475685270f8d03f653f31774fc5eeb04d5c708fa8339a2b8ab55ce3345`; git apply --check and apply on exact 02.4p, all six changed/new source/wrapper files byte-exact. Handoff `HANDOFF-DRAFT-02-4Q-S07-RU.md`; machine logs included. Game patch/reference/probes/baseline unchanged; no game/C++/DLL/resource/scene change. Wrapper updated only to isolated launch. Generated chat artifacts only; no Drive upload attempted (previous ambiguous path unresolved).
- Status: S07 Developer scoped offline PASS; independent QA pending. Next S08 runtime identity and S09 executable E2E, targeted Windows/Godot smoke after infrastructure. R10/Performance/all blocked until S08; R05 deferred RH-B, DEBT-QA-003 OPEN; strict byte parity unchanged. No final RH-A/C8.1b acceptance, release, integration or performance claim.


## 45. C8.1b RH-A 02.4r S08 Runtime Identity — 06.12.2026

- Owner requested S08 only; S09 excluded. Exact 02.4q predecessor SHA-256 `4efe52d847ab997106014435fbc3d4febff391c280fbb9a8a095ffd2e489534f`, independently extracted with S07 verifier, 364/364 checksums. Preparation HEAD `93d1a24108be2329a796bc7b61406fc48724fc7c`. Production game patch/reference/probes/baseline/wrapper byte-identical.
- Temporary autoload and override.cfg only inside disposable project copy, restored after each non-headless stress process. Exclusive nonce-scoped user:// directory reservation and cleanup ownership; existing user path or pre-existing probe UID rejected and preserved. Actual runtime user path checked, unique directory contents inventoried before removal. .godot cache isolated from owner checkout, shared within each disposable project. Headless import/parse/lifecycle/parity/Interactive are not instrumented for S08 identity/user-data isolation. No continuous hardware/window stability or adversarial race-proof filesystem claim.
- Runtime probe collects full engine Git commit/version/build/features, OS/CPU/architecture/core count, GPU/vendor/API, renderer/driver, window/mode/VSync, active Horde/Shots backend, class registration. Driver query synchronous before main scene; first capture checks no active measurement span or written rows. Atomic attestation publication and bounded synchronous nonce acknowledgement. Actual Godot startup order and impact require runtime proof. Corrected real 085953 version header (4.6.3-stable (steam) in CSV versus dotted CLI/startup version) and exact GPU device/vendor prefix. Windows Toolhelp live module snapshot, image/DLL path and on-disk hashes, before/after hashes and file stamps. Source read-only/share-read locks during measured process; pinned tracked source inventory independently verified before launch, separate base/candidate digest. No in-memory image hash claim. Exact preflight version grammar, live identity matches independently captured preflight executable SHA. Runtime build mode observed, not hardcoded. VSync must be off.
- R10 integrated: Performance uses real per-process collector and bound identity over runtime attestation, Godot log/config, CSV headers/summary/sidecar, source and loaded DLL observations. Mismatch/missing required identity blocks; no numeric performance threshold or certification. R10/S08 end-to-end remains runtime pending. R14 frozen per-metric denominator limitation unchanged.
- Final offline machine records 150/150 (139 prior + 11 S08), discovered=executed, failed=skipped=0; combined executor interrupted after 139, remaining 11 separately run with same code, all 15 suite records validated. New tests include mocked Windows process/lock APIs, exact runtime header formats, pre-existing path and UID preserved through cleanup, independent prelaunch source mismatch, missing GPU driver / VSync mismatch, native module/backend proof, restored cases and mutation rejection. Fresh final archive verified and 11/11 S08 tests repeated; CLI help PASS. No Windows, Godot/GDScript parsing, PowerShell, fresh Performance or legacy replay in this revision.
- New kit `C8.1b-RH-A-DRAFT-02-4r-S08-RUNTIME-IDENTITY.zip`, 5,215,950 B, SHA-256 `00a8812a5fdfcc280a49b82547bbb4c8472f27f8e6b6f22257882fda707d26f6`; CRC PASS, SHA256SUMS 414/414, manifest 413/413. Incremental patch `diff/RH-A-S08-RUNTIME-IDENTITY.patch`, 107,408 B, SHA-256 `066c9670472b0a6917135a297108fef671b5519b1126cac990baef58f02fd7bd`; git apply --check and apply PASS against exact 02.4q, all resulting Python files byte-exact. Handoff `HANDOFF-DRAFT-02-4R-S08-RU.md`, test machine logs included. Separate S07 verifier unchanged SHA `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b`. No Drive registration attempted; earlier ambiguous path unresolved.
- Owner runtime next: exact 02.4r verified fresh extraction, Extended only; require `PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY` plus `VERIFIED_PER_MEASURED_PROCESS` and inspect actual process identity evidence before one-repeat Performance (Native and GDScript off/on pairs). Stop on failure, preserve ZIP. No Full/5-minute Endurance solely for this step. S08 Developer scoped offline PASS; runtime and independent QA pending; S09 next, final regression afterwards. R05 deferred RH-B, DEBT-QA-003 OPEN, strict parity unchanged. No final RH-A/C8.1b acceptance, Release, integration, or 60 FPS claim.


## 46. C8.1b RH-A 02.4r1 S08 Windows archive-test portability hotfix — 06.12.2026

- Owner attached exact failure evidence `C8.1b-draft02-evidence(20261206-141836).zip`, 39,985 B, SHA-256 `4bdab78b76fb51da5cca47100d0aeb5b8da6e6e5ac47bda154d38070cf539ffb`; CRC PASS. Failure manifest: suite extended, phase OFFLINE_TESTS, primary `test_archive_trust.py: offline self-test failed`, no Git/Godot process launched. Thirteen prior modules passed 131/131; archive trust 7/8 failed only `test_path_traversal_and_aliases`, case `x\\y`; final runtime identity module (11 tests) was not reached.
- Root cause is test-fixture portability, not a production verifier bypass: Windows `zipfile.ZipFile.writestr(str_name,...)` normalizes backslash as `os.sep` before serialization, so test emitted `x/y`. Production `tools/archive_trust.py` unchanged. Corrected fixture constructs `ZipInfo('placeholder')`, sets `.filename` to raw `x\\y` after construction, writes the raw ZIP member, and asserts reopened `orig_filename` equals malicious input before `safe_extract_zip`. Existing production rejection remains: Windows raw/normalized mismatch; POSIX `rel_parts` rejects backslash. No weakening or modification of S07 security checks.
- Revision advanced to `DRAFT-02.4r1-RH-A-S08-WINDOWS-ARCHIVE-TEST-FIX` in manifest, `run_ab.py`, and `execute_tests.py`. Exact 02.4r predecessor ZIP SHA `00a8812a5fdfcc280a49b82547bbb4c8472f27f8e6b6f22257882fda707d26f6`. Targeted post-fix tests: archive trust 8/8 PASS and runtime identity 11/11 PASS. Together with 131/131 modules from owner Windows evidence, 150/150 aggregate split validation is covered; this is explicitly NOT one uninterrupted Windows 150-test run. Fresh final archive extraction via unchanged S07 verifier PASS; pre-import `run_ab.py --help` PASS; fresh-extraction archive trust 8/8 and runtime identity 11/11 PASS. Owner Windows full rerun remains required.
- New kit `C8.1b-RH-A-DRAFT-02-4r1-S08-WINDOWS-ARCHIVE-TEST-FIX.zip`, 5,155,165 B, SHA-256 `cb071a29e42be57608b70a0a0b91cc880eefbd2ad428f5bf323cb9e7b83dce68`; ZIP CRC PASS, 433/433 SHA256SUMS entries, 432/432 manifest payload entries, 434 ZIP members. Separate S07 verifier unchanged SHA `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b`. Incremental patch `diff/RH-A-S08-WINDOWS-ARCHIVE-TEST-FIX.patch`, 3,283 B, SHA-256 `a41b2894ca1a4174a2e1e37c7b2fae968f0bbfdf3f7b34498683af1c738d7053`; changes only test fixture and runner revision pins. Production archive verifier, S08 runtime probe, gameplay patch/reference/probes/baseline/wrapper byte-identical to 02.4r. Handoff `HANDOFF-DRAFT-02-4R1-S08-WINDOWS-PORTABILITY-RU.md`; targeted machine logs in `offline-logs/windows-portability-fix/`. No Drive upload attempted.
- **Next owner action:** verify S07 script SHA and new ZIP SHA, extract to a fresh destination, rerun exact Windows/Godot Extended command from 02.4r1 handoff. Require `PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY` and `runtime_identity.status=VERIFIED_PER_MEASURED_PROCESS`; inspect each non-headless process identity and native loaded DLL proof. Do not run Performance until this evidence is reviewed. S08/R10 runtime remains pending; S09 next; independent QA, integration and final acceptance remain open. R05 deferred RH-B; DEBT-QA-003 OPEN; strict parity unchanged. No Release, Performance, or 60 FPS claim.


## 47. C8.1b RH-A 02.4r1 Windows partial runtime / continuity checkpoint — 06.12.2026

- Owner supplied `C8.1b-draft02-evidence(20261206-151343).zip`, 255046 B, SHA-256 `7c3921e0c20915e7825ab1df44b7c3dabfc087a7ba8c5829881407020e863250`, matching console path 20261206-180500-908. CRC PASS, 167/167 SHA256SUMS, exact 168 ZIP entries. Kit 433/433 hashes match exact 02.4r1 ZIP `cb071a29e42be57608b70a0a0b91cc880eefbd2ad428f5bf323cb9e7b83dce68`. All 15 offline suite stream hashes checked, 150/150 discovered/executed, 0 failed/skipped. Windows archive-trust portability fix confirmed. 36 process records: 34 exit 0, 2 expected exit 2, no timeout. Of 17 Godot processes: four import/parse, eleven positive launches, two expected negative setups. 11 CSV/32 rows; first ten CSV/28 rows passed recorded gates. Initial base/candidate tracked inventory 255/255 differs only approved stress script, reference byte-exact. Owner dirty working tree not exported as candidate. Final suite-wide source recheck not reached.
- Extended verdict **BLOCKED_OR_FAILED**, exit 2, phase GODOT_RUNTIME. `csv/death-current-native.csv` fourth row `death/deaths=20`: frames=24, tick_frames=13, window_ticks=72, active_max_steps=1, TPS=60, steps_per_frame=3.000, wall_s=1.185, game_s=1.200, frame_max_ms=903.576, deaths=kills=20, enemies=4, window_complete=1. Godot exit 0, STRESS_RESULT PASS rows=4, stderr empty; `validate_extended.py:84` rejects 72>13*1. Exact validator replay on current bytes reproduces ValueError invalid physics coverage; historical positive 081220 and 085953 death-current-native CSV PASS 4 rows each, 13 ticks/13 tick_frames/cap1 in final window. No proof whether render stall, Godot step behavior, producer frame boundary, system load or S08 startup/cache effects caused discrepancy. Do not weaken pinned gate, alter raw evidence or infer gameplay regression. No new patch in this checkpoint. Death custom-weighted, Low FPS, Long Fight, Interactive and remaining negative cases not run.
- S08 partial real Windows proof: 11 RUNTIME_IDENTITY_CAPTURED JSON records, 11 distinct user tokens, recorded isolated user/data cache and source locks 259/process, live module path and disk hash matching candidate DLL `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e`. All observed Godot 4.6.3.stable.steam.7d41c59c4 editor-debug, exe SHA `9e6d7adfc840d96a0f5e009066c6515fe3456bf07be85c634ee8df06e396c9aa`, mobile/D3D12, RTX 4060, driver 32.0.16.1088, 1280x720, VSync off. Fallback active_native false/false even with extension loaded. 13 user-data manifest records including expected negative setups. Non-Performance trusted_identity null, aggregate VERIFIED_PER_MEASURED_PROCESS absent, mode PENDING_PER_PROCESS_RUNTIME_IDENTITY. S08/R10 end-to-end remains pending; no fresh Performance, Release, or acceptance claim.
- Owner requested preservation and new-chat handoff. Continuity archive `RH-A-S08-02.4r1-CONTINUITY-20261206.zip`, 45415423 B, SHA-256 `d14ba95a3b768c965e034aa2b65cfc62c9aba0081b46c37f25764b35e87c9cb1`, CRC PASS, 16/16 payload checksums. Contains exact 02.4r1/02.4q/02.4k, prior QA handoff, five runtime evidence ZIPs, verifier, S08 patches, previous handoffs, detailed assessment and new-chat prompt. Preserved original evidence bytes. Saved successfully to personal Library /Beardnhorde/RH-A-Handoffs, archive libfile_adc3537869bc8191a13645fea4cb8880, prompt libfile_e85d2e451378819180dda2b668ea4635. Canonical Drive Handoffs folder metadata confirmed; attempted evidence upload returned ambiguous_google_drive_path, no Drive registration claimed, no rename/permission changes.
- Next: diagnose coverage discrepancy on exact evidence and source, preserve fail-closed gate. If necessary isolate a targeted diagnostic/control run with producer-change authorization separate; no blind tolerance increase or repeated Full/Endurance. Complete valid Extended and aggregate S08 proof before Performance one-repeat OFF/ON per backend, then S09 executable E2E and final regression/independent QA. R05 deferred RH-B, DEBT-QA-003 OPEN, strict historical Full FAIL_STRICT, R14/R15 frozen producer limitations unchanged. C8.1b/RH-A OPEN; no production changes or integration.


## 48. C8.1b RH-A 02.4r1 S08 frame-boundary diagnosis / DIAG-A — 06.12.2026

- Bootstrap: canonical HEAD `ef58f5588a67ccd98d442ae6566df463b1d1fd5f`; compare base `bbe494e7ba127b560aba87d233551e53f1ab78de` = 235 ahead/0 behind, 28 documentation/administration paths only. Canonical entrypoint v2.2, role/rules/tasks/resources/continuity, Developer STATE and both QA reports consulted. Continuity ZIP SHA `d14ba95a3b768c965e034aa2b65cfc62c9aba0081b46c37f25764b35e87c9cb1`, 16/16, exact kit 433/433, recursive CRC and all available nested SHA256SUMS PASS. QA handoff container has no own SHA list; whole bytes pinned by outer archive and nested lists verified.
- Exact offline replay of unchanged validator with pinned death/current/native seed7 crowd24 deaths10,20 after12 warm1 measure2 wall60: 081220 PASS 4 rows (13 ticks/13 tick_frames), 085953 PASS 4 rows (13/13), 151343 rejected at line84 `invalid physics coverage` (72/13, 24 frames, cap1, 1.185s wall, 903.576ms max). All three Godot exits 0; none use --fixed-fps. Rejection preserved, no evidence edits. Frozen stress source identical in 02.4k/q/r1 SHA `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`; 02.4q/r1 validator identical SHA `3925f02cc2eb316a473fb4877871bbef90b9f1dc4615d56224e9438c81045042`.
- Static accounting defect localized: frozen producer counts completed physics signals but closes window frames at RenderingServer.frame_post_draw, so one render interval can accumulate multiple main-loop iterations. Exact Godot source commit 7d41c59c4 main/main.cpp lines 4855–4861 clamps physics steps per iteration; lines 4982–4998 conditionally draw; 5020–5026 increments process frames independently of draw. Windows display server can skip drawing when windows minimized; no claim owner's window was minimized. 72–13=59 excess ticks relative to one per counted tick_frame, 72 ticks/1.185s ≈60.76 ticks/s. Historical root trigger (skipped/delayed draw, window/system state, indirect S08/cache influence or other cause) is not proven. Pure long blocking main-loop frame alone cannot explain this ratio with constant cap and one post_draw per iteration. S08 generated overlay synchronous query/ACK occurs before any measured span, no ongoing process callbacks or cap modifications after ACK; cannot exclude indirect effects. Validator remains fail-closed. No producer change authorized or made.
- New standalone diagnostic-only package `RH-A-S08-02.4r1-FRAME-BOUNDARY-DIAG-A.zip`, 21081 B SHA-256 `4ce0259144eb111d88f2cbe32fd4a75d2e02bc6c5504ee234615bbb8c508ec41`; CRC, 13/13 internal SHA256SUMS, fresh-extraction replay and synthetic tests PASS. Contains Russian handoff, exact replay, isolated mini Godot project, analyzer, owner launcher, offline logs. Offline exact replay 3/3 expected (2 accepted/1 rejected), unchanged Extended test module 10/10 PASS, new diagnostic analyzer/pack tests 7/7 PASS, compile PASS, unsupported Linux failure-path exit2 with CRC-valid evidence. Windows/Godot and GDScript parser NOT RUN. Probe uses exact Steam executable SHA, mobile/D3D12, TPS60 cap1; baseline / 900ms main-thread stall / 900ms disabled render loop / restored, tracks engine process/physics/draw IDs and separate draw intervals. Mechanism observation only; not historical trigger, not Extended, not S08 aggregate or Performance proof. No new Runner revision, no C++/DLL/Main.tscn/gameplay/frozen producer/validator changes.
- Preservation: exact package and handoff uploaded to personal Library /Beardnhorde/RH-A-Handoffs; package libfile_a4bfc2f4045081918de544ab2cae3465, handoff libfile_ec09ad432b3481918449e223b5f03a92. Canonical Drive registration NOT DONE (no verified compatible upload URI for exact snapshot in this session); no changes to coordination or QA files.
- Next: owner runs standalone diagnostic from extracted package with `py -3 -I -B .\\run_probe.py --godot $Godot --output $Run`, sends evidence ZIP/SHA even on failure. If needed, targeted actual death current/native with separate passive per-iteration observer and S08 ON/OFF, no producer edits. Proposed debug producer scope only after owner authorization: distinguish logical process iterations and render boundaries, fail closed with explicit draw-coverage diagnostic rather than weaken physics cap or alter existing timing denominators. If transient external trigger established, clean Extended 02.4r1 remains an alternative. S08/R10 aggregate pending; one-repeat Performance OFF/ON each backend only after valid Extended; S09, final regression and independent QA pending. R05 deferred RH-B, DEBT-QA-003 OPEN, strict historical Full FAIL_STRICT; R14/R15 frozen limitations unchanged. No final acceptance, Release, integration or 60 FPS claim.


## 49. C8.1b RH-A S08 DIAG-A Windows mechanism observed — 06.12.2026

- Owner provided exact `RH-A-S08-frame-boundary-evidence.zip`, 11466 B, SHA-256 `782f43c933fa8cc6f58a90459cfe0ee0f989085b2ba51094919d80546c8a7268`. ZIP CRC PASS, 11 entries / 10/10 payload sums and exact inventory. DIAG-A kit SHA-256 matches §48; probe.gd and probe.tscn byte-identical to kit; project.godot exactly matches expected token substitution and Windows CRLF. Original archived bytes unchanged. Archived Godot executable SHA before/after matches pinned 9e6d7adfc840d96a0f5e009066c6515fe3456bf07be85c634ee8df06e396c9aa; version 4.6.3.stable.steam.7d41c59c4, runtime full hash 7d41c59c457bd5a245092b4e7eb2d833e3b3f8c3, Mobile/D3D12, RTX 4060, VSync off, 1280x720, max FPS120. Godot exit0, stderr and version stderr empty, terminal marker DIAG_END code=0 events=809. No fresh executable inspection by Developer; archived identity only.
- Exact kit analyzer independently replayed on unchanged events.csv; result equals archived trace in every field. Independent grouping confirms 147 physics signals / 147 distinct process IDs with physics, max 1 per process ID, constant cap1/TPS60, window mode0. Baseline 71 complete draw intervals, restored 70, max1 physics step/interval in both. Main-thread stall duration 900125us, same process and physics IDs at stall start/end, enclosing draw interval 908630us, 1 tick/1 process signal. Render disabled 908235us: 54 physics, 109 process signals, 0 post_draw. Enclosing draw interval 916615us contains 55 ticks and 110 process signals. Status `MECHANISM_OBSERVED_DIAGNOSTIC_ONLY` confirmed on real Windows/Godot, not synthetic. This demonstrates that draw-derived tick_frames is not a valid general upper bound for physics steps under a per-main-loop cap.
- Historical 151343 trigger remains UNKNOWN (no continuous historical process/draw/window trace); no claim S08 overlay/cache caused it, no gameplay regression or cap violation proven. 151343 remains BLOCKED_OR_FAILED; no retroactive reclassification or relaxed tolerance. Extended/S08 aggregate and Performance pending. New evidence is standalone mechanism validation, not a game candidate/benchmark or RH-A acceptance.
- Exact evidence saved to personal Library /Beardnhorde/RH-A-Handoffs, libfile_eb28cd0d47d4819198580dadfbe4ee96. Canonical Drive registration NOT DONE. Only Developer STATE written; no QA/coordination/game changes.
- Developer proposes separately authorized narrow debug producer amendment: preserve draw-based timing fields/denominators and add explicit per-main-loop physics coverage (process ID grouping, cap observations and draw-gap diagnostic); keep incomplete rendered coverage fail-closed, distinguish actual cap violation from draw gap, add positive/controlled-negative/restored and historical replay tests. No gameplay, C++, DLL, Main.tscn, strict trace or R05/R14/R15 scope expansion. Do not repair by blindly raising tolerance, silently accepting missing-draw windows, or modifying old evidence. Owner authorization required before frozen producer edits. If historical trigger investigation is required, next targeted death/current/native passive observer S08 ON/OFF with matched cache policy, without producer edits. After amendment/clean evidence, valid Extended + aggregate S08 identity, one-repeat Performance OFF/ON per backend, S09 E2E, final regression and independent QA. No repeat Full/5-minute Endurance solely for this issue. RH-A/C8.1b OPEN, R05 deferred RH-B, DEBT-QA-003 OPEN, strict historical Full FAIL_STRICT; no Release/integration/60 FPS claim.


## 50. C8.1b RH-A 02.4r2 — owner-approved Physics Frame Accounting — 06.12.2026

- Owner explicitly authorized narrow frozen `scripts/debug/stress_test.gd` amendment per §49, no relaxed validator or gameplay change. HEAD at preparation `14d656ff9ad62ce2cc0f1d23f3c418f6d4d975cb`, game/base `bbe494e7ba127b560aba87d233551e53f1ab78de`. Exact 02.4r1 ZIP SHA-256 `cb071a29e42be57608b70a0a0b91cc880eefbd2ad428f5bf323cb9e7b83dce68`, CRC / 433/433 hashes checked. DIAG-A §49 remains mechanism proof only; historical 151343 trigger UNKNOWN, previous BLOCKED_OR_FAILED unchanged.
- Producer schema1: separate SceneTree process-frame callbacks and physics-frame grouping by Engine.get_process_frames(), completed non-paused edge ticks, observed cap min/max, max physics steps per iteration, violation/boundary counters and zero/multiple-process-callback draw-gap intervals. Original render-based frames/tick_frames/window_ticks, scenario duration/load and all timing/profiling denominators unchanged. Benchmark closes invalid with explicit PHYSICS_CAP_VIOLATION, PHYSICS_CAP_CHANGED, PHYSICS_ACCOUNTING_INCOMPLETE or DRAW_COVERAGE_INCOMPLETE, preserves original abort note, window_complete=0, INVALID/exit2. External frame_accounting.py/validate_extended.py/validate_stress.py check independent counters, preserve old pinned cap and all other gates; current run_ab requires schema1 (including at benchmark contract before generic abort gate); missing schema cannot downgrade a fresh measurement. Historical explicit replay uses old strict contract without inventing fields. No automatic retry or acceptance of gap, no new game file other than approved debug patch; no C++/DLL/Main.tscn/gameplay changes. Same S08 collector, S07 verifier, strict trace comparator, profile contract, probes, wrapper and all six frozen traces verified byte-identical.
- Full candidate source SHA-256 `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`, blob `47c138421395afbf80e6a900e076110a40e2bf89`. Full game patch 56140 B SHA-256 `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`; reverse old patch reconstructs exact base blob bb498b066460372f720a61d1509d71d62459d6b9, new apply --check/apply/reverse-check PASS, reference byte-exact. Incremental diff `diff/RH-A-S08-PHYSICS-FRAME-ACCOUNTING.patch`, 71285 B, SHA-256 `a7acd757100e5e6b5a7cfc6446fe6f7787f5b2658caa15c6892b7375d2f58522`, reverse/apply verified exact 12 source/fixture files (whitespace warning for nested patch text only, byte-exact output).
- 161/161 offline Python tests discovered/executed, 0 failed/skipped (16 modules, 150 prior + 11 new), final fresh-extraction targeted repeats 11 frame-accounting + 11 runtime-identity + 8 archive-trust PASS; CLI help PASS. New synthetic positive all five scenarios, cap2, gap with/without physics excess, actual cap violation in synthetic row, changed cap, missing/malformed counter, downgrade, abort and restored controls. Exact raw legacy CSV extracts with verified parent ZIP SHA/CRC/internal checksums: 081220 PASS, 085953 PASS, 151343 FAIL invalid physics coverage. No evidence rewrites. All machine streams included. GDScript parser, Windows/Godot execution of 02.4r2 and actual controlled render-off negative/restored of new producer NOT RUN; prior DIAG-A is not proof of changed code. Extra debug callback bookkeeping may affect timing; don't compare absolute timing across revisions as equivalent. In absence of post_draw indefinitely external process timeout remains. Coverage is callback observations, not continuous monitor.
- New kit `C8.1b-RH-A-DRAFT-02-4r2-S08-PHYSICS-FRAME-ACCOUNTING.zip`, 5209022 B SHA-256 `22c3b39630fc00ea88a6ce02d9595b4cdbbefcb079f4e136c030f09b03eef3db`, CRC PASS, 475 entries, 474/474 SHA256SUMS, 473/473 manifest inventory. Independently trusted unchanged S07 verifier SHA-256 `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b` verified fresh extraction. Russian handoff `HANDOFF-DRAFT-02-4R2-S08-RU.md`. Both files saved in personal Library /Beardnhorde/RH-A-Handoffs; package libfile_da0c94ac6a2081918583896b6fc1112d and handoff libfile_27406c1259a8819193a09ea8f98eedd5. Canonical Drive registration NOT DONE (previous ambiguous path unresolved; no new upload attempted).
- Next owner action: verify S07/kit SHA, fresh extraction, exact `--suite extended` on Windows, send evidence ZIP on either outcome. Require PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY, runtime_identity.status=VERIFIED_PER_MEASURED_PROCESS, current benchmark schema1/counters and 161/161 offline; if gap recurs preserve failure and consider targeted external passive observer S08 ON/OFF with matched cache, no blind retry or threshold change. If needed, separately authorize controlled runtime negative/restored injection in disposable candidate. After valid Extended and review, one-repeat Performance OFF/ON each backend, S09 executable E2E, final regression and independent QA. R05 deferred RH-B, DEBT-QA-003 OPEN, strict historical Full FAIL_STRICT; R14/R15 frozen limitations unchanged. No repeated Full/5-minute Endurance solely for this fix, no Release/integration/acceptance/60 FPS claim. RH-A/C8.1b OPEN.


## 51. C8.1b RH-A 02.4r2 — Windows Extended / S08 aggregate PASS — 06.12.2026

- Owner supplied `C8.1b-draft02-evidence(20261206-160823).zip`, 446451 B, SHA-256 `caaf5907718b4b0a06852990049dacd21b74761fb9f1f4ce12c773dffa8fc243`, recorded work root 02.4r2-Extended-20261206-185651-705. CRC PASS, 266 entries / exact 265/265 internal SHA256SUMS. All 474 recorded kit hashes match exact 02.4r2 ZIP SHA `22c3b39630fc00ea88a6ce02d9595b4cdbbefcb079f4e136c030f09b03eef3db`, patch bytes exact. All 16 offline module markers and stdout/stderr hashes independently replayed: 161/161, zero failures/skips. Report/run-state PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY, FINAL_VALIDATION, exit0; 55 checks = 50 PASS + 4 EXPECTED_FAIL_CLEAN + 1 PASS_BYTE_EXACT. 51 process records: 47 exit0, 4 expected exit2, zero timeouts; 31 Godot processes (21 measured, 4 invalid setup, 4 import/parse, 2 headless interactive).
- Exact archived CSV/process/profile validators replayed with pinned scenario parameters: 23 CSVs, 94 rows (74 benchmark / 20 interactive); 10 ramp incl restored, 12 projectiles, 16 death, 24 lowfps, 12 long benchmark rows. Both interactive analysis JSONs reproduced exactly. Four invalid setups independently replayed. All 74 benchmark windows schema1, logical/draw coverage verified; 329765 frames, 11425 physics steps, zero gap/boundary/cap violation, max 2 steps per iteration within per-window cap. Long smoke four profiles 3x10s, 1800 ticks each, upper cap24 (not endurance). Death/current/native deaths20: 404 frames/logical iterations, 13 ticks/tick_frames/logical tick frames, cap1, max1.100ms, 0 gap. Prior 151343 unchanged BLOCKED_OR_FAILED; its trigger unknown. New real controlled render-off negative/restored of amended producer NOT RUN; current four negatives are setup-only, DIAG-A and synthetic tests separate.
- Source-inventory 255/255 only stress_test.gd changed, candidate SHA `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`, both DLL hashes pinned. Report final source recheck reached. Owner checkout recorded dirty Main.tscn/stress_test.tscn and untracked C8.1-profiling.patch; disposable Git archive did not include these modifications. No production integration. 21 identity captures match process IDs, exe SHA before/after and image path hash, debug DLL loaded disk SHA, requested active backends 16 native/5 fallback, 21 unique isolated user tokens, 259 locked files/process; 21 user-data manifests checked hashes/sizes, 25 manifest records total. Runtime source digest stable across all captures (includes copied probes and generated UID files outside tracked 255 inventory; raw complete lock inventory not separately archived). Godot 4.6.3 Steam editor-debug, Windows11 build22631, i5-9400F, RTX4060 mobile/D3D12 driver32.0.16.1088, 1280x720 VSync off. RTSSHooks64.dll observed in all 21 live module lists; document as environment factor, do not claim cause of historical failure. S08 aggregate VERIFIED_PER_MEASURED_PROCESS confirmed for Extended measured processes only, not headless, Performance trusted_identity null as designed.
- Developer preservation: original evidence saved to personal Library /Beardnhorde/RH-A-Handoffs, libfile_1e6bdd931868819196f8d912b57526f9; canonical Drive registration NOT DONE. No new candidate code or QA/coordination edits.
- Next: same exact 02.4r2 kit, separate Windows `--suite performance --performance-repeats 1` with fresh work root. Four measured launches Native/GDScript profile OFF/ON, steps 1000/2000/3000; require trusted identity bindings, overhead pairs, no missing draw coverage and terminal MEASURED_NOT_A_PERFORMANCE_VERDICT (not threshold pass). R10 end-to-end pending until reviewed. S09 executable E2E, final regression and independent QA pending. R05 deferred RH-B, DEBT-QA-003 OPEN, strict historical Full FAIL_STRICT; R14/R15 limitations retained. Do not repeat Full/5-minute Endurance solely for this step. No Release, final acceptance, integration or 60 FPS claim.


## 52. C8.1b RH-A 02.4r3 — Windows identity path spelling hotfix — 06.12.2026

- Owner supplied `C8.1b-draft02-evidence(20261206-162016).zip`, 109594 B, SHA-256 `7ef6cf1c8d1f343a580631ed2f8fde559babcd062f02d0e759af260275213637`, matching console; work root 02.4r2-Performance-20261206-191826-647. CRC PASS, 94 entries, exact 93/93 SHA256SUMS, 474/474 recorded kit hashes match exact 02.4r2, report offline 161/161. Performance `BLOCKED_OR_FAILED` / GODOT_RUNTIME. First Native profile OFF measured three ramp windows 1000/2000/3000, Godot exit0, STRESS_RESULT PASS rows=3; runtime identity captured; final binding rejected with IdentityBlocked user_data_dir. Remaining three measured launches and both overhead pairs NOT RUN.
- Root cause reproduced on exact unmodified archived inputs: Godot runtime marker user_data_dir uses forward slashes; independently collected Windows Path uses backslashes. Collector had already verified actual path. bind_identity compared literal strings. Narrow external Runner hotfix: only Windows user_data_dir marker comparison accepts identical absolute paths after replacing backslash with forward slash; no case-folding, path collapsing, alias resolution, trimming or changes to raw marker hash or nonce/token/other fields. Old bind reproduced exact failure; new bind_identity + verify_binding PASS on same archived CSV, frame sidecar, config, raw log/streams and trusted identity. Binding replay only, no retrospective PASS of archived suite, no completed pair. Producer, game patch, reference, probes, S08 collector, S07 verifier, physics/CSV validators and all previous payload files except four Python files and documentation/inventory remain byte-identical.
- Developer candidate `C8.1b-RH-A-DRAFT-02-4r3-S08-WINDOWS-IDENTITY-PATH-FIX.zip`, 5244034 B, SHA-256 `cf55e434fdd4d863459e28bacba136fbfae6b4d628416eb8d083cb70df8b6eb3`; CRC PASS, 531 entries, 530/530 SHA256SUMS, 529 manifest payload entries, independent unchanged S07 verifier fresh extraction PASS. Incremental diff `diff/RH-A-S08-WINDOWS-IDENTITY-PATH-FIX.patch`, 7695 B SHA-256 `61d5e790c65387d964426a50c2cba6fc1a875156a8669c2b5d08b676cd9386cd`, git apply --check/apply PASS against exact 02.4r2; four Python files byte-exact. Only identity_contract.py, test_identity.py, run_ab.py/execute_tests.py revision/count pins changed. Full game patch and candidate source hashes unchanged.
- 163/163 Developer offline tests, 16 modules, zero failed/skipped on normal offline executor; fresh-extraction test_identity 10/10 and CLI help PASS. New two tests cover Unicode slash equivalence in both directions, malformed/relative/different drive/dir/alias/case rejected, unchanged nonce/token/cache checks, restored controls. Developer initial custom harness omitted PYTHONDONTWRITEBYTECODE, S07 rejected generated __pycache__; second helper invocation lacked precreated logs directory and correctly failed evidence persistence. Clean disposable rerun with normal environment and logs directory PASS; prior attempt recorded in replay log, first raw streams preserved. Fresh 02.4r3 Windows/Godot NOT RUN. R10 not closed.
- Preservation: original failure evidence libfile_31d4ba450ab88191ac2c519dedff1cf7, exact kit libfile_c2938d6872648191807c9c201fb2d44b, Russian handoff libfile_af491aedde9881918fcb3cf0883c2819 in personal Library /Beardnhorde/RH-A-Handoffs. Canonical Drive registration NOT DONE. Only Developer STATE written.
- Next: verify ZIP SHA and fresh extract 02.4r3; rerun only `--suite performance --performance-repeats 1` on Windows with fresh work root. Require 163/163, four measured launches, two trusted bound pairs and MEASURED_NOT_A_PERFORMANCE_VERDICT. §51 exact 02.4r2 Extended/S08 aggregate remains historical PASS; no repeated Extended solely for this narrow binding fix at current Developer gate. S09 and final regression/independent QA pending; R05 deferred RH-B, DEBT-QA-003 OPEN, strict historical Full FAIL_STRICT, R14/R15 limitations retained. No Release/integration/acceptance/60 FPS claim.


## 53. C8.1b RH-A 02.4r3 — Windows Performance / R10 measured identity gate — 06.12.2026

- Owner supplied `C8.1b-draft02-evidence(20261206-163621).zip`, 197016 B, SHA-256 `3866cd6f6abc8bdcdbda599c9cf4e9eae56be85de815de3dc8b73745660813b9`, run root 02.4r3-Performance-20261206-193206-656. CRC PASS, 127 entries, exact 126/126 internal SHA256SUMS; all 530 recorded kit hashes match exact 02.4r3 ZIP. All 16 offline module stream hashes and reported counts checked, 163/163 PASS, zero failures/skips. Report/run-state MEASURED_NOT_A_PERFORMANCE_VERDICT / FINAL_VALIDATION / exit0. All 28 recorded processes exit0, no timeout. Reference byte-exact, 255/255 tracked inventory only approved stress_test.gd changed, candidate SHA `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`; owner dirty scenes and untracked profiling patch not part of disposable candidate.
- Replayed exact 02.4r3 benchmark/process/profile/strict frame-accounting validators, raw sidecar analyze, bind_identity and compare_overhead on all four archived runs. All four standalone analysis JSON objects and both pair JSON objects exactly equal recomputation; report pairs match. 12 windows, each 300 physics ticks / tick_frames, cap1, schema1, zero draw gaps or cap violations; 3600 total physics steps and 28227 rendered frames. Four distinct PIDs and user tokens, recorded exe hashes before/after, loaded DLL SHA, source locks 259/process, same runtime source digest; all four user-data manifests checked counts/size and attestation hash binding. Aggregate VERIFIED_PER_MEASURED_PROCESS; both OFF/ON comparisons VERIFIED_BOUND_RUNTIME. Standalone analysis objects retain DIAGNOSTIC_ONLY_NO_TRUSTED_IDENTITY by design before binding; pair reports are bound. All four RTSS module lists observed. No fresh inspection of owner executable or continuous environment observation by Developer. 02.4r2 failure remains preserved, not reclassified.
- Descriptive one-repeat measurements (tick-frame mean ms, OFF): Native 4.580/8.266/11.983; GDScript 15.247/39.172/67.229 at 1000/2000/3000. P95 Native 5.042/10.073/16.363, GDScript 16.796/43.312/72.249; Native 3000 P99 27.233. Native wall 14.996 s vs game15.000 s, GDScript wall36.922 s vs game15.000 s. Weighted profiling overhead Native +1.2606%, GDScript -1.1558%; one repeat cannot establish stable overhead or speedup from profiling. Pair terminal MEASURED_NOT_A_PASS_FAIL_THRESHOLD; no performance certification or 60 FPS claim. Per-metric sample counts and all-frame budget raw sidecar limitations retained, R14/R15 scope unchanged.
- Developer preservation: exact original archive saved to personal Library /Beardnhorde/RH-A-Handoffs, libfile_e26eb25648948191bf25c3c32f43edf2. Canonical Drive registration NOT DONE. Only Developer STATE written; no code or QA/coordination changes.
- S08/R10 agreed Developer runtime identity proof satisfied by §51 Extended and this Performance evidence; independent QA pending. Next S09 synthetic executable E2E and final regression, then exact handoff to QA. No additional owner Windows runs requested solely for this gate; final candidate-specific requirements subject to QA review. R05 deferred RH-B, DEBT-QA-003 OPEN, strict historical Full FAIL_STRICT; no Release/integration/final acceptance. RH-A/C8.1b OPEN.


## 54. C8.1b RH-A 02.4r3 — Developer continuity for S09 — 06.12.2026

- Owner requested preservation, Developer documents refresh and new-chat prompt after §53. Pre-checkpoint main `b44e19abf0c9f8e6239d867de55b2f2b20558939`; compare game/base `bbe494e7ba127b560aba87d233551e53f1ab78de` 241 ahead/0 behind, 28 docs/admin paths only. Header and §§1–2 updated from stale §33-era summary; historical §§3–53 retained.
- Reopened exact original source ZIPs and report/run-state/failure-manifest. Correction to §52 narrative and embedded historical 02.4r3 handoff: 162016 raw terminal status is `BLOCKED_ENVIRONMENT_IDENTITY` / GODOT_RUNTIME / exit2 (IdentityBlocked user_data_dir); previous BLOCKED_OR_FAILED wording was a generic description, not exact terminal status. Raw archive unchanged. 160823 PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY / exit0 and 163621 MEASURED_NOT_A_PERFORMANCE_VERDICT / exit0, both VERIFIED_PER_MEASURED_PROCESS. 474/474, 474/474 and 530/530 report kit hashes match pinned source kits; 02.4r2/02.4r3 game patch, reference/stress_test.gd, archive verifier, frame accounting, runtime identity and physics validators byte-identical.
- New standalone continuity `RH-A-S08-02.4r3-CONTINUITY-20261206.zip`, 56,707,356 B, SHA-256 `fa3720a01ccd579f7cc8d23763e0b885e6849fc53454e735205eb3eb915fd60a`. 19 outer members / 18/18 exact SHA256SUMS, recursive 26 ZIP CRC PASS (including outer), 3,846 checksum records verified across all available nested lists. Earlier QA-handoff container has no own SHA list but exact bytes pinned by its parent; internal child lists verified. Contains untouched prior continuity archive, exact 02.4r2 and 02.4r3, DIAG-A kit/evidence, Extended 160823, Performance failure 162016 and success 163621, S07 verifier, diffs, historical handoffs, current handoff/prompt, verification JSON and read-only CRC/SHA verifier. Separate final verification JSON produced after archive construction. Not a new Runner revision or runtime result; no S09 implementation or final regression in this preservation operation.
- New chat prompt `RH-A-S09-NEW-CHAT-PROMPT-RU.md` SHA-256 `11ac38269860c467d03596652338515391c5c7298a04a9a447bf1819c24003a9`; handoff `HANDOFF-RH-A-S09-START-RU.md` SHA-256 `046a05aeb6ee133c4d736de96bb9092195318da109176b2801be1675f7087e12`. Includes exact scope, evidence pins, current R/S matrix, instructions for safe extraction and recovery, legacy Drive IDs from §§32–33, no claim all legacy canonical Drive evidence is present in bundle.
- Library preservation PASS: /Beardnhorde/RH-A-Handoffs; continuity libfile_6ef6ed69ad548191ac597e9e3fd6f9ac, prompt libfile_b4fce36fec6c819187dea14c0b2a0908, handoff libfile_fef247a2ddd08191abc4807c70e780ad, final verification libfile_2b1c28cbfd6c819194329324fde94bb5. Continuity metadata readback exact size; raw materialization of saved Library snapshot reproduced identical full SHA-256. Canonical Drive Handoffs folder ID 1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d and parent confirmed; two same-name Beardnhorde folders in Drive path browse explain unresolved ambiguity. No compatible connector upload file_uri established for Library/container snapshot, no new Drive upload or registration claimed. No sharing/ownership/retention changes. Only Developer STATE written in GitHub.
- Next: new Developer chat with continuity ZIP and prompt. S09 real synthetic executable/subprocess -> actual artifacts/validators/report/exit/ZIP (positive/negative/restored, timeout and failure retention; explicit synthetic scope; no production trust bypass); final regression and exact independent QA handoff. 163 baseline tests retained, new actual counts. No automatic repeat Full/5-minute Endurance/Extended/Performance solely for S09; targeted runtime only if justified by changed orchestration/QA. R05 deferred RH-B, DEBT-QA-003 OPEN, strict historical Full FAIL_STRICT, R14/R15 limits and amended-producer controlled runtime negative/restored NOT RUN. No final acceptance, Release, integration or 60 FPS claim. RH-A/C8.1b OPEN.


## 55. RH-A S09 compact continuity handoff — 06.12.2026

- Owner noted full continuity archive was unnecessarily large for each new chat. Audited original §54 archive (56,707,356 B, SHA-256 `fa3720a01ccd579f7cc8d23763e0b885e6849fc53454e735205eb3eb915fd60a`): 19 entries; 45,415,423 B nested 02.4r1 continuity archive plus 5,209,022 B superseded 02.4r2 kit dominated transfer. Created compact handoff; old archive preserved unchanged and not deleted.
- New compact package `RH-A-S09-COMPACT-CONTINUITY-20261206.zip`, 6,017,085 B, SHA-256 `2bb20dc2f24f317afd03878c6c6821eb55a5e2d75fb400b2ade4b6df8187e340`; 13 entries. Includes exact current 02.4r3 Runner, unchanged S07 verifier, Extended 160823 PASS, Performance 162016 original BLOCKED_ENVIRONMENT_IDENTITY, Performance 163621 MEASURED_NOT_A_PERFORMANCE_VERDICT, 02.4r3 incremental patch, current handoff/prompt, revision-specific handoff, index, provenance, read-only verifier and SHA256SUMS. Excludes nested 02.4r1 archive, superseded 02.4r2 kit and historical DIAG-A bundles; reasons and original archive hash recorded in PROVENANCE/CONTINUITY-INDEX. No history or source evidence deleted; full archive remains in Library.
- Outer CRC PASS, 13 members, fresh extraction PASS; compact verifier 12/12 files SHA-256 and all nested ZIP CRC PASS; S07 exact verifier then verified fresh 02.4r3 extraction: `PASS_ARCHIVE_TRUST: 530 hashes`. New compact is 89.39% smaller than original full handoff. Runner SHA unchanged `cf55e434fdd4d863459e28bacba136fbfae6b4d628416eb8d083cb70df8b6eb3`.
- Separate prompt `RH-A-S09-COMPACT-PROMPT-RU.md` SHA-256 `bd121e2adb8eae2e832fe5941231c9ebe93fba4ca36f3489edc4248586020d8f`; separate handoff `HANDOFF-RH-A-S09-COMPACT-RU.md` SHA-256 `5d1fec6cb5c1102f833bc121671cc8e0df9deb34e562b42124e99d86e922dfbb`.
- Library saved and exact paths verified: compact libfile_b0c2cd6272e48191972ed9dd50d97b13, prompt libfile_d7279d9c96a4819197b05cca8596605f, handoff libfile_8a268f59578c8191b36ddbefcb51fbf6 in `/Beardnhorde/RH-A-Handoffs`. Full historical archive remains libfile_6ef6ed69ad548191ac597e9e3fd6f9ac. Canonical Google Drive registration still not done (folder ambiguity from §54).
- No Runner/game/QA changes, no runtime tests or S09 implementation in this packaging operation. Current status remains S09 NOT RUN, final regression and independent QA pending; next chat starts from exact 02.4r3 per compact prompt. Only Developer STATE updated.


## 56. RH-A 02.4s — S09.1 Synthetic Positive E2E — 06.12.2026

- Owner approved the proposed test-only harness architecture. Implemented only in a disposable copy of exact Runner 02.4r3; no owner checkout was touched. Current pre-STATE main HEAD `4b55e2014a9646d26451c89d25a752d48be4442f`; game/base `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- New Runner revision `DRAFT-02.4s-RH-A-S09-POSITIVE-E2E`, ZIP 5,266,104 B, SHA-256 `415fdd607b457d6358417c25f7cdf028840cae9fd829e3bcace96c0f38aee095`. ZIP CRC PASS, 536 members, 535/535 SHA256SUMS entries, 534 manifest payload entries. Unchanged external S07 verifier SHA `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b`; fresh extraction `PASS_ARCHIVE_TRUST: 535 hashes`.
- Incremental patch `RH-A-S09-POSITIVE-E2E.patch`, 34,723 B, SHA-256 `26197f07ad9a5dafb5054ac4c05eb13532f404bc384c927e575c04ec941a87e7`. `git apply --check`, apply and reverse-check PASS against independently re-extracted exact 02.4r3. Patch changes Runner/tools/docs only; package manifest and SHA256SUMS are regenerated during packaging and intentionally not part of incremental source patch.
- Implementation: `tools/run_ab.py` adds private `_managed_run(a, executor, report_overrides=...)`; production `managed_run(a)` still always calls `execute_run()` and CLI has no synthetic suite/flag. `run_process()` retains original Godot defaults; test-only kwargs allow real fixture child execution without Godot log injection and with a separately named process log. Added `s09_fixture_executable.py`, `s09_e2e.py`, `test_synthetic_e2e.py`; `OFFLINE_COUNTS` pins the new suite at 2 tests.
- S09.1 tests: 2/2 PASS. One test proves the production CLI help does not expose a synthetic mode. Positive test launches actual child process PID 3889 (exit0, timeout false), creates two RAMP rows and 240 tick-frame samples, uses production `validate_benchmark_contract`, `validate_extended`, `validate_profile_capture`, `analyze`, and shared `finish_evidence`/atomic ZIP lifecycle. Synthetic report carries `SYNTHETIC_NOT_RUNTIME`, runtime identity `NOT_APPLICABLE_SYNTHETIC`, Godot/Performance NOT_RUN, FPS NOT_APPLICABLE, parity NOT_RUN.
- Persistent synthetic evidence `C8.1b-draft02-evidence.zip`, 8,639 B, SHA-256 `6a948b3c821de5bf894042870ad3f9d16b6e04dc6ff9cd19ab63bf3f7847db3c`; 12 members, CRC PASS, 11/11 SHA256SUMS verified. Terminal `PASS_SYNTHETIC_E2E_ONLY`. This is a measurement-instrument fixture only, not runtime/Godot/Performance/parity evidence.
- Full offline regression from the final S07-verified fresh extraction: 17 modules, 165/165 discovered and executed, 0 failed, 0 skipped. Environment Linux x86_64 / Python 3.13.5. Offline stdout/stderr/process logs and summary are included in the outer evidence package. Windows/Godot runtime NOT RUN.
- Outer evidence bundle `C8.1b-RH-A-S09.1-POSITIVE-E2E-EVIDENCE-20261206.zip`, 5,168,245 B, SHA-256 `ff4bd87157a2f383e097bfbc72a27127a9d51d85a761d725cc95177e6f1156fd`; 59 members, CRC PASS, 58/58 outer SHA entries verified. Contains Runner ZIP, unchanged S07 verifier, patch, Russian report, persistent synthetic evidence, all 17 offline test process/stdout/stderr records and provenance. Local only; Google Drive upload/readback and coordinator registration NOT DONE.
- Game patch target/source remain unchanged: `scripts/debug/stress_test.gd`, source SHA `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`, game patch SHA `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`. No gameplay, C++, DLL, scenes, resources, frozen traces, historical evidence, QA documents or coordination files changed. Only Developer STATE is updated in GitHub.
- Next: S09.2 negative validation; S09.3 child non-zero/timeout/partial stream retention; S09.4 archive failure preservation; S09.5 restored positive + final regression. Then independent QA re-audit and owner decision. R05 deferred RH-B; `DEBT-QA-003` OPEN; historical Full remains `FAIL_STRICT`. No Release, integration, final acceptance or 60 FPS claim.


## 57. RH-A 02.4s — S09.1 Windows portability follow-up — 06.12.2026

- Owner supplied PowerShell console transcript for exact 02.4s Runner, SHA-256 `415fdd607b457d6358417c25f7cdf028840cae9fd829e3bcace96c0f38aee095`. Explicit hash comparison passed; external S07 verifier printed `PASS_ARCHIVE_TRUST: 535 hashes` and exited 0 on fresh destination. Initial attempt failed because the prior Developer instructions omitted initialization of `$Stage`; corrected command set `$Stage = (Get-Location).Path`. Initial failure was invocation-only, not a test failure.
- `py -3 -I -B .\tools\execute_tests.py test_synthetic_e2e`: both `test_positive_real_child_production_validation_and_archive` and `test_production_cli_does_not_expose_synthetic_suite` passed. `Ran 2 tests in 0.941s`, `OK`, machine marker discovered=2, executed=2, failed=0, skipped=0, schema=1; exit code 0. Windows targeted portability PASS on supplied transcript; not a new independent QA verdict.
- Console-reported temporary evidence archive SHA-256 `499648ad6ec4ae21ad8351f2d6ffa20719a723142c5a7855e76a2dfcfc64f7ac`. Raw ZIP not supplied; independent archive readback NOT RUN. The unittest uses a temporary directory, so persistence of this particular ZIP is not established. Existing Linux persistent synthetic evidence and 165/165 baseline unchanged. Do not claim Windows 165/165, Godot runtime, Performance, parity, or Release results.
- No repeat of this targeted positive check needed for the current candidate. Next S09.2 negative validation, then remaining S09 stages and final regression. RH-A/C8.1b OPEN / NOT ACCEPTED; independent QA pending. No new Runner/game changes; only Developer STATE checkpoint.


## 58. RH-A 02.4u — S09.2 Negative E2E — 06.12.2026

- Owner requested continuation. Main pre-STATE HEAD `a20a755b272568499276b60cd5ac653686fa0504`; active game base unchanged. Local 02.4t predecessor found alongside 02.4s; exact SHA `e176080d87f8603a73bdb7a081158282e8e19b53ebc63e819b56ff87a38dd8aa` and S07 537 hashes verified. Chose 02.4t to retain persistent QA output; 02.4t owner Windows rerun unconfirmed. Prior §57 remains accurate for 02.4s only.
- 02.4u adds eight negative cases in real synthetic child: missing/wrong completion marker, missing/malformed CSV config, missing/malformed summary CSV, missing/malformed frame sidecar. Production validators unchanged, private test-only executor uses explicit validation checkpoints and fixture selector, production CLI still has no synthetic mode. Each case child exits 0 without timeout; managed Runner exits 2 `BLOCKED_OR_FAILED`; exact expected failure phase/type/message and `failure-manifest.json`, run-state, report, metadata, process records, raw log and stdout/stderr checked. All eight archive CRC and exact checksum inventories pass; no runtime identity/analysis false-success. Missing files intentionally absent, available data retained. `SYNTHETIC_NOT_RUNTIME` maintained.
- Final S07-verified fresh 02.4u extraction: `PASS_ARCHIVE_TRUST: 540 hashes`; 18 modules, 173/173 discovered/executed, 0 failed/skipped. First common offline executor invocation interrupted by external tool limit after 17 modules (165 cases) completed; remaining 8-case negative module rerun separately on same exact extraction, exit0; machine markers and saved logs reconcile 173 total, not a single uninterrupted run. Earlier development negative run also 8/8. Two completed negative ZIPs from interrupted attempt preserved separately and not double-counted. Linux Python 3.13.5 only; Windows 02.4u NOT RUN. Positive controls 2/2 on same kit; full positive/mutation/restored matrix and final legacy replay remain pending.
- Runner `C8.1b-RH-A-DRAFT-02-4u-S09-NEGATIVE-E2E.zip` 5,366,111 B, SHA `898c2725466c1f6a452c6ad910e05b424c2c5a02e68bcbac4b2d62bfa2d12711`; 541 members/540 SHA entries. Incremental patch `RH-A-S09-NEGATIVE-E2E.patch` 23,190 B, SHA `f661e8977a52bfbea72d68cc5a919869c71631adf275f66aa1e622d386f750d8`; apply/check/reverse-check PASS, source files matched, regenerated inventory excluded from patch. Game source and full game patch SHA unchanged (`39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`, `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`).
- Evidence bundle `C8.1b-RH-A-S09.2-NEGATIVE-E2E-EVIDENCE-20261206.zip` 5,319,253 B SHA `c10955850d361c00d92bb53bdf39f880552e8e66a45b936e01e6e934f47ca8c3`, 71 members, 70/70 SHA entries, CRC PASS. Includes exact kit, unchanged verifier, patch, Russian handoff/report, all completed offline logs, 8 negative and 1 positive persistent synthetic archives plus 2 separately labeled interrupted-attempt archives. Personal Library upload succeeded `/Beardnhorde/RH-A-Handoffs/` bundle `libfile_2f40aefbee808191a4c4e4f1dc41def7`, report `libfile_655ce10c2b5c819198f01eeb6fb59207`. Library byte readback not run; canonical Drive registration/readback NOT DONE.
- No game/C++/DLL/scene/resource changes, no production validators weakened, no QA/coordination edits, no Godot/Performance/parity/Release run, no integration or final acceptance. R05 deferred RH-B, DEBT-QA-003 OPEN. Next S09.3, then S09.4/S09.5/final regression/independent QA. Only Developer STATE published.


## 59. RH-A 02.4v — S09.3 Process Failures — 06.12.2026

- Owner requested continuation. Main pre-STATE HEAD `a0802a2cfcdb9aaa9ac3e1e89dd8264ea56121fd`; exact 02.4u kit SHA `898c2725466c1f6a452c6ad910e05b424c2c5a02e68bcbac4b2d62bfa2d12711`, external S07 540 hashes verified in fresh directory. Game base unchanged.
- Four real Python subprocess cases: nonzero-complete exit7 after complete CSV/sidecar and PASS marker, early-exit `os._exit(17)` before CSV, timeout-partial with incomplete CSV/log/streams, timeout-complete with full artifacts/PASS marker. Existing production `clean` gate used before CSV read for these cases; unchanged real `run_process` raises timeout. Actual Linux timeout exit -9 after 3s budget, fixture sleep 120s; Windows kill exit is platform-dependent. Four managed exit2 `BLOCKED_OR_FAILED`, `SYNTHETIC_CHILD_PROCESS`, exact primary error and no cleanup error; raw partial stdout/stderr (no newline) and partial data byte-exact; no false successful analysis/identity, metadata `SYNTHETIC_NOT_RUNTIME`. Test-only changes, no process mocks or production validator/lifecycle changes; production Runner/execute_tests revision/count pins only. CLI no synthetic mode.
- Final S07-verified fresh 02.4v extraction: `PASS_ARCHIVE_TRUST: 542 hashes`; 19 modules, 177/177 discovered/executed, 0 failed/skipped, one sequential isolated executor run (each module independently launched, markers checked using production count validator), exit0. Separate development run 4/4 retained, not counted again. Linux x86_64/Python 3.13.5. Final 13 persistent synthetic ZIPs (1 positive, 8 data negative, 4 process negative) CRC and 126 exact internal hashes verified. Process evidence SHA: early-exit `1cd1a2ae07f18526a42259bfdd2a1b7287853a4abe7f8ff3135e85c33f1c52a5`, nonzero-complete `380e4e5cccb8a370c4d1d74a4b4da9ac4a9b22715361b0b564b84a25113d0d16`, timeout-complete `b951107d8ca74d9716ee90f66baf5cba3aebd6b3497372223a204b4f6cf227ef`, timeout-partial `6be26438f3b80cd0de553b9da5590111caca40c255552ef2fbc4b80a9305b1b2`.
- Runner `C8.1b-RH-A-DRAFT-02-4v-S09-PROCESS-E2E.zip` 5,370,271 B, SHA `1ff09e87b0e03b59f414d6a18ea9abd4206a13cba706730956298dcb3e2abd93`, 543 members/542 SHA records, 541 manifest payloads. Incremental `RH-A-S09-PROCESS-E2E.patch` 17,302 B SHA `38a7575de6f17c79422195ec5c075129d84a7a955836f9cbb791727cbdc703ec`; apply/check/reverse-check and pre-inventory tree equality PASS, eight source/docs paths changed; manifest/SHA inventory separately regenerated. Game source/patch SHA unchanged `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403` / `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`.
- Evidence bundle `C8.1b-RH-A-S09.3-PROCESS-E2E-EVIDENCE-20261206.zip`, 5,353,811 B SHA `e0049e932935d7ad17733a3a813e621d362b2b75cf66b28a408d2d9760fbba8b`, 85 members/84 exact outer SHA records, CRC PASS. Contains exact kit/verifier/patch, report/handoff, 19 offline module logs, summary, 13 final synthetic archives and 4 separately identified development archives. Library upload succeeded `/Beardnhorde/RH-A-Handoffs/` bundle `libfile_02285d508cc08191ae10eed67213355f`, report `libfile_780c39f743248191b1a3ab45bcf6c2a6`. Library raw readback NOT RUN, canonical Drive registration NOT DONE.
- Windows 02.4v NOT RUN; combined Windows verification deferred until S09.5. Timeout tested for direct child only, not process-tree supervision or real Godot crash. No game/C++/DLL/scene/resource changes, no production validators weakened, no QA/coordination edits, no Godot/Performance/parity/Release run, no integration or final acceptance. R05 deferred RH-B, DEBT-QA-003 OPEN. Next S09.4 archive failure preservation, S09.5 restored/legacy/final regression, independent QA. Only Developer STATE published.


## 60. RH-A 02.4w — S09.4 Evidence Preservation — 06.12.2026

- Owner requested continuation. Main pre-STATE HEAD `bab88534ab82b58b637584cf50c149668001a91e`; exact 02.4v kit SHA `1ff09e87b0e03b59f414d6a18ea9abd4206a13cba706730956298dcb3e2abd93`, unchanged external S07 verifier independently verified 542 hashes. Game base unchanged.
- Five real filesystem publication conflicts in fresh disposable work roots with real child: positive-file/positive-directory (child exit0, all production validation passes, final BLOCKED_EVIDENCE_UNAVAILABLE), invalid-marker-file (child exit0, exact marker validation error), nonzero-file (child exit7), timeout-directory (actual Linux kill exit -9 after 3s). All managed exit2, evidence_status UNAVAILABLE; negative cases retain BLOCKED_OR_FAILED and exact primary error/phase. Existing atomic_zip rejects pre-existing target, finish_evidence preserves primary error and separately records FileExistsError, reports no EVIDENCE publication. Fallback report/manifest/state match, raw process logs and available data retained, stale SHA list removed, no temp ZIP remnants; collision sentinel unchanged. No mocks in new tests. 68 raw-file hashes independently reconciled against 5 diagnostic inventories. Sentinel named *.zip intentionally NOT an archive; outer diagnostic bundle is not substitute for unavailable Runner ZIP. Actual early destination conflict only, not real disk-full/access denial/mid-write failure; existing S05 injected faults and atomic hash-mismatch tests retained.
- Final S07-verified fresh 02.4w extraction: PASS_ARCHIVE_TRUST 545 hashes; 20 modules, 182/182 discovered/executed, 0 failed/skipped. Three sequential groups on same exact kit (0–9, 10–15, 16–19), all module markers validated with production count checker; all exit0. Separate development run 5/5 not counted twice. Linux x86_64/Python 3.13.5. 13 normally published S09.1–3 synthetic ZIPs CRC + 126 inner SHA records verified. New cases retain raw files rather than claiming successful ZIP. All SYNTHETIC_NOT_RUNTIME.
- Runner `C8.1b-RH-A-DRAFT-02-4w-S09-ARCHIVE-E2E.zip` 5,381,297 B SHA `43c066aa944b661418ce49772a6d25a46fb03d1ca1ee8c293722ab2f7f0b1c07`; 546 members/545 SHA records, 544 manifest payloads. Incremental `RH-A-S09-ARCHIVE-E2E.patch` 15,823 B SHA `e7ed4079d73d037f9fa7f5337d66cd465864b46d02bb11913638a401df1f4d45`; apply/check/reverse-check and pre-inventory tree equality PASS against verified 02.4v. Six source/docs files changed; diff/manifest/SHA inventory separately regenerated. Production semantics unchanged (revision/count pins only); game source and full patch SHA unchanged `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403` / `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`.
- Diagnostic bundle `C8.1b-RH-A-S09.4-ARCHIVE-E2E-EVIDENCE-20261206.zip`, 5,415,651 B SHA `c13d06789431ceba0725630758a49c279cce73afffdcfb4f56b2f24c37576dc1`, 159 members/158 exact outer SHA records, CRC PASS. Exact kit/verifier/patch, report/handoff, 20 offline module logs, summary, 13 normal synthetic ZIPs and 5 raw diagnostic directories. Library upload succeeded `/Beardnhorde/RH-A-Handoffs/` bundle `libfile_2746edd5d05481918997101adf112257`, report `libfile_c59b2f4638908191a40cf246929822d8`; raw readback and canonical Drive registration NOT DONE.
- Windows 02.4w NOT RUN; combined Windows verification deferred until S09.5. No game/C++/DLL/scene/resource changes, no weakened validators, no QA/coordination edits, no Godot/Performance/parity/Release run, no integration or final acceptance. R05 deferred RH-B, DEBT-QA-003 OPEN. Next S09.5 restored/final legacy regression, independent QA. Only Developer STATE published.


## 61. RH-A 02.4x — S09.5 restored and final Developer regression — 06.12.2026

- Owner requested continuation. Main pre-STATE HEAD `4b9b6d9fc64c8bbe67578df771788d072c88268e`; exact 02.4w kit SHA `43c066aa944b661418ce49772a6d25a46fb03d1ca1ee8c293722ab2f7f0b1c07`, external S07 verified 545 hashes. Game base unchanged.
- Added `tools/test_synthetic_restore_e2e.py`, 3 pinned unittest cases / 17 subcases (8 data, 4 process, 5 archive conflict). All cases bracketed by actual positive and restored processes, 51 real child launches; every phase fresh disposable root, production validators/lifecycle reused, complete earlier file inventories unchanged after restore, deterministic summary/sidecar payloads identical except two verified output paths. All managed failure statuses/exit2 preserved, restored PASS_SYNTHETIC_E2E_ONLY only. Reconciled 654 sequence raw file hashes. 59 actual published synthetic ZIPs / 615 exact inner SHA entries verified (13 earlier suite cases + 46 matrix ZIPs); 10 collision targets intentionally not archives. No synthetic CLI or runtime identity. Direct child only; actual disk-full and mid-write failure NOT RUN. Production semantics unchanged except revision/count pins; game code, validators, probes, historical traces unchanged.
- Fresh S07-verified 02.4x extraction: 548 hashes, 21 modules, 185/185 discovered/executed, zero failed/skipped. Two isolated groups on the same kit: 182 previous tests and 3 matrix tests. Initial matrix invocation interrupted by external tool limit after 10 completed sequences; raw files retained separately and not counted. Linux Python 3.13.5. Original 70 test intentions retained. Exact external `Run-S09-Final-Offline.py` also fully exercised in a separate Linux invocation: 21 modules/185 tests exit0 `PASS_OFFLINE_SYNTHETIC_ONLY`, diagnostic ZIP SHA `e0329e20c93b12ab5deaa0344b966abcd69cfe54aa4c6b563a10c281ba141951`, 962/962 SHA records/963 members verified. Do not double-count. Windows launcher NOT RUN.
- Final read-only legacy replay with current validators against exact compact continuity sources: 160823 Extended 74 benchmark windows + 20 interactive windows, 4 exact setup rejections, archived validation/analysis equality; 163621 Performance 12 windows, 4 analysis/identity bindings, both OFF/ON pair JSONs equal archived results; 162016 original BLOCKED_ENVIRONMENT_IDENTITY exit2 unchanged, 3 windows/current binding replay only, remaining launches/pairs NOT RUN. All 3 archived ZIP SHA/CRC and 484 inner hashes verified. Frozen six traces SHA exact, same-bytes PASS and cross-backend strict FAIL lines 286/1522/298. Embedded legacy frame-accounting 081220/085953 legacy PASS; 151343 expected FAIL; current schema fails closed on legacy. RES-014 and older complete raw Extended/Full archives absent from compact inputs, not replayed anew; historical replays retain original scope. No Godot runtime claim, no performance threshold or 60 FPS claim.
- Runner `C8.1b-RH-A-DRAFT-02-4x-S09-RESTORE-E2E.zip` 5,311,468 B SHA `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf`, 549 members / 548 SHA records / 547 payload entries. Incremental patch `RH-A-S09-RESTORE-E2E.patch` 11,938 B SHA `cba2fba14d948f088d619c27278bb0b7f7ce5d3376464033828b87c4abe390ce`, apply/check/reverse-check and pre-inventory tree equality PASS against 02.4w. Game source/patch SHA unchanged `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403` / `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`.
- Final evidence `C8.1b-RH-A-S09.5-FINAL-EVIDENCE-20261206.zip` 8,433,793 B SHA `67c90f036f755aed153b0fe7b91824cef9f6b20cffa7ae84a6359cae1c5fbb45`, 1406 members/1405 exact SHA records, CRC PASS. Exact kit/verifier/patch, report/QA handoff, external launcher and replay script, completed offline logs and raw outputs, separate interrupted raw attempt, 3 immutable historical ZIPs, Linux launcher replay and provenance. Library upload succeeded bundle `libfile_786956093ef48191b0908c7d380a311a`, report `libfile_96e6a6555e6c81919da36f1638bc08df`, handoff `libfile_24fbf8ff883c81918ad4bd40a5b84b2f` in `/Beardnhorde/RH-A-Handoffs/`; raw readback NOT RUN, canonical Drive registration NOT DONE.
- Remaining: owner Windows combined offline 185 tests, evidence verification, independent QA. S09.6 targeted real controlled measurement negative/restored of amended producer NOT RUN, no new dedicated production CLI for that mutation; prior Extended setup-negative/restored and scoped S08/R10 runtime remain separate. No automatic repeat Full/5-minute Endurance/Extended/Performance solely for synthetic tests. R05 deferred RH-B, DEBT-QA-003 OPEN, historical Full FAIL_STRICT, documented R14/R15 limitations retained. No Release/integration/final acceptance, no game/C++/DLL/scene/resource changes, no QA/coordination edits. Only Developer STATE published.


## 62. RH-A 02.4x — Owner Windows S09.5 final offline verification — 06.12.2026

- Owner ran the exact final launcher from the extracted S09.5 final evidence bundle in Windows PowerShell. Initial invocation from the older S09.1 folder failed only because `Run-S09-Final-Offline.py` was not present there; corrected invocation from `E:\\godot\\C8.1b-RH-A-S09.5-FINAL-EVIDENCE-20261206` succeeded. No Runner test failure occurred in the initial path error.
- Environment from uploaded diagnostic `summary.json`: Windows 11 `10.0.22631`, CPython 3.13.1 AMD64. Runner `DRAFT-02.4x-RH-A-S09-RESTORE-E2E`, kit SHA `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf`; S07 verifier SHA `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b`. Console: `PASS_ARCHIVE_TRUST: 548 hashes`; 21/21 modules PASS, 185/185 discovered/executed, zero failed/skipped, every child exit0/no timeout; terminal `PASS_OFFLINE_SYNTHETIC_ONLY`. Summary classification `SYNTHETIC_NOT_RUNTIME`; `godot_runtime: NOT_RUN`.
- Owner uploaded `S095-20261206-230437-063.zip`, 1,193,104 B, SHA-256 `ce46c0187e70c38f505ff4b03e69fad2fc5691307537c00f3608f828dff58c97`. Independent container read: ZIP CRC PASS; 963 members total: 962 paths covered by `SHA256SUMS.txt` (including `summary.json`) plus the root checksum inventory itself; the inventory has 962 unique entries, all referenced paths present and every SHA-256 matches; no duplicate inventory paths. `summary.json` reconciles all 21 expected module counts to 185 and each module marker/execution count/status/exit/timeout. Console SHA matches uploaded bytes.
- Windows verification report `S09.5-Windows-Verification-Report.md`, 2,307 B, SHA `1b988ec682340d7d7e3621395b0fbd88185a15c4314c450c7169fdec34e36536`, Library `libfile_351281db178c819199f2573c4e74356b`. Uploaded diagnostic ZIP to Library as `libfile_629b9c695cd081918ebfd03758ef717c`. Updated QA handoff `S09-FINAL-QA-HANDOFF-WINDOWS-VERIFIED-RU.md` SHA `d06f6dbcb0d7c1c6365c2a16e4005af9f015d4fb065b198ec88db9ef71879342`, Library `libfile_ada39c8548cc8191a7dc9a7af43d7bc0`. User requested report be placed in `E:\\godot`; assistant cannot write directly to owner filesystem, so provide downloadable report plus explicit PowerShell `Copy-Item` command to copy it there.
- This closes the owner Windows offline portability check for exact 02.4x. It does NOT prove Godot runtime, gameplay, performance, parity, Release, integration or final acceptance. S09.6 controlled runtime negative/restored remains NOT RUN; independent QA re-audit and owner acceptance remain pending. Only Developer STATE updated by this checkpoint; QA and coordination documents remain owned by QA/coordinator.

## 63. RH-A 02.4x — S09.6 real Godot runtime and Developer closeout — 07.12.2026

- Owner approved S09.6a, then S09.6b Positive Runtime, S09.6c Controlled Negative Runtime, and S09.6d Restored Runtime in sequence. Exact game/base `bbe494e7ba127b560aba87d233551e53f1ab78de`; Runner `DRAFT-02.4x-RH-A-S09-RESTORE-E2E` SHA `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf`; S07 verifier SHA `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b`. Candidate source SHA `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`; only patch target `scripts/debug/stress_test.gd`; game patch SHA `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`.
- **S09.6b Positive:** Native and GDScript each have 1 completed RAMP row, 24 enemies, 5.000 s game time / 5.001 s wall time, 300 physics ticks and 300 raw tick-frame samples, draw_gap_intervals=0, window_complete=1, Godot exit0, timeout false. Driver NVIDIA `32.0.16.1088`. Native evidence SHA `a5640dbf9e2227959b9094066e65c2fe238c1eda902cd8f8b8e457764a0b8b6f`; GDScript `e64438e6d2da8f914cfc84610182c8d94c96525ef6cff499051e7df66040818f`; transfer SHA `081b27d7bc547886d2c511528fbb569431553e3d5f9a4ceac0bbe80546e6b931`. Developer disposition PASS.
- **S09.6c Controlled Negative:** Mutation `S096C-RENDER-LOOP-OFF-250MS-V1`, isolated to disposable `scripts/debug/stress_test.gd`. Mutated source SHA `e2c4f27a1ce0ad166deb72725e4ba316e892213c2910fa50e4a9652ab1a1305a`; mutation diff SHA `24ff12d800bbdc3332649657b8565df1bfbf733b68b7e78960ec1241255818d8`. Actual render-loop OFF durations: Native 250,482 µs; GDScript 250,220 µs. Render disabled at logical tick10 and restored at tick25 while logical/physics ticks continued. Both CSVs record logical_ticks=300, physics_signal_ticks=300, tick_frames=287, draw_gap_intervals=3, window_complete=0, frame_boundary_errors=0, physics_cap_violations=0, note=DRAW_COVERAGE_INCOMPLETE. Both frame sidecars are header-only; stdout contains `C8.1b STRESS_RESULT status=INVALID rows=0`; production Runner primary error `ValueError: DRAW_COVERAGE_INCOMPLETE`; Godot exit2, timeout false. Native evidence SHA `6394364f61d029af3dc9ac13d1b3a77271bcb4cfefb97ce7af0f37dcb975aa1e`; GDScript `c4a81092462bf630404533e725389fb8ab59c27d18ecc5558d0239761607151e`; transfer SHA `628fc1dddc423ec8ab2399c8c27619cd8f5c1a188c43a110bfc0ae845717bc24`. Mutation cleanup record confirms mutated candidate removed and unmutated candidate retained approved SHA. Developer disposition PASS (expected fail-closed rejection).
- **S09.6d Restored:** Fresh Native and GDScript runtime each report 300/300 physics ticks and tick-frame samples, draw_gap_intervals=0, window_complete=1, Godot exit0, timeout false. Reference byte_exact, source inventory 255 files, candidate SHA matches approved candidate, source before/after equal, fresh nonce and isolated user-data/cache directories. Native evidence SHA `0f2f548b955996e885b50b052c5f135cf57fd7ab3479e0e3e210eb9a4d305470`; GDScript `a66217f43ec323c8c5035038d8c946be84efaa67446ab479c41600aaf29e6096`; child transfer SHA `12ab4d3d37ca93ff6c5b07fbe75211b6a3224c7cd8cc98b7642e3e87823330f5`; outer transfer SHA `3c62befdcc8d705d2b95f24c0bee67e52028540d356afbc88a5e56b042ea7bbd`.
- **S09.6d raw wrapper status preserved:** outer summary `BLOCKED_OR_FAILED`, primary error `ValueError: runtime environment differs`, backends summary empty because strict stable-runtime comparison stopped on `driver_info`. Positive and negative captured NVIDIA `32.0.16.1088`; restored captured `32.0.16.2147`. Owner reported updating drivers. Independent comparison confirms `driver_info` is the only stable-runtime field difference; process-image SHA, DLL SHA, workload argv, base source SHA and positive/restored project source SHA match; all three runs use fresh nonce and isolated paths. Developer disposition `PASS_WITH_ENVIRONMENT_VARIANCE`; raw wrapper evidence was not modified. Not a same-driver Performance comparison.
- **Integrity:** S09.6d outer ZIP CRC PASS, SHA256SUMS 5/5; Positive outer CRC PASS/sums 4/4 and both backend ZIPs CRC PASS/sums 40/40; Negative outer CRC PASS/sums 5/5 and both backend ZIPs CRC PASS/sums 41/41; Restored child outer CRC PASS/sums 4/4 and both backend ZIPs CRC PASS/sums 40/40. 42 process records checked, no timeouts. Positive and negative originals preserved byte-exact.
- **Evidence bundle:** `C8.1b-RH-A-S09-FINAL-DEVELOPER-HANDOFF.zip`, 6,630,579 B, SHA-256 `9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8`, ZIP CRC PASS, 10/10 internal SHA entries PASS. Saved to personal Library `/Beardnhorde/RH-A-Handoffs/`, Library ID `libfile_3483f37113d48191ba8bf7666b8d46dd`; raw byte readback SHA exact. Standalone report Library ID `libfile_5cba7c2375188191b519ab7cb2ba85bc`, byte-exact readback. Canonical Drive native handoff and manifest Docs created/read back in `03_DEVELOPMENT/Handoffs`: handoff Doc `1ium7y1korqmAqTEUSjCRoaSQSWNPXI5A5IXwPROjJPs`; archive manifest Doc `15a018_Hyqj-xZst9y0vZP22C18gCy8j-0F57dHL7gvg`. Binary ZIP upload to canonical Drive and coordinator RESOURCE_INDEX registration NOT DONE; manifest archive state PARTIAL.
- **Limitations:** `all_frame_budget_status=UNVERIFIED_NO_ALL_FRAME_SIDECAR`; `identity_status=DIAGNOSTIC_ONLY_NO_TRUSTED_IDENTITY`, `trusted_identity=null`. No Performance/Release/strict parity/full regression/natural-spawner endurance/integration/60 FPS/owner acceptance claim. R14/R15 remain PARTIAL/open; no owner defer inferred. R05 remains RH-B, DEBT-QA-003 OPEN, historical Full FAIL_STRICT; S03/S04/S05/S08 remain PARTIAL. QA-C8.1b-RH-A-002 verdict remains BLOCKED / RH-A OPEN.
- **Developer Closeout:** S09.6a–S09.6d completed within approved scope; handoff and manifest prepared; Developer STATE updated. Independent QA re-audit is pending and must produce its own follow-up. Developer does not edit `qa/` or `coordination/`, does not declare RH-A/C8.1b accepted, and does not expand Runner. Freeze 02.4x as current diagnostic version absent a concrete defect/owner-approved scope.


## 64. Telemetry Integrity TI1 — targeted runtime / Developer checkpoint — 07.12.2026

- Owner explicitly approved limited debug telemetry overlay (all-frame raw, profiling sample counts and raw profiling values). Original Runner 02.4x and all S09 evidence remain frozen. No production gameplay/C++/DLL/resource/scene change or integration. Current game/base `bbe494e7ba127b560aba87d233551e53f1ab78de`. Original candidate SHA `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`; TI1 overlay SHA `0b36cec7d94916237f08b72f5f630a90c09f75acf9bc8ccfef7ff66a8d01e0e2`; TI1 debug producer SHA `2ff08104f8f4f4c5e44169a3b3c7232a9201d406c86c2a42539525081da5d181`. TI1 kit SHA `d73a11dc6511da0019df9039e8ab6c7407145836fa0a7422921162bcccc00282`, 5,211,789 B; 8/8 sums, exact nested Runner 02.4x 548/548. Prior Developer targeted offline result 23/23, no new full regression.
- Owner run TI1-20261207-204409-86519fa5: console exit0 / PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY. Evidence SHA `765acdd68eff17769d7bb2bfa6447b0c86e168274bbdfc9de263f5061cd1612b`, 1,188,514 B. Developer rechecked outer 13/13 and nested 352/352 checksums, CRC, exact kit launcher/overlay/producer/auditor bytes. 56/56 process records exit0, no timeout. Eight unique measured PIDs/nonces, recorded EXE and DLL hashes match in all eight, isolated user-data/cache, stable driver NVIDIA 32.0.16.2147, Windows 11 build 22631, Godot 4.6.3 Steam editor-debug, i5-9400F / RTX4060, mobile D3D12. No live independent observation of Windows; trusted_identity remains null in targeted records. Inventory 255 base/candidate each; only scripts/debug/stress_test.gd differs, matches prior S09 base inventory and only this path differs from prior candidate. Before/after candidate inventories identical. Historical S09.6b/c ZIP hashes rechecked unchanged.
- Eight single RAMP windows (1000 enemies, seed7, historical pool, warm1/measure5 seconds, cap1) all 300 ticks, 300 tick-frame samples, complete1, zero draw gaps/boundary errors/cap violations. Four capture ON and four OFF controls. Independent stdlib calculation (without Runner analysis functions) reconciled 2,400 tick-frame values, 14,663 all-frame values, 26,988 profiling readings; raw tick subset exact, indices and counts, mean/P50/P95/P99/max and tick/all budget percentages where raw available, per-metric count/mean/P99, empty OFF/N/A fields. Native ON profile 13 applicable metrics, GDScript ON 11; physics basis 300 samples, deferred all-frame basis 6416/780 respectively.
- Tick mean ms capture OFF -> ON: Native profile OFF 4.862 -> 4.888 (+0.53%), Native profile ON 4.851 -> 4.930 (+1.63%); GDScript profile OFF 15.329 -> 15.226 (-0.67%), GDScript profile ON 15.205 -> 15.383 (+1.17%). One repeat, descriptive only; no stable overhead estimate. Native profiling ON: Horde total 3.056 ms, Act 2.500, Separation 0.367, Shots physics 0.515; GDScript Horde total 11.287, Act 2.449, Separation 8.304, Shots physics 2.363. Nested timings not additive. Native Act is a useful candidate for investigation, not C8.2 implementation authorization.
- Developer disposition PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY. R14 count/raw reconciliation supported for this overlay and one-window RAMP contract; not a formal gate closure for original 02.4x. Raw draw boundaries are not external display-present timing, samples are per-frame accumulators, not call counts; no independent timer calibration; no Release, broad Performance, multi-window or other-scenario certification. R15 and historical strict Full FAIL_STRICT / DEBT-QA-003 unchanged. No QA verdict or owner defer inferred. TI1 v1 launcher/auditor targets single RAMP window; do not assume general multi-window support. No automatic broad reruns. Recommend freeze TI1 and use diagnostic findings to plan minimal PERF-PRE-GAMEPLAY-001 after applicable QA/owner decisions.
- Preservation: original evidence and kit copied to Library /Beardnhorde/RH-A-Handoffs; evidence libfile_8aa39497cfec8191a8bb91ba8357d21e (upload succeeded; Library raw-byte readback blocked by access/materialization path, original chat attachment verified); kit libfile_7bf06fac6db08191a5e744186380b5b5 (raw readback SHA matches). Canonical Drive binary upload/readback and coordinator registration NOT DONE. Archive status PARTIAL. Developer writes only this STATE; no coordination/qa/game files modified. Independent QA and owner acceptance/integration remain pending.
