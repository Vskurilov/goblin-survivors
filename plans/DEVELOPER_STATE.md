# DEVELOPER_STATE — рабочее состояние разработчика

**Дата checkpoint:** 2026-12-04 (после Performance run `20261204-140328-230`)  
**Роль:** разработчик и соавтор  
**Владелец:** разработчик  
**Последний проверенный main HEAD до STATE-коммита:** `daab3e263f47e1f1fe75d77f6f66605475520aec`  
**Базовый SHA игрового кода C8.1b:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**Кандидат:** Draft-02.4c, не интегрирован. Candidate blob `scripts/debug/stress_test.gd`: `3d15f182ad03b9b3763fa3f517bbceff67519a43`. Source SHA-256: `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048`. Patch SHA-256: `39043cedcb666f3186059ec4095b4fc41cb5a6e367826aeb36bb2c8a9cbbfbfb`.

> Это краткий технический снимок. Предыдущий checkpoint до runtime сохранён в Git history: [STATE commit 56c9e89](https://github.com/Vskurilov/goblin-survivors/commit/56c9e89a4bd8aa55f172071463f261478ae4360b). Исторические ревизии Draft-02.4a/b/c не перезаписываются.

## 1. Текущая позиция

- **Активный срез:** DEV-C8.1b / P1, согласованный вариант B по DEC-013.
- **Стадия:** Draft-02.4c прошёл Windows/Godot Extended Interactive smoke gate и завершил Performance suite со статусом `MEASURED_NOT_A_PERFORMANCE_VERDICT`; Endurance и Full pending. Не QA READY, не интегрирован, не принят.
- **Scope:** debug stress infrastructure + внешний воспроизводимый A/B harness; Historical / Current / Custom без фиксированного лимита типов; Inspector/CLI; Interactive/Benchmark; функциональные проверки, строгие сравнения, CSV/traces и sensitivity controls.
- **Non-scope:** production gameplay, Main.tscn, игровые ресурсы/формулы/контракты, C++, Debug/Release DLL, QA assertions. GDScript fallback сохраняется.
- **Следующий gate:** отдельные Windows/Godot suites: Endurance → Full → независимый QA. Performance evidence получен; это измерение без автоматического PASS/FAIL. Каждый прогон — отдельный timestamped WorkRoot и evidence ZIP.

## 2. Активная задача

- **ID:** DEV-C8.1b из [TASKS.md](../coordination/TASKS.md); реестр ещё не обновлён координатором после последнего runtime.
- **Цель/критерии:** выполнить вариант B; сохранить строгую функциональную проверку и reproducibility; пройти Native/GDScript runtime; получить отдельные performance/endurance/full evidence; передать точный кандидат и результаты независимому QA.
- **Согласование:** руководитель, 03.12.2026, DEC-013, вариант B.
- **Зависимости:** performance/endurance/full запускаются на Windows/Godot ПК руководителя; после них — независимый QA на точных SHA кандидата/evidence; интеграция только руководителем.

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
- Raw evidence is currently the received chat attachment; not uploaded by developer into QA-owned 02_QA. Independent QA and its archive/manifest are still pending.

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
| Git main | `daab3e263f47e1f1fe75d77f6f66605475520aec` | Проверен до этого STATE-коммита | [main commit](https://github.com/Vskurilov/goblin-survivors/commit/daab3e263f47e1f1fe75d77f6f66605475520aec) |
| Game base | `bbe494e7ba127b560aba87d233551e53f1ab78de` | База кандидата; 105 ahead / 0 behind, изменения только coordination/, plans/ и qa/ | [game commit](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) |
| Base stress blob | `bb498b066460372f720a61d1509d71d62459d6b9` | Проверен | Git base |
| Candidate stress blob | `3d15f182ad03b9b3763fa3f517bbceff67519a43` | Локальный Draft-02.4c | В ZIP |
| Candidate source | 75,449 B; SHA-256 `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048` | Byte-exact | `reference/stress_test.gd` |
| Patch | 46,465 B; SHA-256 `39043cedcb666f3186059ec4095b4fc41cb5a6e367826aeb36bb2c8a9cbbfbfb` | Apply/reverse PASS; не интегрирован | В Draft-02.4c ZIP |
| Candidate ZIP | 4,685,096 B; SHA-256 `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937` | Integrity PASS | [Drive Handoffs](https://drive.google.com/file/d/1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q/view) |
| Handoff | SHA-256 `f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd` | Сохранён | [Drive Handoff](https://docs.google.com/document/d/1vLlGVluvIsylQnl0HoouK8guN3vAm4ln/edit) |
| Extended evidence | 198,700 B; SHA-256 `992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b` | Integrity PASS; Extended PASS | Received attachment; Run ID above |
| Performance evidence | 234,209 B; SHA-256 `6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503` | Integrity PASS; 12/12 runs exit 0; measured, no verdict | Received attachment; Run ID `20261204-140328-230` |
| Debug / Release DLL | N/A new build | Не пересобирались и не изменялись | C8.1b non-scope |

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
| Endurance suite | Windows/Godot | Candidate source SHA above | NOT RUN | Next separate run |
| Full suite / lifecycle mutation + strict A/B | Windows/Godot | Candidate source SHA above | NOT RUN | Next separate run |
| Release runtime | — | — | NOT RUN; runner uses Debug editor executable | Outside current proof |
| Independent QA | — | — | NOT RUN | After exact candidate/evidence handoff |

## 7. Открытые вопросы, дефекты и технический долг

| ID | Состояние | Факт / ограничение | Требуемое действие |
|---|---|---|---|
| DEV-C8.1b | IN PROGRESS | Extended smoke PASS; Performance measurements complete (no pass/fail verdict); candidate not integrated/accepted | Endurance → full; then independent QA |
| QA-C8.1b-FINAL | PENDING | Independent audit not started | QA audits exact candidate and evidence |
| DEBT-QA-003 | OPEN / strict parity FAIL | Extended smoke does not test strict cross-backend parity | Keep assertions; full suite must report actual mismatch |
| QA-NATIVE-001 | OPEN | Native mutation/rebuild task remains separate | Do not close via this smoke |
| QA-LIFECYCLE-001 | OPEN | Lifecycle coverage debt remains separate | Full suite adds tests but does not automatically close QA debt |
| PERF-C8.1a | OPEN | Historical comparable performance debt remains | Address via PERF-PRE-GAMEPLAY-001 |
| PERF-PRE-GAMEPLAY-001 | REQUIRED / planned | Mandatory before gameplay | Revisit historic optimization plan and run comparable RAMP 1000/2000/3000, Mixed Horde, synthetic projectile stress and Mass Death |
| DEV-C8.2 | DEFERRED | No automatic start | Only after PERF-PRE-GAMEPLAY-001 and separate lead decision |

## 8. Зависимости и передача

- **От руководителя:** выполнить Endurance на точном Draft-02.4c; затем Full отдельным прогоном. Каждый запуск сохранить отдельным evidence ZIP.
- **От координатора:** синхронизировать TASKS/DEV_LOG/RESOURCE_INDEX с фактическим Extended PASS и Performance evidence; в текущих TASKS v2.7 / DEV_LOG ADM-014 всё ещё записано, что Extended/Performance NOT RUN. Разработчик coordination/ не изменяет.
- **От QA:** после performance/endurance/full и формирования точного handoff выполнить независимый аудит; не считать Extended smoke полным QA.
- **От координатора:** обновить TASKS/DEV_LOG/RESOURCE_INDEX в своей зоне после получения developer checkpoint; developer не редактирует coordination/.
- **Передано:** Draft-02.4c ZIP и handoff зарегистрированы в Drive; raw Extended evidence получен и проверен разработчиком, но остаётся chat attachment до owner-based archive decision.
- **Блокер:** performance/endurance/full и независимый QA требуют Windows/Godot ПК руководителя и точных evidence.

## 9. Точный следующий шаг

**Действие:** выполнить Endurance на Draft-02.4c отдельным прогоном; Full не запускать до анализа Endurance evidence.

```powershell
cd E:\godot\C8.1b-Developer-Draft-02-4c-INTERACTIVE-CONTEXT-SEED-FIX
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\Run-C8.1b-Draft.ps1 `
  -Repository 'C:\Users\Виталий\Documents\goblin-survivors-main-(2)' `
  -GodotExe 'E:\SteamLibrary\steamapps\common\Godot Engine\godot.windows.opt.tools.64.exe' `
  -Mode endurance `
  -LongFightMinutes 5
```

**Исполнитель:** руководитель на Windows 11 / Godot 4.6.3 Steam DEBUG editor.  
**Предусловие:** точный Draft-02.4c ZIP SHA-256 `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937`; не применять patch вручную, не очищать dirty checkout. Runner создаёт disposable base/candidate copies и timestamped WorkRoot.  
**Ожидаемый объём:** Historical Native/GDScript и Current Native/GDScript, по 5 минут каждый.  
**Ожидаемый статус:** `PASS_ENDURANCE_SMOKE_ONLY` при выполнении всех проверок; иначе сохранить FAIL и остановиться.  
**Критерий завершения:** отдельный evidence ZIP с проверенными SHA, отчётом, CSV, traces и logs; затем анализ разработчика. Full и независимый QA остаются NOT RUN.

## 10. Границы полномочий и предупреждения

- Единственный GitHub write path разработчика: `plans/DEVELOPER_STATE.md`.
- Не изменять coordination/, qa/, другие plans/, игровой C++, DLL, Main.tscn, stress_test.tscn, ресурсы, gameplay, формулы, сигналы/порядок событий или QA assertions.
- Не интегрировать патч в main, не force-push, не объявлять срез принятым.
- Не очищать/сбрасывать dirty checkout: в preflight были `scenes/Main.tscn`, `scenes/debug/stress_test.tscn`, `C8.1-profiling.patch`.
- Не называть Interactive smoke performance benchmark; не объявлять Release проверенным.
- Не скрывать parity mismatch или открытые QA/performance debts.

## 11. Milestone archive checkpoint

- **Milestone:** DEV-C8.1b не завершён; formal ARC status не присваивается этому промежуточному runtime.
- **Performance evidence:** unique raw archive received as chat attachment; source SHA verified 137/137 and ZIP CRC PASS. Drive preservation/upload/readback is PENDING; no duplicate or unverified Drive link claimed. Archive registration is not yet a milestone ARC.
- **Developer artifacts:** Draft-02.4c ZIP и handoff сохранены в 03_DEVELOPMENT/Handoffs; IDs и hashes перечислены в §5, owner raw-byte readback ранее выполнен.
- **Extended evidence:** пользовательский ZIP SHA `992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b`; получен как attachment, integrity проверена 166/166. Не загружен разработчиком в QA-owned 02_QA; archive owner/QA workflow remains pending.
- **Coordinator registration:** Draft-02.4c interim package зарегистрирован как RES-009; coordinator registration of runtime evidence pending owner-based decision.
- Не дублировать GitHub документы; не менять Drive sharing/ownership/retention.

## 12. Источники, проверенные при checkpoint

| Источник | Что проверено | Полная ссылка / SHA |
|---|---|---|
| PROJECT_RULES / ROLES | PROJECT_RULES v1.6, ROLES v1.5; developer write path only plans/DEVELOPER_STATE.md | [PROJECT_RULES](../coordination/PROJECT_RULES.md), blob `0164979bb83fdcb470dd5fcb563e309d7924b28b`; [ROLES](../coordination/ROLES.md), blob `6985126c9934e1f4fe235e8ce4d3ccd060a4733b` |
| CONTINUITY / template | CONTINUITY v1.3 and approved Developer STATE template | [CONTINUITY](../coordination/CONTINUITY_PROTOCOL.md); [template](../coordination/templates/DEVELOPER_STATE_TEMPLATE.md), blob `9359038bec6a38075f5232643db75b6434423cba` |
| TASKS / DEV_LOG | TASKS v2.8 / DEV_LOG at current main; coordinator registry is stale re Extended and Performance (still NOT RUN); update required by coordinator | [TASKS](../coordination/TASKS.md), blob `a938110a4d8d7e35bca5c027f9d3bc519bf363bf`; [DEV_LOG](../coordination/DEV_LOG.md), blob `fa0a23f27489a645e71a56d2953a3402cb7bd15c` |
| Git main | Current admin HEAD before this STATE commit daab3e2; changes after prior developer checkpoint are limited to coordination/, plans/DEVELOPER_STATE.md and qa/; no game files | [HEAD commit](https://github.com/Vskurilov/goblin-survivors/commit/daab3e263f47e1f1fe75d77f6f66605475520aec) |
| Git compare | Game SHA → HEAD: 105 ahead / 0 behind; changed paths only coordination/, plans/DEVELOPER_STATE.md, qa/ | [Compare](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...daab3e263f47e1f1fe75d77f6f66605475520aec) |
| Candidate / handoff | Draft-02.4c archive, patch and handoff; runtime evidence exact hash | [Candidate ZIP](https://drive.google.com/file/d/1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q/view); [handoff](https://docs.google.com/document/d/1vLlGVluvIsylQnl0HoouK8guN3vAm4ln/edit); runtime evidence SHA in §3 |

**Непроверенные:** performance/endurance/full, Release runtime, independent QA, full strict parity and QA acceptance. No claim is made for these.
