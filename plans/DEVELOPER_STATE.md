# DEVELOPER_STATE — рабочее состояние разработчика

**Checkpoint:** 2026-12-08 (+03:00; точное время не фиксировано) — ADM-017 / C.1.
**Роль / владелец:** Developer (разработчик и соавтор); запись только `plans/DEVELOPER_STATE.md`.
**Pre-write main HEAD:** `4127084307107888d1801937238e7281883a8407`.
**Published game SHA / candidate base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`.
**Previous STATE:** [точная редакция](https://github.com/Vskurilov/goblin-survivors/blob/112db9cf6e2d8112bd9c220c9d735e29a4ab7c15/plans/DEVELOPER_STATE.md#L1-L238), blob `f7043e1e2ab9e702c0b41eb3eda2ea40b1f70aad`, 51078 символов.
**Статус:** DEV-C8.1b OPEN / NOT ACCEPTED; RH-A OPEN/BLOCKED. Следующий технический пакет — DEV-C8.1b-RH-A-R14R15-PLAN, DESIGN ONLY / NOT RUN.

## 1. Текущая позиция

C8.1b, вариант B DEC-013, внешний frozen Runner 02.4x и отдельный TI1 overlay; не интегрированы. Developer S01–S08, S09.1–S09.6 выполнены в заявленных границах. RH-A-003 независимый аудит DONE — BLOCKED. Последний принятый игровой срез C8.1a (02.12), QA-RELEASE-001 (03.12) PASS WITH RISKS на game SHA, не C8.1b Release. Compare game/base → pre-write main: +309/-0, 33 пути только coordination/, plans/DEVELOPER_STATE.md, qa/, design/; administrative HEAD ≠ game/candidate. Параллельный C.3 design docs не меняет источники Developer.

Канон статусов/критериев — [TASKS v3.21](https://github.com/Vskurilov/goblin-survivors/blob/4127084307107888d1801937238e7281883a8407/coordination/TASKS.md); решений — [DEV_LOG v1.27](https://github.com/Vskurilov/goblin-survivors/blob/4127084307107888d1801937238e7281883a8407/coordination/DEV_LOG.md); ресурсов — [RESOURCE_INDEX v3.4](https://github.com/Vskurilov/goblin-survivors/blob/4127084307107888d1801937238e7281883a8407/coordination/RESOURCE_INDEX.md); независимого verdict — [RH-A-003](https://github.com/Vskurilov/goblin-survivors/blob/4127084307107888d1801937238e7281883a8407/qa/reports/C8.1/QA-C8.1b-RH-A-003.md). ADM-016 CLOSED; ADM-017 IN PROGRESS, новые CT NOT RUN, сокращённый BOOTSTRAP ещё не активирован. DEC-013: C8.1b → согласованные bugfix → обязательный PERF-PRE-GAMEPLAY-001 → решение руководителя и необходимые работы → BACKUP-001 перед gameplay → gameplay. C8.2 deferred, DESIGN-002 BLOCKED.

## 2. Активная задача

ADM-017 / C.1: owner STATE refactor по CO-01—30, после B.1—B.3; только этот файл, без изменения scope, QA criteria, других документов, Runner, game patch, DLL или Drive. Coordinator verification и общая синхронизация отдельно; ADM-017 не закрывать.

Следующий технический пакет [DEV-C8.1b-RH-A-R14R15-PLAN](https://github.com/Vskurilov/goblin-survivors/blob/4127084307107888d1801937238e7281883a8407/coordination/TASKS.md#dev-c81b-rh-a-r14r15-plan), P1* (предложенный приоритет), Developer — проект, QA — independent review, координатор — регистрация, руководитель — утверждение. [DEC-016](https://github.com/Vskurilov/goblin-survivors/blob/4127084307107888d1801937238e7281883a8407/coordination/TASKS.md#L188-L198), решение 08.12.2026 22:37 +03:00:
- R14: producer-backed versioned contract — per-metric counts, denominators, applicability, raw samples/window coverage; tick-frame/all-frame раздельно, fail-closed. TI1 reference diagnostic, не замена Runner.
- R15: versioned trace grammar, tuple/vector/event/shot structure и binary provenance/canonical bytes либо честно ограниченный проверяемый слой, fail-closed для неподтверждённого digest. Не реконструировать binary shot-state hash из lossy text; strict byte-exact comparator/FAIL_STRICT неизменны.
- Будущий результат: варианты/риски, точные file/format boundaries, compatibility, minimal change plan/rollback, positive/negative/restored matrix, minimal targeted runtime и evidence reuse, русский handoff; вместе с QA — точная Performance boundary. Только проектирование. Отдельное review и approval до реализации/новых runtime; не начинать в C.1.
- S09.6 функционально достаточен только для exact frozen 02.4x с documented variance; raw strict failure неизменён. Не повторять six-run triplet только из-за variance; применимость к новому кандидату оценивает QA по правилу 8. R14/R15 PARTIAL, defer не утверждён. Направление отдельного обязательного post-QA Performance gate до gameplay утверждено, точная редакция pending; действующий QA-FINAL criterion пока сохраняется.

Полный Runner Hardening Plan [исторический §33](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1519-L1630); RES-024 [PLAN-001](https://drive.google.com/file/d/1AB1Ik7R2MPAf07uYu9KHTa_jFqwrFvpl/view), 30698 B, SHA-256 `0ad889eb49de317592db2b62f5250f901c1fb994034cd3e9b649bf448bbdd66e`. Producer freeze уточнён только §50/64, R05 отдельный RH-B.

## 3. Последняя завершённая контрольная точка

**RH-A-003 (08.12):** [отчёт](https://github.com/Vskurilov/goblin-survivors/blob/4127084307107888d1801937238e7281883a8407/qa/reports/C8.1/QA-C8.1b-RH-A-003.md), commit `d089529457fd631296b7dd44f91c8de1b8cdee13`, blob `c444e8c0bc34e779fb16c8df3c10633405e01df5`; DONE — BLOCKED / RH-A OPEN. RES-019—021 exact bytes/CRC PASS, 22 unique nested ZIP identities, 1191/1191 deduplicated sums. Independent apply/reverse byte-exact base/reference; only stress_test.gd; both base DLL rehashed; 255 inventory records compared (не rehash всех host files), 14 measured process records bound; no new live independent Windows/Godot observation. EXE hash recorded only.

**S09.6 (07.12, Developer + archival QA):** обе backend, RAMP24, seed7 Historical, warm1/measure5, cap1 60 TPS, profile OFF. Positive/restored: 300 logical/physics ticks, 300 tick-frame samples, 0 gaps, complete1, exit0; negative: 300 ticks, 287 samples, 3 gaps, complete0, header-only sidecars, INVALID rows=0, DRAW_COVERAGE_INCOMPLETE / expected exit2, zero cap/boundary errors. 42 process records, 40 exit0 + 2 expected exit2, no timeout. Mutation S096C-RENDER-LOOP-OFF-250MS-V1, render OFF tick10 → ON tick25, 250482/250220 µs; independently replayed and removed, exact source restored. Exact mutation/phase/transfer SHA-256 and original CRC/sums: [RH-A-003 §3](https://github.com/Vskurilov/goblin-survivors/blob/4127084307107888d1801937238e7281883a8407/qa/reports/C8.1/QA-C8.1b-RH-A-003.md#L39-L64), [previous §3](https://github.com/Vskurilov/goblin-survivors/blob/112db9cf6e2d8112bd9c220c9d735e29a4ab7c15/plans/DEVELOPER_STATE.md#L32-L45).
- NVIDIA 32.0.16.1088 → 32.0.16.2147 (restored); only stable-runtime field difference driver_info. Raw wrapper BLOCKED_OR_FAILED / ValueError: runtime environment differs / backends empty. Developer PASS_WITH_ENVIRONMENT_VARIANCE; independent functional PASS WITH RISKS; strict same-environment BLOCKED. DEC-016 accepts functional sufficiency for this candidate only. No same-driver Performance or causal attribution solely to restoration. all_frame_budget_status=UNVERIFIED_NO_ALL_FRAME_SIDECAR; trusted_identity=null / DIAGNOSTIC_ONLY_NO_TRUSTED_IDENTITY.
- TI1 independent targeted PASS (см. §6), not R14/R15 closure. Three archive registrations completed (§11); no repeated audit/upload/registration.

## 4. Архитектура и контракты

### 4.1. DEC-013: immutable gameplay / debug scope
- External Windows A/B harness, isolated debug stress, fail-closed, exact base/candidate/patch/DLL, disposable Base/Candidate. Historical fixed pool; Current actual Spawner.enemy_pool; Custom ordered arbitrary pool incl repeated weighted entries, Inspector/CLI, no six-type limit; record pool/order/weights/actual participation. Historical ≠ Current workload.
- Benchmark immutable snapshot; intervention invalidates comparability. Interactive validated changes between windows with revision ordering; backend/seed/scenario new run. Reduce crowd via Horde.remove, not death/kill/XP/gem. Interactive probe sets SceneTree.current_scene only in disposable probe; production AoeWeaponData unchanged. _run_seed immutable debug metadata, not RNG change.
- No gameplay/Main.tscn/C++/DLL/resource/scene change; preserve fallback, Inspector/contracts, signals/order/formulas/RNG/targeting/death/effects. No tolerance or strict FAIL relabel. Full A/B matrix affected contracts; fixed-FPS/headless ≠ GUI performance; actual/requested backend distinct, mixed/unknown not clean. Rule 8 sensitivity; raw failures preserved, rollback via disposable exact apply/reverse; handoff in Russian.

### 4.2. RH-A / R/S contracts
- RH-A R01–R04,R06–R18 + external S05–S08, S09 synthetic executable E2E and targeted real runtime; R05 RH-B separately. Exit: 17 non-R05 defects addressed or explicit owner defer with affected gate disabled/BLOCKED; original 70 test intentions and new negative/restored regressions, truthful legacy replay, recoverable kit and scoped verdict. R01–R13 (R05 excepted) and R16–R18 scoped QA PASS, not broad runtime. [R/S matrix / workflow / exit criteria](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1561-L1630).
- Exact-density immortal cohort deaths=kills=0, no unauthorized additions/replacements; natural-spawner not limited to zero death. Exact target captured windows only. TPS/cap/nominal ticks pinned before launch, observed separately. Full 10s cap2 600/601 PASS, 602 FAIL; lowfps separate expected cap. Physics ticks, tick-frame, all-frame distinct; tick-frame timing ≠ display FPS. R05 fractional 5.01min cap2 36–37 PASS, 35/38 FAIL proposed integer plan only; unsupported fractions not PASS.
- Typed unique schemas, integer counts (not bool/float), nonnegative finite values, arrow/shot conservation and sampled min/avg/max; arrows=0 absent corresponding enemies not defect. FPS/game speed derived from frames/wall/game time, bounds/rounding per contract; reject malformed/aborted/incomplete rows by default. Per-window/global tick-frame budget recompute raw (1000/60,1000/30); all-frame summary UNVERIFIED without raw. No arbitrary tolerance.
- Anchored completion/prefill/interactive markers, exact CSV reconciliation; expected negative allowlist, ANSI strip log analysis only; unexpected engine error/fatal/timeout not hidden. Pinned discovered/executed/failed/skipped counts, no zero-test/skip PASS; real child process records, timeout workload/warmup/slow sim. First managed phase failure evidence, atomic ZIP, external trusted SHA before import/extract, fresh safe extraction, inventory/manifest/CRC/SHA checks (not signature). Legacy only pinned kit/spec/argv/project proof; missing UNKNOWN/BLOCKED, preserve original bytes/verdict.
- Trusted runtime exact executable/build/DLL/renderer/driver/window/VSync/OS/CPU/GPU, source/workload/seed/pool/backend, isolated user-data/cache, process binding; only approved comparison axis. Missing/incompatible identity BLOCKED/diagnostic. R14 producer counts/denominators/on-off applicability and finite nonnegative samples; R15 trace grammar, structure, strict bytes/digest distinct. Synthetic E2E uses production validators/lifecycle, no production synthetic CLI. Residual S03/04/05/08 §7.

### 4.3. Approved Physics Frame Accounting (§50)
- Schema1 separate SceneTree process-frame callbacks and physics grouping by Engine.get_process_frames(), completed non-paused edge ticks, observed cap min/max/max steps, violation/boundary counters and zero/multiple-process-callback draw-gap intervals. Original render-based frames/tick_frames/window_ticks, scenario duration/load and timing/profile denominators unchanged. Benchmark invalid PHYSICS_CAP_VIOLATION, PHYSICS_CAP_CHANGED, PHYSICS_ACCOUNTING_INCOMPLETE or DRAW_COVERAGE_INCOMPLETE; preserve abort note, window_complete=0, INVALID/exit2.
- External frame_accounting.py/validate_extended.py/validate_stress.py independently check counters, keep pinned cap/gates; fresh run_ab requires schema1 before generic abort gate; no downgrade. Historical explicit replay uses old strict contract without invented fields; no auto retry/accept gap. Only debug scripts/debug/stress_test.gd approved, C++/DLL/Main/gameplay unchanged. S08 collector, S07 verifier, strict trace comparator, profile contract, probes, wrapper, 6 frozen traces byte-identical.
- DIAG-A mechanism observed, historical trigger 151343 UNKNOWN, raw failure preserved; callback not continuous observation, indefinite absence post_draw external timeout; bookkeeping may affect timing. [§50](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1793-L1802).

### 4.4. TI1 diagnostic overlay (§64)
Only all-frame raw, profiling sample counts/raw values for single-window RAMP; exact frozen 02.4x/S09.6/production unchanged. Launcher/auditor v1 not certified multi-window/other scenario. Counts are frame accumulators not calls; raw draw boundaries not display present; independent timer calibration NOT RUN. No general Performance, Release, trusted live identity or 60 FPS claim. R14 PARTIAL in frozen Runner, R15 unchanged. S09.6 negative mutation disposable only. [§64](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1935-L1942).

## 5. Техническая база и артефакты

SHA-256 except Git SHA/blob. External candidate has no Git commit SHA (N/A). Independent RH-A-003 §2 verified identities; no fresh binary/runtime rehash in C.1.
| Объект | Полная identity / SHA-256 | Статус / источник |
|---|---|---|
| Published game/base (Git SHA) | `bbe494e7ba127b560aba87d233551e53f1ab78de` | [game commit](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) |
| Base stress Git blob | `bb498b066460372f720a61d1509d71d62459d6b9` | Пин исходной базы |
| Candidate stress Git blob | `47c138421395afbf80e6a900e076110a40e2bf89` | 02.4r2/02.4x, внешний кандидат |
| C8.1b candidate source | `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403` | only scripts/debug/stress_test.gd; NOT INTEGRATED |
| C8.1b full game patch, 56,140 B | `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90` | [§50 provenance](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1795-L1799) |
| Frozen Runner ZIP 02.4x, 5,311,468 B | `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf` | DRAFT-02.4x-RH-A-S09-RESTORE-E2E; 549 members / 548 hashes; nested exact in RES-020 |
| External S07 verifier | `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b` | Verify before extraction/import |
| S09.5 Runner incremental patch, 11,938 B | `cba2fba14d948f088d619c27278bb0b7f7ce5d3376464033828b87c4abe390ce` | External Runner only; [§61](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1903-L1913) |
| TI1 overlay | `0b36cec7d94916237f08b72f5f630a90c09f75acf9bc8ccfef7ff66a8d01e0e2` | Separate diagnostic |
| TI1 debug producer | `2ff08104f8f4f4c5e44169a3b3c7232a9201d406c86c2a42539525081da5d181` | Only stress_test.gd in overlay |
| RES-019 S09.6 final Developer handoff ZIP, 6,630,579 B | `9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8` | [Drive](https://drive.google.com/file/d/1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q/view) |
| RES-020 TI1 kit, 5,211,789 B | `d73a11dc6511da0019df9039e8ab6c7407145836fa0a7422921162bcccc00282` | [Drive](https://drive.google.com/file/d/1rBTVfiY8zA04mzspHfCYcEVlGcGX88Lp/view) |
| RES-021 TI1 runtime evidence, 1,188,514 B | `765acdd68eff17769d7bb2bfa6447b0c86e168274bbdfc9de263f5061cd1612b` | [Drive](https://drive.google.com/file/d/1SHvkGHiVgrE9ZvixU3jVP3Zd84VgS4py/view) |
| S09.5 final evidence Linux / 8,433,793 B | `67c90f036f755aed153b0fe7b91824cef9f6b20cffa7ae84a6359cae1c5fbb45` | Library libfile_786956093ef48191b0908c7d380a311a, [provenance](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1903-L1913) |
| S09.5 Windows diagnostic ZIP / 1,193,104 B | `ce46c0187e70c38f505ff4b03e69fad2fc5691307537c00f3608f828dff58c97` | S095-20261206-230437-063.zip; Library libfile_629b9c695cd081918ebfd03758ef717c |
| Debug DLL recorded SHA-256 | `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e` | Prior Windows loaded module path/disk identity; [§47](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1765-L1773), both DLL hashes pinned per source inventories |
| Godot editor EXE SHA-256 | `9e6d7adfc840d96a0f5e009066c6515fe3456bf07be85c634ee8df06e396c9aa` | Godot 4.6.3.stable.steam.7d41c59c4, DEBUG editor |
| Base stress source | `a3affa09bf3c94b0b5f9c3b129a309104edbfca1335f9dfe4cd72e9dcc9dc306` | independent reverse replay + GitHub base |
| Release DLL 401920 B | `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2` | unchanged, binary identity QA PASS, Release runtime NOT RUN |
| TI1 launcher | `2eebc2f688331677a8df9e5ba6378c0b1d9541ee2c8858e2bdb24bc319fdc4c1` | diagnostic |
| TI1 auditor | `630307afb3a68f9c1faf5294614f5f71951eb404d8ba7ee42150501eabd306f4` | diagnostic |
| RES-025 RH-A-003 reproduction ZIP 15742 B | `075fb853f51968efa12b3d5e64de918e8e4eeeb5f7f63f994f7c1d1c42565088` | [Drive](https://drive.google.com/file/d/1pF6VXYv6JRlhFyU1GWpHBwVftUHjEdDd/view), QA-owned |

**Diff / rollback / dirty tree:** Developer apply/check/reverse PASS; RH-A-003 independent exact reverse/apply PASS. Only scripts/debug/stress_test.gd; both DLL unchanged, 255 inventory records, before/after unchanged, TI1 differs only debug producer. Last known owner checkout game/base, modified scenes/Main.tscn and scenes/debug/stress_test.tscn, untracked C8.1-profiling.patch; disposable Git archive excluded local edits. Current local branch/git status/full diff/untracked/DLL identity UNKNOWN, no local access; do not reset/overwrite. Rollback reverse patch in disposable copy, verify byte-exact base, no DLL swap; rollback runtime NOT RUN. Integration only owner after QA and decision.

Historical 02.4h source, patch, candidate blob, RES-013/014/023 archive SHA and URLs: [previous §5](https://github.com/Vskurilov/goblin-survivors/blob/112db9cf6e2d8112bd9c220c9d735e29a4ab7c15/plans/DEVELOPER_STATE.md#L103-L103) / RESOURCE_INDEX; not interchangeable with 02.4x or automatic substitution for missing 02.4e.

## 6. Проверки и измерения

- RES-014 02.4h five-minute Endurance: independent scoped PASS WITH RISKS; Windows11 build22631, Godot 4.6.3 Steam DEBUG; 4×30 complete windows (600–601 ticks/window), totals 18000/18000/18000/18007, exact 1000 alive each captured tick, zero violations; not continuous between windows, natural-spawner, Release, Performance, full parity.
- RH-A offline 185/185, 21 modules, Linux+Windows, zero failed/skipped; S07 548/548 frozen hashes; S09.1–S09.5 17 synthetic restore sequences / 51 real child launches; not Godot. Legacy replay exact scoped, original verdicts preserved. Full provenance, Library IDs, ZIP/legacy counts [previous §6](https://github.com/Vskurilov/goblin-survivors/blob/112db9cf6e2d8112bd9c220c9d735e29a4ab7c15/plans/DEVELOPER_STATE.md#L105-L139) and original §§61–62.
- S09.6 functional PASS WITH RISKS accepted DEC-016 for exact 02.4x; raw wrapper BLOCKED_OR_FAILED; §3.
- TI1 run TI1-20261207-204409-86519fa5: Developer PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY; independent targeted archival reconciliation PASS, 23/23 stock offline + 10/10 independent offline negative/restored rejection checks. 8 single RAMP windows, Native/GDScript × profiling ON/OFF × capture ON/OFF, 1000 enemies, seed7 Historical, warm1/measure5, cap1 60 TPS. Windows11 build22631, Godot 4.6.3 Steam editor DEBUG, i5-9400F / RTX4060 Mobile D3D12, NVIDIA 32.0.16.2147, 1280×720 VSync OFF. 56 process records exit0, no timeout, unique nonces/PIDs, trusted_identity=null. 300 ticks/samples per window, complete1, zero gaps/cap/boundary errors. 2400 tick-frame values, 14663 all-frame raw, 26988 profiling readings; Native ON 22248, GDScript ON 4740; 52 metric rows incl OFF/N/A, blank unavailable values; count/denominator/budget/percentile reconciliation. 10 mutations rejected (count/budget, negative accumulator, seed, wrong/duplicate index), restored originals PASS. Exact child archive hashes, 8-run table in RH-A-003 §4.
- TI1 tick mean ms capture OFF→ON: Native profile OFF 4.862→4.888, ON 4.851→4.930; GDScript OFF 15.329→15.226, ON 15.205→15.383. Native ON Horde 3.056 / Act 2.500 / Separation 0.367 / Shots physics 0.515 ms; GDScript Horde 11.287 / Act 2.449 / Separation 8.304 / Shots physics 2.363. Nested timings not additive. One repeat, no stable overhead/FPS conclusion; Native Act investigation hypothesis, not C8.2 authorization. Capture-OFF draws not raw all-frame samples. No new Godot negative runtime/independent live observation, no display-present, multi-window or general Performance.
- Historical 02.4h Extended PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY; Full FAIL_STRICT, same_backend PASS, known_baseline_exact=true, six frozen traces, first differences lines/byte offsets 286/87688,1522/5013785,298/111811. Full Long30s cap24 not endurance; RES-014 parity NOT RUN. 02.4r3 historical MEASURED_NOT_A_PERFORMANCE_VERDICT; S08 historical aggregate scoped measured processes only. Full historical evidence §12. No automatic broad reruns.

## 7. Открытые вопросы, дефекты и технический долг

Полные критерии — TASKS; текущие ограничения:

| ID | Остаточный gate |
|---|---|
| R14 / R15 | PARTIAL в 02.4x. DEC-016 design-only; plan + independent QA review + отдельное approval; no defer/implementation. |
| R05 / RH-B | Deferred; owner chooses integer tick plan or reject unsupported fractional durations before launch; QA criteria/regression separately. |
| S03 / S04 | PARTIAL: live-edit runtime negative/restored; Inspector, live user:// aliases/junctions, full producer scope unconfirmed. |
| S05 / S08 | PARTIAL: actual disk-full/mid-write NOT RUN; no fresh independent trusted Godot runtime identity. |
| DEBT-QA-003 | OPEN, historical strict cross-backend FAIL; preserve frozen traces and strict assertions. |
| QA-C8.1b-FINAL | PARTIAL/PENDING/BLOCKED. Exact handoff/manifest, original 02.4e Extended/Full or expressly approved substitution after QA, strict/backend traces, positive/negative/restored, current Performance requirement until precise DEC-016 boundary approved. |
| QA-C8.1b-PERF | BLOCKED: R14, S08 and owner-approved comparable methodology; exact criteria pending. |
| QA-C8.1b-RELEASE / natural-spawner | NOT RUN / NOT certified current candidate; decide scope; RES-014 not proof. |
| QA-NATIVE-001 / QA-LIFECYCLE-001 / PERF-C8.1a | OPEN separate debts (native negative mutation, gem/drop callback/reentrancy, RAMP2000/3000). |
| PERF-PRE-GAMEPLAY-001 / DEV-C8.2 | Mandatory after accepted C8.1b and approved fixes, owner decision before gameplay; C8.2 deferred. |

PERF-PRE-GAMEPLAY-001 per DEC-013: compare historical optimization plan against actual code/CSV; RAMP1000/2000/3000, mixed, synthetic projectile stress distinct from arrows=0, mass death and necessary workloads; exact build/platform/seed/mode/backend/scene+resource hashes, counts, profile on/off, repeats/raw CSV, mean/P99/max, >16.67ms share, simulation speed, _act/core/separation/Shots/render, death peaks/headroom. Owner machine decides, no stable 60 FPS from mean. PERF-001 later separate.

## 8. Зависимости и передача

Developer → QA: §2 design package; rule 8 applicability of existing sensitivity evidence to new candidate determined by QA. Independent review, joint Performance boundary proposal → coordinator → separate leader approval. No repeat broad tests without specific changed criterion. Owner decides historical 02.4e substitution, R05/RH-B, Release/natural-spawner, exact Performance criteria; later integration and acceptance. Integration NOT DONE, acceptance NOT ACCEPTED.

Coordinator: verify C.1 commit/diff/blob/readback and historical references (§12); register owner work, not ADM-017 closure. PROJECT_ENTRYPOINT §5 still reflects old RH-A-003/manifest pending navigation: propose correction at authorized synchronization; do not edit here. Historical QA reports unchanged. Future integration requires local checkout/identity check §5.

## 9. Точный следующий шаг

**Developer — DEV-C8.1b-RH-A-R14R15-PLAN (AUTHORIZED DESIGN ONLY / NOT RUN)**. Separate technical package after fresh BOOTSTRAP: use DEC-016, TASKS, exact 02.4x/RES-019 and TI1/RES-020—021, RH-A-002/003, applicable engineering guidance. Draft two contracts + minimal change/rollback/test plan (§2), independent QA review, then separate leader approval before implementation. Frozen Runner/game/patch/DLL/overlay unchanged. C.1 did not begin R14/R15 design or implementation; no runtime. No repeated RH-A-003 or registered archive actions.

## 10. Границы полномочий

[PROJECT_RULES](../coordination/PROJECT_RULES.md) rules 1–12,16,23–24,27–29; [ROLES](../coordination/ROLES.md) §3/7; [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md) §§4–6,12–13. Only own STATE write; C.1 documentation only. Until ADM-017 activation previous mandatory BOOTSTRAP/archive procedures apply. Historical ADM-010 CT-01–08 and ADM-013 CT-09 PASS WITH RISKS retained; revised operational CT/clean-chat round-trip NOT RUN. Unknown write outcome: reconcile first, no blind retry. General procedures maintained in canonical rules.

## 11. Milestone archive checkpoint

[RESOURCE_INDEX registered packages](https://github.com/Vskurilov/goblin-survivors/blob/4127084307107888d1801937238e7281883a8407/coordination/RESOURCE_INDEX.md#registered-milestone-packages-arc) supersedes previous owner pending. Three registrations complete, no new upload/registration:
| Package | Status / exact manifest |
|---|---|
| ARC-C8.1b-DEV-001 | ARCHIVE PASS; RES-019/026, [S09.6 REV-02](https://docs.google.com/document/d/1HpYTlgk8FRhq-KZ3W2rQE8FjiSOFXFkrdBZgj0HNGBg/edit), [RES-026 handoff](https://docs.google.com/document/d/1ium7y1korqmAqTEUSjCRoaSQSWNPXI5A5IXwPROjJPs/edit), 6630579 B + native Doc. |
| ARC-C8.1b-TI1-DEV-001 | ARCHIVE PASS; RES-020/021, [TI1 REV-01](https://docs.google.com/document/d/1-ASY6iJ3YlHlk7_xAjAi7jupNXSQiGkNs52AchGrrWU/edit), 6400303 B; coordinator assigned ID. |
| ARC-C8.1b-RH-A-003-QA-001 | ARCHIVE PASS; QA RES-025, RH-A-003 §7 manifest REV-01, 15742 B; technical BLOCKED unchanged. |

Coordinator checked content/metadata/parent, IDs and sizes/SHA for 4 ZIPs; QA rehashed RES-019—021 (22 unique ZIPs/1191 sums), QA reproduction CRC11/10 sums, coordinator reused reported checks plus fresh metadata. Native manifest provider sizes now 5017/4611 B (1024 B historical), no binary SHA for Docs. No fresh rehash/upload/permission change in C.1. Prior Library IDs, manifest REV-01, SHA/CRC details [previous §11](https://github.com/Vskurilov/goblin-survivors/blob/112db9cf6e2d8112bd9c220c9d735e29a4ab7c15/plans/DEVELOPER_STATE.md#L186-L202). Archive PASS ≠ technical acceptance/full backup.

Remaining resource blockers: 02.4e Extended 20261204-211448-237 / Full 20261204-212142-064 not in canonical Drive; RES-023 not automatic substitute. 02.4d Full 20261204-194837-110 / Endurance 20261204-200714-787 CHAT-LOCAL / NOT ARCHIVED; 02.4h smoke 20261205-103628-048 absent, confirm need before preservation. RES-024 exact final revision-fix UNKNOWN; RH-A-002 original QA-run/Transfer ownership/registration unresolved (QA/coordinator). ARC-C8.1A-QA-001 PARTIAL; BACKUP-001 planned. RES-009 correction complete: Endurance 20261204-180723-772, 463772 B, SHA-256 `46cc1628cb7b3549a6fe8c86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7`, prior CRC62/61 sums PASS; do not repeat. Exact IDs/URLs in RESOURCE_INDEX.

C.1 NO ARCHIVE ARTIFACTS proposed — only committed Markdown; no new unique external artifacts. Coordinator confirms as applicable.

## 12. Источники и историческая навигация

Pinned current sources at pre-write HEAD: PROJECT_ENTRYPOINT 2.6, PROJECT_RULES 2.0, ROLES 2.0, CONTINUITY_PROTOCOL 1.7, CT 1.6, archive protocol 1.4, Developer template, TASKS 3.21, RESOURCE_INDEX 3.4, DEV_LOG 1.27 (index L1–44); [coordination tree](https://github.com/Vskurilov/goblin-survivors/tree/4127084307107888d1801937238e7281883a8407/coordination). Next BOOTSTRAP fetch fresh HEAD and required sources. RES-001 local historical archive SHA-256 `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e`; project_instructions.md, godot_mentor_instruction.md v15 and plans/stage3_c5_native_plan.md checked for relevant engineering guidance; current decisions prevail. No new code audit.
- QA sources [RH-A-003](https://github.com/Vskurilov/goblin-survivors/blob/4127084307107888d1801937238e7281883a8407/qa/reports/C8.1/QA-C8.1b-RH-A-003.md), [C8.1 report directory](https://github.com/Vskurilov/goblin-survivors/tree/4127084307107888d1801937238e7281883a8407/qa/reports/C8.1): RH-A-002/001, RUNNER-AUDIT-001, EVIDENCE-002. Prior findings remain scoped.
- [Previous exact STATE](https://github.com/Vskurilov/goblin-survivors/blob/112db9cf6e2d8112bd9c220c9d735e29a4ab7c15/plans/DEVELOPER_STATE.md#L1-L238), all removed hashes and full detail preserved: §3 L32–45 S09.6, §5 L74–104 identity/02.4h, §6 L105–139 results, §11 L186–202 archive/Library, §12 L203–238 full permanent map. Old statuses historical only.
- [Original immutable STATE](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md), blob `194c4c9b85791fa57b01e5cead9fbf8bad326913`, 318599 chars / 1942 lines; historical blob/readback verified. Exact section map preserved in previous §12; critical ranges:
| Sections | Pinned ranges |
|---|---|
| §17 / §21 CT-09 | [481–580](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L481-L580) / [745–802](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L745-L802) |
| §§30–32 Endurance/handoff | [1428–1518](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1428-L1518) |
| §33 R/S plan | [1519–1630](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1519-L1630) |
| §50 frame accounting | [1793–1802](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1793-L1802) |
| §§51–53 S08/measurement | [1803–1830](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1803-L1830) |
| §§61–64 offline/S09.6/TI1 | [1903–1942](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1903-L1942) |

Dependent old-section links must point to historical pinned ranges, not renumbered live headings; coordinator/other owners fix own files if needed. No history rewrite/new history file. Publication SHA/blob/diff/readback reported externally after actual write. CT NOT RUN; ADM-017 not closed.
