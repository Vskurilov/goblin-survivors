# QA_STATE — рабочее состояние QA

**Дата checkpoint:** 2026-12-08 (ADM-017 / C.2; точное время не зафиксировано).
**Роль / владелец:** независимый QA-инженер, `qa/QA_STATE.md`.
**Administrative HEAD (основа редакции):** `6d1977e262fcca28ce66e371b55ff68472e0a527`.
**Published game SHA / base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`.
**Предыдущий STATE:** [точный текст](https://github.com/Vskurilov/goblin-survivors/blob/6d1977e262fcca28ce66e371b55ff68472e0a527/qa/QA_STATE.md), blob `360e3a477d6997615aceac09abd23680443628e9`; опубликован в `d089529457fd631296b7dd44f91c8de1b8cdee13`.
**Основание:** ADM-017, CO-04/23/24, DEC-016, TASKS v3.21, RESOURCE_INDEX v3.4. Рабочий снимок, не новый QA verdict. Обновлять существующие разделы, историю сохранять в Git.

## 1. Текущая позиция

- DEV-C8.1b OPEN / NOT ACCEPTED; QA-C8.1b-FINAL PARTIAL / PENDING / BLOCKED; RH-A OPEN / BLOCKED. Точный внешний кандидат не интегрирован. Последний независимый технический отчёт [RH-A-003](reports/C8.1/QA-C8.1b-RH-A-003.md), 08.12.2026: BLOCKED overall; S09.6 functional PASS WITH RISKS, raw wrapper BLOCKED_OR_FAILED; TI1 targeted PASS; R14/R15 PARTIAL.
- DEC-016: functional sufficiency S09.6 только exact frozen 02.4x/RES-019; R14/R15 design-only; Performance boundary pending. Полные ограничения §5.
- Следующая задача DEV-C8.1b-RH-A-R14R15-PLAN (P1*, AUTHORIZED — DESIGN ONLY / NOT RUN); независимое review после handoff (§7).
- C8.1a (DEC-010, 02.12) и QA-RELEASE-001 (03.12) приняты PASS WITH RISKS только для опубликованного game SHA. Release archive PASS отдельно. DEBT-QA-003 OPEN / FAIL_STRICT.
- ADM-016 CLOSED / ACCEPTED; ADM-017 IN PROGRESS, C.2; новые CT-01—09 NOT RUN. ADM-010/013 закрыты; CT-09 PASS WITH RISKS, round-trip PASS и процедурные CHECKPOINT NOW / EMERGENCY HANDOFF PASS только 04.12.2026.
- Сравнение game/base → administrative HEAD этой редакции: +310/-0, 33 изменённых пути, только документация coordination/, design/, plans/DEVELOPER_STATE.md, qa/. Локальный checkout руководителя и live runtime неизвестны; не сбрасывать чужие изменения. Это административная актуализация, не повтор RH-A-003.

## 2. Область последней технической проверки

| Объект | Точная идентификация (SHA-256, кроме обозначенных Git SHA) |
|---|---|
| RH-A-003 audit-start / publication parent (Git) | `306868523cf7c17acdf97448df2e6ae520639a2a` / `4ac8470b189284b672247cffaef359d01c081963` |
| Report commit / blob (Git) | `d089529457fd631296b7dd44f91c8de1b8cdee13` / `c444e8c0bc34e779fb16c8df3c10633405e01df5` |
| Game/base (Git) | `bbe494e7ba127b560aba87d233551e53f1ab78de` |
| Frozen Runner | DRAFT-02.4x-RH-A-S09-RESTORE-E2E; 5311468 B; `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf` |
| Candidate source | `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403` |
| Full game patch (56140 B) | `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90` |
| Base/candidate stress Git blobs | `bb498b066460372f720a61d1509d71d62459d6b9` / `47c138421395afbf80e6a900e076110a40e2bf89` |
| S07 verifier / S09.5 incremental patch | `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b` / `cba2fba14d948f088d619c27278bb0b7f7ce5d3376464033828b87c4abe390ce` |
| Debug DLL 435200 B | `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e` |
| Release DLL 401920 B | `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2` |
| Godot editor EXE (recorded only) | `9e6d7adfc840d96a0f5e009066c6515fe3456bf07be85c634ee8df06e396c9aa` |
| TI1 overlay / producer | `0b36cec7d94916237f08b72f5f630a90c09f75acf9bc8ccfef7ff66a8d01e0e2` / `2ff08104f8f4f4c5e44169a3b3c7232a9201d406c86c2a42539525081da5d181` |
| RES-019 S09.6 handoff | 6630579 B; `9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8`; [Drive](https://drive.google.com/file/d/1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q/view) |
| RES-020 TI1 kit | 5211789 B; `d73a11dc6511da0019df9039e8ab6c7407145836fa0a7422921162bcccc00282`; [Drive](https://drive.google.com/file/d/1rBTVfiY8zA04mzspHfCYcEVlGcGX88Lp/view) |
| RES-021 TI1 runtime evidence | 1188514 B; `765acdd68eff17769d7bb2bfa6447b0c86e168274bbdfc9de263f5061cd1612b`; [Drive](https://drive.google.com/file/d/1SHvkGHiVgrE9ZvixU3jVP3Zd84VgS4py/view) |

RH-A-003: exact Drive bytes, 22 unique nested ZIPs, CRC, 1191/1191 deduplicated sums, inventory/path safety. Patch reverse/apply byte-exact, only scripts/debug/stress_test.gd changed. Base stress и обе DLL rehashed; 255-path inventory cross-checked, не весь host checkout. Debug identity checked; Release identity only; EXE recorded. 14 measured processes linked to PID/exit/nonces/isolated paths, не live observation. TI1 diagnostic overlay. Fresh Godot/PowerShell/C++ build/raw measurement NOT RUN. [RH-A-003 §§2–4](reports/C8.1/QA-C8.1b-RH-A-003.md).

RH-A-002 (07.12): exact 02.4x/S09.5 patch/stat verified; predecessor 02.4w bytes unavailable, apply/check/reverse/pre-inventory Developer-reported only. Report commit/blob — previous STATE §2; [RH-A-002 §§2–4](reports/C8.1/QA-C8.1b-RH-A-002.md).

## 3. Последние и исторические независимые результаты

| Отчёт | Verdict / область |
|---|---|
| [QA-C8.1a-FINAL](reports/C8.1/QA-C8.1a-FINAL.md) | PASS WITH RISKS, принято 02.12; functional C8.1a на bbe494e, QA-001/002 CLOSED; prior local evidence, fresh main smoke NOT RUN |
| [QA-RELEASE-001-002](reports/RELEASE/QA-RELEASE-001-002.md) | PASS WITH RISKS, принято 03.12; Release на bbe494e, same-backend 6/6 byte-identical; strict cross-backend FAIL |
| [QA-RELEASE-001-003](reports/RELEASE/QA-RELEASE-001-003.md) | PASS archive integrity only; ARCHIVE-FIX-01, не runtime verdict |
| [EVIDENCE-001](reports/C8.1/QA-C8.1b-EVIDENCE-001.md) / [002](reports/C8.1/QA-C8.1b-EVIDENCE-002.md) | PASS WITH RISKS, CLOSED только RES-014, five-minute DEBUG fixed-density Endurance, 02.4h; 002 уточняет Windows 11 build 22631 |
| [RUNNER-AUDIT-001](reports/C8.1/QA-C8.1b-RUNNER-AUDIT-001.md) | FAIL, 02.4h как sole automated gate, RES-014 scoped verdict сохранён |
| [RH-A-001](reports/C8.1/QA-C8.1b-RH-A-001.md) | FAIL, 02.4i mandatory Runner criteria; не новый gameplay parity FAIL |
| [RH-A-002](reports/C8.1/QA-C8.1b-RH-A-002.md) | BLOCKED, 02.4x; S09.6 на момент аудита NOT RUN, R14/R15 PARTIAL |
| [RH-A-003](reports/C8.1/QA-C8.1b-RH-A-003.md) | BLOCKED overall, S09.6 functional PASS WITH RISKS / strict wrapper BLOCKED_OR_FAILED, TI1 targeted PASS, R14/R15 PARTIAL |
| QA-C8.1b-FINAL / integration / acceptance | PARTIAL / PENDING / BLOCKED; NOT DONE / NOT ACCEPTED; финального отчёта нет |

### RH-A-003: S09.6

Recorded archived Windows/Godot: Native и GDScript, RAMP 24 enemies, seed7, Historical pool, warm1/measure5, cap1, 60 TPS, profiling OFF. 42 process records: 40 exit0, 2 expected exit2, zero timeout. Независимый анализ исходных архивов и replay мутации, не новый runtime.

| Фаза (каждый backend) | Logical/physics ticks | Tick-frame samples | Draw gaps | Complete / exit |
|---|---:|---:|---:|---|
| Positive | 300 | 300 | 0 | 1 / 0, PASS |
| Controlled negative | 300 | 287 | 3 | 0 / 2, expected rejection |
| Restored | 300 | 300 | 0 | 1 / 0, functional PASS |

S096C-RENDER-LOOP-OFF-250MS-V1, реальная изолированная мутация RenderingServer.render_loop_enabled, diff `24ff12d800bbdc3332649657b8565df1bfbf733b68b7e78960ec1241255818d8`, mutated source `e2c4f27a1ce0ad166deb72725e4ba316e892213c2910fa50e4a9652ab1a1305a`. Negative header-only sidecars, INVALID rows=0, DRAW_COVERAGE_INCOMPLETE. Restored source byte-exact, mutation removed, fresh nonce/paths, original positive/negative preserved. `all_frame_budget_status=UNVERIFIED_NO_ALL_FRAME_SIDECAR`, `identity_status=DIAGNOSTIC_ONLY_NO_TRUSTED_IDENTITY`, `trusted_identity=null`.

Raw wrapper **BLOCKED_OR_FAILED** / ValueError: runtime environment differs / backends empty. NVIDIA 32.0.16.1088 → 32.0.16.2147: only driver_info differs; workload argv equal per backend. Developer PASS_WITH_ENVIRONMENT_VARIANCE ≠ independent functional PASS WITH RISKS. Strict attribution and matched Performance unproven. DEC-016 §5; no restored-only/six-run repeat merely for variance. Separate strict same-driver claim requires approved six-run triplet both backends. Phase hashes: RH-A-003 §3/7.

### RH-A-003: TI1

Run TI1-20261207-204409-86519fa5; 8 single RAMP windows (Native/GDScript × profiling ON/OFF × capture ON/OFF), 1000 enemies, seed7, Historical pool, warm1/measure5 s, cap1, 60 TPS. Recorded Windows 11 build 22631, Godot 4.6.3 Steam editor DEBUG, i5-9400F / RTX4060, Mobile D3D12, driver 32.0.16.2147, 1280×720, VSync OFF. 56/56 process records exit0; 8 unique measured nonces, no timeout. Independent reconciliation: 2400 tick-frame values, 14663 all-frame samples (capture ON only), 26988 profiling readings (Native 22248 / GDScript 4740), 52 metric rows. Counts, denominators, applicability, raw samples, means, percentiles and budgets checked; accumulators ≠ call counts; OFF/N/A not substituted with zero latency or draw counts as samples. 23/23 stock offline + 10/10 isolated archived-input mutations rejected, restored originals PASS. Developer PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY supported only in targeted scope. No trusted identity, independent live observation, timer calibration/display-present time, broad/multi-window/other scenario/Release/natural-spawner/Performance certification; one repeat/configuration cannot establish stable overhead or 60 FPS. R14 remains PARTIAL outside overlay; R15 PARTIAL. Raw metrics, hashes and sensitivity cases in [RH-A-003 §4](reports/C8.1/QA-C8.1b-RH-A-003.md).

### Предыдущие проверки (детали — закреплённый прежний STATE §3, ссылки §10)

- **RH-A-002 / 02.4x:** 21/21 modules, 185/185 offline; прерванный aggregate не PASS. Linux/Windows diagnostics 185/185; Godot NOT RUN. S07 PASS_ARCHIVE_TRUST 548 hashes; S09.1–S09.5 synthetic E2E PASS (17/17), SYNTHETIC_NOT_RUNTIME. Extended replay PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY; Performance BLOCKED_ENVIRONMENT_IDENTITY / MEASURED_NOT_A_PERFORMANCE_VERDICT; Full не replayed, FAIL_STRICT сохранён.
- **RES-014 / 02.4h:** run 20261205-111338-747, 403926 B, `941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20`, [Drive](https://drive.google.com/file/d/1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f/view). CRC 64 entries, 63/63 sums; 255/255 inventory, one target stress_test.gd. 4×30 complete 10-s windows, 600–601 ticks/window, 18000/18000/18000/18007 samples, ровно 1000 alive каждый captured tick, zero violations, 100% measured hold, 60 TPS. 4 import + 4 runtime exit0; QA 70/70 offline, не Godot/PowerShell. DEBUG Windows 11 build 22631, Godot 4.6.3.stable.steam.7d41c59c4, i5-9400F/RTX4060; stale one-minute label, фактически five-minute. PASS_HIGH_DENSITY_ENDURANCE_ONLY; same_backend/strict_cross_backend/known_baseline_exact NOT RUN; не continuous hold вне окон, natural-spawner, Release или Performance.
- **RUNNER-AUDIT-001 / 02.4h:** exact RES-013 kit/source/patch — прежний STATE §3. 70/70 stock, 18/18 counterexamples, 9 static observations; R05 Python validator rejection, не Godot fail. RES-023 Extended 20261205-163827-409 PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY / Full 20261205-164414-288 FAIL_STRICT: AB/DC PASS, AD/BC FAIL. FINAL summary отдельно не скачан, fresh runtime NOT RUN.
- **RH-A-001 / 02.4i:** RES-024 original `79a3bfa544855aaccbe6d4c0e593b03668164ce49e609d61fa252df8a6bdc119` ≠ final revision-fix `e6bdd51bb6ef849c3f41620404c397c6aa733eb41c555a38c588f358798ce3f9`. 75/75 offline, 18/18 stock / 2/18 latest counterexamples (R05/R10), S09 full E2E отсутствовал. Runs 061329 и 063151 BLOCKED_OR_FAILED; 064454 PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY; 065916 FAIL_STRICT. AB/DC PASS, AD/BC FAIL; no 02.4e replay/fresh Godot; final original availability UNKNOWN.
- **C8.1a/Release:** exact prior base/patch — прежний STATE §3. Четыре GDScript/bridge mutations; C++ mutation/rebuild NOT RUN. RAMP 3000 mean14.983/P99 32.703/max39.180 ms, separation +16.9% (+0.255 ms), baseline raw CSV unavailable; synthetic 13000 shots, zero corpse_hits/dead_shots/orphans. Release load/lifecycle sensitivity PASS; strict cross-backend FAIL. Runner v4 R-01 CRLF, R-02 classifier, R-03 runtime-status documentation; ARCHIVE-FIX-01 archive-only.

## 4. Дефекты и риски

| ID | Проверенный статус / незакрытая граница |
|---|---|
| DEBT-RUNNER-R14 | PARTIAL; producer-backed counts/denominators/applicability/window coverage. TI1 single-window only |
| DEBT-RUNNER-R15 | PARTIAL; lossy text не восстанавливает binary shot-state digest; strict comparator не ослаблять |
| DEBT-QA-003 | OPEN / historical FAIL_STRICT; accepted debt retire/hit, row IDs; не фильтровать assertions |
| DEV-C8.1b-RH-B / R05 | Deferred, not fixed; separate integer tick plan or reject unsupported fractional durations before launch, owner-approved scope |
| S03 | PARTIAL — live-edit negative/restored runtime not demonstrated |
| S04 | PARTIAL — Inspector, live user:// aliases/junctions, full producer scope unconfirmed |
| S05 | PARTIAL — real disk-full/mid-write not executed |
| S08 / QA-C8.1b-PERF | PARTIAL / BLOCKED — fresh trusted identity, coverage, R14 and comparable methodology unconfirmed |
| QA-C8.1b-RELEASE | NOT RUN; owner scope decision |
| QA-NATIVE-001 | OPEN / NOT RUN — isolated C++ mutation/rebuild, expected FAIL/restored PASS |
| QA-LIFECYCLE-001 | OPEN — per-target one gem on real death with resource, zero on despawn; callbacks/reentrancy |
| PERF-C8.1a | OPEN — missing baseline raw CSV/scene hashes/diffs; comparable RAMP 2000/3000 mean/P99/max/separation on owner PC |
| QA-001 / QA-002 | CLOSED; reopen on new reproduction only |

R01–R04, R06–R13, R16–R18 PASS only targeted/source checks (R05 excluded); S01/S02 PASS within documented captured-window and natural/density-warmup boundaries; S06/S07 offline PASS. S09.6 functional sufficiency accepted within DEC-016, strict comparator not satisfied. No blanket runtime PASS. Historical findings bound to exact revision; [RH-A-002 §§5–6,9](reports/C8.1/QA-C8.1b-RH-A-002.md), RH-A-003 §§5–6, [TASKS defects](../coordination/TASKS.md).

## 5. Открытые проверки и действующие ограничения

**DEC-016** ([точное решение в DEV_LOG](https://github.com/Vskurilov/goblin-survivors/blob/6d1977e262fcca28ce66e371b55ff68472e0a527/coordination/DEV_LOG.md#L1044-L1056), [TASKS DEC-016](../coordination/TASKS.md#dec-016--решение-руководителя-08122026-2237-0300)):

1. S09.6 — functional sufficiency only exact 02.4x/RES-019, driver variance documented. No same-environment strict/Performance PASS. QA assesses applicability to new candidate per rule 8; no automatic broad or restored-only rerun.
2. R14 — producer-backed contract and plan: sample counts, denominators, applicability, window coverage; targeted positive/negative/restored for agreed scope. R14 PARTIAL. TI1 remains frozen diagnostic overlay. No implementation or defer approved.
3. R15 — versioned trace contract: canonical bytes/provenance sufficient for verifiable digest OR explicitly narrow verifiable layer, fail closed for unprovable claims; exact-reader/trace targeted tamper + restored. No reconstruction from lossy text, no weakening byte-exact strict comparisons. R15 PARTIAL; no implementation/defer approved. DEBT-QA-003 FAIL_STRICT unchanged.
4. Performance — approved direction: separate mandatory post-QA gate before gameplay. Precise criteria pending separate approval; current QA-C8.1b-FINAL criteria not weakened. Functional QA retains Runner/data correctness, strict comparison and all other applicable contracts. Performance BLOCKED until R14/S08 and comparable approved methodology; proposed measurement placement PERF-PRE-GAMEPLAY-001 after C8.1b + agreed bugfix. Transfer is not PASS, not permission for gameplay, not postponement of measurement-tool correctness. Thresholds/modes, Release/natural-spawner and exact verification sequence still require agreement.

**DEC-013 неизменен:** [TASKS §DEC-013](https://github.com/Vskurilov/goblin-survivors/blob/6d1977e262fcca28ce66e371b55ff68472e0a527/coordination/TASKS.md#L199-L221). Изолированная debug stress + external A/B harness; fail-closed, strict comparisons, Historical/Current/Custom pools без лимита типов, Inspector/CLI, immutable snapshot; full applicable A/B, CSV/traces, backend identity, sensitivity, exact handoff. Production Main.tscn, gameplay, C++, DLLs, resources вне scope; сохранить fallback, RNG, формулы, сигналы/порядок событий и Inspector. Fixed-FPS/headless functional ≠ GUI Performance.

- RH-A OPEN/BLOCKED; R14/R15 PARTIAL; S03/04/05/08 §4, R05 отдельный RH-B. Не повторять прежние тесты без изменения контракта/конкретного пробела.
- Exact 02.4e Extended 20261204-211448-237 / Full 20261204-212142-064 не найдены в canonical Drive; RES-023 02.4h distinct, QA оценивает замену/fresh replay, руководитель отдельно утверждает риск. Embedded 02.4h handoff/manifest исторически NOT RUN и one-minute label; [supplement §32](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1467-L1518) и RES-023 подтверждают реальные прогоны. Developer сверяет supplement, оригиналы неизменны. FAIL_STRICT сохранён.
- RES-009 / 02.4c и 02.4r3 diagnostic MEASURED_NOT_A_PERFORMANCE_VERDICT не текущий сертификат (exact source — прежний STATE §5). Release/natural-spawner scope отдельно. Full QA: exact handoff/candidate/manifest, действующие gates, отдельный отчёт → решение об интеграции → интеграция руководителем → diff/регрессии → отдельная приёмка.
- PERF-PRE-GAMEPLAY-001 обязателен после C8.1b и согласованных bugfix, до gameplay: сопоставимые RAMP 1000/2000/3000, mixed, synthetic projectile stress, mass death на ПК руководителя; raw CSV и условия, mean/P99/max, >16.67 ms share, simulation rate, _act/core/separation/Shots/render, death spikes. Решение о запасе и необходимые оптимизации, BACKUP-001 до gameplay; C8.2 deferred, PERF-001 отдельно, DESIGN-002 BLOCKED. Не выводить стабильные 60 FPS из среднего или TI1.

## 6. Зависимости

| Владелец | Действие |
|---|---|
| Developer | Design-only handoff R14/R15, test matrix, evidence reuse, minimal runtime, rollback. Missing 02.4e / RES-024 exact originals отдельно |
| QA | Independent review после handoff; предложение Performance boundary совместно с Developer |
| Координатор | Передать review/план руководителю; проверить C.2 и остаточные архивные действия (§9) |
| Руководитель | Отдельно утвердить реализацию, Performance criteria, 02.4e substitution, RH-B, Release/natural-spawner; integration/acceptance после gates |

ADM-017: C owner profiles → D templates → E entrypoint/mirror → F CT → G explicit acceptance; не активировать сокращённое чтение/регистрацию досрочно.

## 7. Точный следующий шаг QA

**Действие:** после Developer handoff DEV-C8.1b-RH-A-R14R15-PLAN — независимое review контрактов и test matrix: frozen identities (§2), DEC-016, producer/trace formats, fail-closed, strict comparator, compatibility/rollback, positive/negative/restored, minimal runtime, reuse evidence (rule 8). Вместе с Developer подготовить Performance boundary без ослабления текущих критериев. **Выход:** review точной версии проекта, замечания, риски, критерии, передача координатору и руководителю на отдельное одобрение; ID проверить. До handoff review NOT RUN; implementation/runtime/integration не разрешены. No broad rerun.

Административно: завершить только согласованные документы C.2, передать coordinator commit/diff/blob/readback и карту исторических ссылок; не закрывать ADM-017.

## 8. Границы полномочий

PROJECT_RULES v2.0 (29 правил), ROLES v2.0, CONTINUITY_PROTOCOL v1.7, CT v1.6, MILESTONE_ARCHIVE_PROTOCOL v1.4. QA ведёт только qa/, новый отчёт вместо переписывания прежнего verdict; Developer исправляет технику, координатор регистрирует, руководитель утверждает scope/criteria, integration и acceptance. C.2 — пять согласованных QA-документов, по одному после одобрения; REPORT_TEMPLATE только предложения для D. Не менять game/Runner/DLL/resources, coordination/, plans/, design/, старые отчёты, архивы, gates или историю.

До активации ADM-017 прежний BOOTSTRAP/регистрация; DEV_LOG INDEX по DL-11. Правило 16: fresh HEAD, исходный файл, scope/diff → commit/diff/blob/readback; при неопределённости проверить side effects, конфликт — stop, no force push. Preflight/checkpoint, owner-based preservation, CHECKPOINT ADVISED, EMERGENCY HANDOFF, branch/new chat по протоколу. CT round-trip в отдельном реальном чате. PASS WITH RISKS — все обязательные критерии; FAIL — нарушение; BLOCKED — недостаточность evidence; NOT RUN/PARTIAL ≠ PASS. Чужой runtime/static/offline/synthetic/replay/archive ≠ новый live run.

## 9. Milestone archive checkpoint

Текущая регистрация: [RESOURCE_INDEX v3.4](../coordination/RESOURCE_INDEX.md), [TASKS v3.21](../coordination/TASKS.md), [DEV_LOG archive event](https://github.com/Vskurilov/goblin-survivors/blob/6d1977e262fcca28ce66e371b55ff68472e0a527/coordination/DEV_LOG.md#L1028-L1043).

| Пакет / ресурс | Статус и необходимое действие |
|---|---|
| ARC-C8.1A-QA-001 | PARTIAL; 11 registered files (manifest + 6 CSV + 4 ZIP); baseline raw CSV и reproducibility kit/scripts отсутствуют, exact originals либо owner-approved limitation |
| ARC-QA-RELEASE-001-QA-001 | ARCHIVE PASS; QA READY/coordinator PASS; исторический scope only |
| ARC-C8.1b-DEV-001 | ARCHIVE PASS, REV-02 RES-019/026, [manifest](https://docs.google.com/document/d/1HpYTlgk8FRhq-KZ3W2rQE8FjiSOFXFkrdBZgj0HNGBg/edit); REV-01 preserved |
| ARC-C8.1b-TI1-DEV-001 | ARCHIVE PASS, REV-01 RES-020/021, [manifest](https://docs.google.com/document/d/1-ASY6iJ3YlHlk7_xAjAi7jupNXSQiGkNs52AchGrrWU/edit); 2 reused ZIPs, 6400303 B |
| ARC-C8.1b-RH-A-003-QA-001 | ARCHIVE PASS, REV-01 [manifest](https://github.com/Vskurilov/goblin-survivors/blob/d089529457fd631296b7dd44f91c8de1b8cdee13/qa/reports/C8.1/QA-C8.1b-RH-A-003.md#7-qa-owned-archive-manifest--rev-01); RES-025 [QA reproduction](https://drive.google.com/file/d/1pF6VXYv6JRlhFyU1GWpHBwVftUHjEdDd/view), 15742 B, SHA `075fb853f51968efa12b3d5e64de918e8e4eeeb5f7f63f994f7c1d1c42565088`; parent `1zPmJN5fIhotya3ALGVcF9QSi8nmH2vBj`; QA source/upload/readback SHA equal, CRC11 entries/10 sums PASS; coordinator metadata SHA/parent/readback and registration, no fresh coordinator bytes rehash. Technical verdict BLOCKED unchanged |
| RES-025 prior repro | RUNNER-AUDIT-001 / RH-A-001 registered metadata; RESOURCE_INDEX / previous STATE §9 |
| RH-A-002 QA-run / Transfer | Registration NOT CONFIRMED; establish availability/ownership of originals, verify and register, see below |
| RES-024 final revision-fix | UNKNOWN exact final availability; original 02.4i distinct, QA + Developer establish provenance |

Release archive correction: original Kit v4 path-qualified 17/17 sums, не 18/18; ARCHIVE-FIX-01 CRC/19/19, root18/18, baseline6/6, source/config5/5 byte identical. Developer-owned, оригиналы сохранены. Exact metadata, hashes, RES-025 prior repro и ссылки — RESOURCE_INDEX и previous STATE §9.

RH-A-002: QA-run 1436904 B, `801023ef48149d09bd2eb058c664c1e5a3d7024efa246ef32ce32b1399e501ae`, 1140/1140 inner sums; Transfer ZIP 8890594 B, `ba4786f3d153c3d6b4f08b8a18e13ab41a7684b59868663c5f568ef6f35dc7c2`, 24/24 manifest, owner/creator UNKNOWN. Отсутствие регистрации ≠ отсутствие файла. QA уточняет originals/владельца, SHA/CRC/parent/metadata и manifest. Прочие identities — previous STATE §9, RH-A-002 §3. Не дублировать, не менять права. Архив ≠ QA PASS или BACKUP-001. Для этой правки только Markdown; NO ARCHIVE ARTIFACTS — предложение, не регистрация и не закрытие старых actions.

## 10. Источники и историческая навигация

На закреплённом HEAD: PROJECT_ENTRYPOINT v2.6, PROJECT_RULES/ROLES v2.0, CONTINUITY_PROTOCOL v1.7, CT v1.6, MILESTONE_ARCHIVE_PROTOCOL v1.4, RESOURCE_INDEX v3.4, TASKS v3.21, DEV_LOG v1.27 (DL-11 index + relevant events); QA_RULES v1.0, README v1.5, TEST_PLAN/REGRESSION v1.0, QA_STATE_TEMPLATE. Версии профиля актуализируются C.2, шаблон — D. Entrypoint §5 устарел, текущие решения TASKS/DEV_LOG. Новые raw evidence, локальный checkout, runtime, CT в C.2 NOT RUN.

**История:** [точный предыдущий QA_STATE, 08.12](https://github.com/Vskurilov/goblin-survivors/blob/6d1977e262fcca28ce66e371b55ff68472e0a527/qa/QA_STATE.md) (blob в заголовке). §2–3 L22–99 — exact identities/runs/conditions; §§4–8 L101–166 — прежние риски/критерии; §§9–10 L167–240 — archives/полная карта исторических ссылок. Ссылки на старые разделы только с pinned SHA. [До RH-A-003](https://github.com/Vskurilov/goblin-survivors/blob/4ac8470b189284b672247cffaef359d01c081963/qa/QA_STATE.md), [до ADM-016 refactor, §§1–22](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md), [исторический Developer STATE §§30–33/50/53/61–64](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md).

Карта старых диапазонов — previous STATE §10; передать координатору, не менять его документы. Commit/blob/diff/readback — после разрешённой публикации. Новые runtime, CT и приёмка ADM-017 NOT RUN.
