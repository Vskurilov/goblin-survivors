# DEVELOPER_STATE — рабочее состояние разработчика

**Дата checkpoint:** 2026-12-04T13:44:00+03:00  
**Роль:** разработчик и соавтор  
**Владелец:** разработчик  
**Последний проверенный main HEAD до STATE-коммита:** `4455b35a85cfa3f7a991e044a3b294356ba54bb6`  
**Базовый SHA игрового кода C8.1b:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**Кандидат:** Draft-02.4c, не интегрирован. Candidate blob `scripts/debug/stress_test.gd`: `3d15f182ad03b9b3763fa3f517bbceff67519a43`. Source SHA-256: `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048`. Patch SHA-256: `39043cedcb666f3186059ec4095b4fc41cb5a6e367826aeb36bb2c8a9cbbfbfb`.

> Это краткий технический снимок. Предыдущий checkpoint до runtime сохранён в Git history: [STATE commit 56c9e89](https://github.com/Vskurilov/goblin-survivors/commit/56c9e89a4bd8aa55f172071463f261478ae4360b). Исторические ревизии Draft-02.4a/b/c не перезаписываются.

## 1. Текущая позиция

- **Активный срез:** DEV-C8.1b / P1, согласованный вариант B по DEC-013.
- **Стадия:** Draft-02.4c прошёл Windows/Godot Extended Interactive smoke gate; требуется отдельное performance, endurance и full тестирование. Не QA READY, не интегрирован, не принят.
- **Scope:** debug stress infrastructure + внешний воспроизводимый A/B harness; Historical / Current / Custom без фиксированного лимита типов; Inspector/CLI; Interactive/Benchmark; функциональные проверки, строгие сравнения, CSV/traces и sensitivity controls.
- **Non-scope:** production gameplay, Main.tscn, игровые ресурсы/формулы/контракты, C++, Debug/Release DLL, QA assertions. GDScript fallback сохраняется.
- **Следующий gate:** отдельные Windows/Godot suites: performance → endurance → full. Каждый прогон в отдельном WorkRoot и отдельный evidence ZIP.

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
| Git main | `4455b35a85cfa3f7a991e044a3b294356ba54bb6` | Проверен до этого STATE-коммита | [main commit](https://github.com/Vskurilov/goblin-survivors/commit/4455b35a85cfa3f7a991e044a3b294356ba54bb6) |
| Game base | `bbe494e7ba127b560aba87d233551e53f1ab78de` | База кандидата; 99 ahead / 0 behind, изменения только coordination/, plans/ и qa/ | [game commit](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) |
| Base stress blob | `bb498b066460372f720a61d1509d71d62459d6b9` | Проверен | Git base |
| Candidate stress blob | `3d15f182ad03b9b3763fa3f517bbceff67519a43` | Локальный Draft-02.4c | В ZIP |
| Candidate source | 75,449 B; SHA-256 `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048` | Byte-exact | `reference/stress_test.gd` |
| Patch | 46,465 B; SHA-256 `39043cedcb666f3186059ec4095b4fc41cb5a6e367826aeb36bb2c8a9cbbfbfb` | Apply/reverse PASS; не интегрирован | В Draft-02.4c ZIP |
| Candidate ZIP | 4,685,096 B; SHA-256 `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937` | Integrity PASS | [Drive Handoffs](https://drive.google.com/file/d/1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q/view) |
| Handoff | SHA-256 `f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd` | Сохранён | [Drive Handoff](https://docs.google.com/document/d/1vLlGVluvIsylQnl0HoouK8guN3vAm4ln/edit) |
| Extended evidence | 198,700 B; SHA-256 `992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b` | Integrity PASS; Extended PASS | Received attachment; Run ID above |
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
| Performance suite | Windows/Godot | Candidate source SHA above | NOT RUN | Next separate run |
| Endurance suite | Windows/Godot | Candidate source SHA above | NOT RUN | Next separate run |
| Full suite / lifecycle mutation + strict A/B | Windows/Godot | Candidate source SHA above | NOT RUN | Next separate run |
| Release runtime | — | — | NOT RUN; runner uses Debug editor executable | Outside current proof |
| Independent QA | — | — | NOT RUN | After exact candidate/evidence handoff |

## 7. Открытые вопросы, дефекты и технический долг

| ID | Состояние | Факт / ограничение | Требуемое действие |
|---|---|---|---|
| DEV-C8.1b | IN PROGRESS | Extended smoke PASS; candidate not integrated/accepted | Performance → endurance → full; then QA |
| QA-C8.1b-FINAL | PENDING | Independent audit not started | QA audits exact candidate and evidence |
| DEBT-QA-003 | OPEN / strict parity FAIL | Extended smoke does not test strict cross-backend parity | Keep assertions; full suite must report actual mismatch |
| QA-NATIVE-001 | OPEN | Native mutation/rebuild task remains separate | Do not close via this smoke |
| QA-LIFECYCLE-001 | OPEN | Lifecycle coverage debt remains separate | Full suite adds tests but does not automatically close QA debt |
| PERF-C8.1a | OPEN | Historical comparable performance debt remains | Address via PERF-PRE-GAMEPLAY-001 |
| PERF-PRE-GAMEPLAY-001 | REQUIRED / planned | Mandatory before gameplay | Revisit historic optimization plan and run comparable RAMP 1000/2000/3000, Mixed Horde, synthetic projectile stress and Mass Death |
| DEV-C8.2 | DEFERRED | No automatic start | Only after PERF-PRE-GAMEPLAY-001 and separate lead decision |

## 8. Зависимости и передача

- **От руководителя:** запустить три отдельные suite на точном Draft-02.4c; каждый прогон сохранить отдельным evidence ZIP.
- **От QA:** после performance/endurance/full и формирования точного handoff выполнить независимый аудит; не считать Extended smoke полным QA.
- **От координатора:** обновить TASKS/DEV_LOG/RESOURCE_INDEX в своей зоне после получения developer checkpoint; developer не редактирует coordination/.
- **Передано:** Draft-02.4c ZIP и handoff зарегистрированы в Drive; raw Extended evidence получен и проверен разработчиком, но остаётся chat attachment до owner-based archive decision.
- **Блокер:** performance/endurance/full и независимый QA требуют Windows/Godot ПК руководителя и точных evidence.

## 9. Точный следующий шаг

**Действие:** выполнить три отдельные команды в новой папке Draft-02.4c; не использовать `-Mode all`, поскольку suites должны иметь раздельные evidence и verdicts.

1. Performance: `-Mode performance -PerformanceRepeats 3`. Это 1000/2000/3000 RAMP, Native и GDScript, profiling OFF/ON, три парных повтора на backend. Ожидаемый статус отчёта — `MEASURED_NOT_A_PERFORMANCE_VERDICT`; он даёт измерения, а не автоматический PASS.
2. Endurance: `-Mode endurance -LongFightMinutes 5`. Четыре профиля (Historical Native/GDScript, Current Native/GDScript), по 5 минут каждый. Ожидаемый статус — `PASS_ENDURANCE_SMOKE_ONLY`.
3. Full: `-Mode full`. Включает import/parse, lifecycle positive/negative/restored, full A/B trace matrix, Extended и Interactive smoke. Строгий cross-backend parity не ослаблять; известный DEBT-QA-003 может дать `FAIL_STRICT`, это будет фактический результат, не причина отключать assertion.

**Исполнитель:** руководитель на Windows 11 / Godot 4.6.3 Steam.  
**Предусловие:** использовать точный candidate ZIP SHA-256 `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937`; не менять исходный checkout и не применять patch вручную. Runner создаёт disposable base/candidate копии; исходные dirty files должны сохраниться. Каждый режим запускается отдельно и получает свой timestamp WorkRoot.  
**Критерий завершения:** каждый evidence ZIP получен, его SHA/manifest проверены, report/CSV/traces/logs проанализированы; все FAIL/NOT RUN сохранены без маскировки. Performance/endurance/full не являются независимой QA-приёмкой.

## 10. Границы полномочий и предупреждения

- Единственный GitHub write path разработчика: `plans/DEVELOPER_STATE.md`.
- Не изменять coordination/, qa/, другие plans/, игровой C++, DLL, Main.tscn, stress_test.tscn, ресурсы, gameplay, формулы, сигналы/порядок событий или QA assertions.
- Не интегрировать патч в main, не force-push, не объявлять срез принятым.
- Не очищать/сбрасывать dirty checkout: в preflight были `scenes/Main.tscn`, `scenes/debug/stress_test.tscn`, `C8.1-profiling.patch`.
- Не называть Interactive smoke performance benchmark; не объявлять Release проверенным.
- Не скрывать parity mismatch или открытые QA/performance debts.

## 11. Milestone archive checkpoint

- **Milestone:** DEV-C8.1b не завершён; formal ARC status не присваивается этому промежуточному runtime.
- **Developer artifacts:** Draft-02.4c ZIP и handoff сохранены в 03_DEVELOPMENT/Handoffs; IDs и hashes перечислены в §5, owner raw-byte readback ранее выполнен.
- **Extended evidence:** пользовательский ZIP SHA `992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b`; получен как attachment, integrity проверена 166/166. Не загружен разработчиком в QA-owned 02_QA; archive owner/QA workflow remains pending.
- **Coordinator registration:** Draft-02.4c interim package зарегистрирован как RES-009; coordinator registration of runtime evidence pending owner-based decision.
- Не дублировать GitHub документы; не менять Drive sharing/ownership/retention.

## 12. Источники, проверенные при checkpoint

| Источник | Что проверено | Полная ссылка / SHA |
|---|---|---|
| PROJECT_RULES / ROLES | PROJECT_RULES v1.6, ROLES v1.5; developer write path only plans/DEVELOPER_STATE.md | [PROJECT_RULES](../coordination/PROJECT_RULES.md), blob `0164979bb83fdcb470dd5fcb563e309d7924b28b`; [ROLES](../coordination/ROLES.md), blob `6985126c9934e1f4fe235e8ce4d3ccd060a4733b` |
| CONTINUITY / template | CONTINUITY v1.3 and approved Developer STATE template | [CONTINUITY](../coordination/CONTINUITY_PROTOCOL.md); [template](../coordination/templates/DEVELOPER_STATE_TEMPLATE.md), blob `9359038bec6a38075f5232643db75b6434423cba` |
| TASKS / DEV_LOG | TASKS v2.6 / DEV_LOG at main; DEV-C8.1b registry remains pending runtime update | [TASKS](../coordination/TASKS.md), blob `fbb9267b9fd019785d894bf4fc249793c8e079b8`; [DEV_LOG](../coordination/DEV_LOG.md) |
| Git main | Current admin HEAD before this STATE commit 4455b35; after prior developer checkpoint, changes are limited to coordination/, plans/DEVELOPER_STATE.md and qa/QA_STATE.md | [HEAD commit](https://github.com/Vskurilov/goblin-survivors/commit/967f26259fc5acc34b7152b597035214e5d979b9) |
| Git compare | Game SHA → HEAD: 99 ahead / 0 behind; changed paths only coordination/, plans/DEVELOPER_STATE.md, qa/ | [Compare](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...967f26259fc5acc34b7152b597035214e5d979b9) |
| Candidate / handoff | Draft-02.4c archive, patch and handoff; runtime evidence exact hash | [Candidate ZIP](https://drive.google.com/file/d/1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q/view); [handoff](https://docs.google.com/document/d/1vLlGVluvIsylQnl0HoouK8guN3vAm4ln/edit); runtime evidence SHA in §3 |

**Непроверенные:** performance/endurance/full, Release runtime, independent QA, full strict parity and QA acceptance. No claim is made for these.
