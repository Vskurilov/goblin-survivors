# QA_STATE — рабочее состояние QA

**Дата checkpoint:** 2026-12-08T21:22+03:00 (доступное время начала сессии).
**Роль / владелец:** независимый QA-инженер; собственный STATE — qa/QA_STATE.md.
**Основание:** QA-STATE-REFACTOR-001 / ADM-016, утверждённые QS-01—QS-12.
**Последний проверенный administrative main HEAD до STATE-коммита:** `f1777032e1056c8c691e7f3f52b40d1a9b46105c`.
**Published game/base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`.
**Предыдущая контрольная точка:** [QA_STATE до refactor](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md), blob `67bd4b7cf0ee0821e8f563b56358bf47c9936747`, 78 717 символов / 574 строки. Прочитан по commit и по blob, содержание совпадает.
**Статус:** RH-A BLOCKED / OPEN; independent follow-up S09.6/TI1 NOT RUN; полный QA-C8.1b-FINAL PARTIAL / PENDING / BLOCKED; DEV-C8.1b OPEN / NOT ACCEPTED.

Это актуальный навигационный снимок, не новый технический QA-отчёт. Обновлять существующие десять разделов, а не добавлять накопительные checkpoints. Исторические результаты относятся только к своим версиям и проверкам.

## 1. Текущая позиция

- **Активный gate:** независимый follow-up RH-A по RES-019—021, предлагаемый ID QA-C8.1b-RH-A-003 (зарегистрирован как proposed/PENDING в TASKS v3.13; подтвердить уникальность перед отчётом). В этом документационном задании follow-up не выполняется.
- **Последний независимый технический отчёт:** [QA-C8.1b-RH-A-002](reports/C8.1/QA-C8.1b-RH-A-002.md), 07.12.2026, BLOCKED для exact Runner 02.4x. RH-A остаётся OPEN. S09.6 тогда NOT RUN; последующие результаты Developer не изменяют независимый verdict.
- **Последующие события:** Developer завершил S09.6 positive/controlled negative/restored с disposition PASS_WITH_ENVIRONMENT_VARIANCE и TI1 targeted diagnostic. Raw S09.6 wrapper BLOCKED_OR_FAILED сохранён. Координатор зарегистрировал RES-019—021 и их целостность; независимая техническая оценка QA ещё не выполнена.
- **Принятые срезы:** C8.1a (02.12, DEC-010) и QA-RELEASE-001 (03.12) — PASS WITH RISKS, приняты руководителем только на опубликованном game SHA. Release archive ARCHIVE PASS отдельно. C8.1b не интегрирован и не принят.
- **Git:** compare game/base → pre-write HEAD: 280 ahead / 0 behind, 32 пути только coordination/, plans/DEVELOPER_STATE.md, qa/, design/; игровых файлов нет. Текущий локальный checkout руководителя, DLL bytes, dirty tree, сцены и сборка UNKNOWN; в этом checkpoint не проверены.
- **Административная задача:** ADM-016 IN PROGRESS, QA-STATE-REFACTOR-001 — отдельная owner-редакция STATE, не закрытие ADM-016. Исторические ADM-010 и ADM-013 закрыты; CT-09 QA-role PASS WITH RISKS, clean-chat round-trip PASS, CHECKPOINT NOW PASS, EMERGENCY HANDOFF PASS (procedural), только для редакции 04.12.2026. Эксплуатационный round-trip новой редакции NOT RUN (ADM-017).

## 2. Область последней проверки

### Точные идентификаторы

| Объект | Identity / SHA-256 (если не указан Git SHA) |
|---|---|
| Administrative main, Git SHA | `f1777032e1056c8c691e7f3f52b40d1a9b46105c` (pre-write, не игровой SHA) |
| Published game/base, Git SHA | `bbe494e7ba127b560aba87d233551e53f1ab78de` |
| Exact frozen external Runner | DRAFT-02.4x-RH-A-S09-RESTORE-E2E; 5 311 468 B; `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf` |
| Candidate source | `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403` |
| Full game patch (56 140 B) | `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90` |
| Base / candidate stress Git blobs | `bb498b066460372f720a61d1509d71d62459d6b9` / `47c138421395afbf80e6a900e076110a40e2bf89` |
| S07 external verifier | `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b` |
| S09.5 external Runner incremental patch | `cba2fba14d948f088d619c27278bb0b7f7ce5d3376464033828b87c4abe390ce` |
| Debug DLL | `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e` |
| Release DLL | `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2` |
| Godot editor EXE (recorded) | `9e6d7adfc840d96a0f5e009066c6515fe3456bf07be85c634ee8df06e396c9aa` |
| TI1 overlay | `0b36cec7d94916237f08b72f5f630a90c09f75acf9bc8ccfef7ff66a8d01e0e2` |
| TI1 debug producer | `2ff08104f8f4f4c5e44169a3b3c7232a9201d406c86c2a42539525081da5d181` |
| RES-019 S09.6 handoff | 6 630 579 B; `9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8`; [Drive](https://drive.google.com/file/d/1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q/view) |
| RES-020 TI1 kit | 5 211 789 B; `d73a11dc6511da0019df9039e8ab6c7407145836fa0a7422921162bcccc00282`; [Drive](https://drive.google.com/file/d/1rBTVfiY8zA04mzspHfCYcEVlGcGX88Lp/view) |
| RES-021 TI1 runtime evidence | 1 188 514 B; `765acdd68eff17769d7bb2bfa6447b0c86e168274bbdfc9de263f5061cd1612b`; [Drive](https://drive.google.com/file/d/1SHvkGHiVgrE9ZvixU3jVP3Zd84VgS4py/view) |

Идентификаторы сверены по RH-A-002, QA-C8.1a-FINAL, QA-RELEASE-001-002, компактному [Developer STATE](../plans/DEVELOPER_STATE.md) §§3,5,6 и [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md) v3.0; это сверка документов, не новое хеширование бинарников. Единственный game patch target — scripts/debug/stress_test.gd; source inventory 255/255 по предшествующим доказательствам. Внешний кандидат NOT INTEGRATED. TI1 — отдельный диагностический overlay, не замена frozen Runner; production, DLL, gameplay не менялись в рамках refactor. Не переносить исторический Release verdict на новый кандидат.

### Scope последнего независимого аудита (07.12)

RH-A-002, report commit `e3118975c9c3aa124b4c12bd11d0cadc16c2724c`, blob `eafe045a1aca49ad1b26db9d516695a315266131`; audit-start HEAD `ca3bbbe265da5aab67aad1ef0ebc2d4888dc459c`. QA проверяла exact transfer, ZIP/CRC/hash inventory, S07 verifier, offline modules, S09 synthetic E2E и архивный replay. Не запускала свежий Windows/Godot runtime. Точный predecessor 02.4w не вложен: QA проверила текущий 02.4x, S09.5 patch, git apply --stat; apply/check/reverse и pre-inventory equality против 02.4w — Developer-reported, не независимый повтор точных predecessor bytes. См. [RH-A-002 §§2–4](reports/C8.1/QA-C8.1b-RH-A-002.md).

## 3. Последний QA-результат

| Проверка / канонический отчёт | Независимый результат | Граница |
|---|---|---|
| [QA-C8.1a-FINAL](reports/C8.1/QA-C8.1a-FINAL.md) | PASS WITH RISKS; принято 02.12 | Функциональный C8.1a на bbe494e; QA-001/002 исправлены; прежние local candidate evidence, не свежий runtime main |
| [QA-RELEASE-001-002](reports/RELEASE/QA-RELEASE-001-002.md) | PASS WITH RISKS; принято 03.12 | Release DLL/load, traces, lifecycle на bbe494e; strict Native/GDScript FAIL остаётся |
| [QA-RELEASE-001-003](reports/RELEASE/QA-RELEASE-001-003.md) | PASS archive integrity only | ARCHIVE-FIX-01, не новый runtime verdict |
| [QA-C8.1b-EVIDENCE-001](reports/C8.1/QA-C8.1b-EVIDENCE-001.md) / [002](reports/C8.1/QA-C8.1b-EVIDENCE-002.md) | PASS WITH RISKS; CLOSED только RES-014 | Five-minute DEBUG High-Density Endurance 02.4h; 002 уточняет Windows 11 build 22631 |
| [QA-C8.1b-RUNNER-AUDIT-001](reports/C8.1/QA-C8.1b-RUNNER-AUDIT-001.md) | FAIL | 02.4h как sole automated gate; не отменяет scoped RES-014 |
| [QA-C8.1b-RH-A-001](reports/C8.1/QA-C8.1b-RH-A-001.md) | FAIL | Проверенные ревизии 02.4i; mandatory Runner hardening не выполнен, не новый gameplay parity FAIL |
| [QA-C8.1b-RH-A-002](reports/C8.1/QA-C8.1b-RH-A-002.md) | BLOCKED | 02.4x; S09.6 тогда NOT RUN, R14/R15 PARTIAL; RH-A OPEN |
| RH-A follow-up (предложен QA-C8.1b-RH-A-003) | NOT RUN | RES-019—021; нового QA-отчёта нет |
| QA-C8.1b-FINAL | PARTIAL / PENDING / BLOCKED | [TASKS](../coordination/TASKS.md) v3.13, обязательные gates не закрыты; финального отчёта нет |
| Интеграция C8.1b | NOT DONE | Только руководитель; patch внешний |
| Приёмка C8.1b | NOT ACCEPTED | Только руководитель после согласованных gates, интеграции и проверок |

**Последний независимый результат RH-A-002.** 21/21 modules, 185/185 offline tests, zero failed/skipped; собственный aggregate-prefix invocation прерван внешним лимитом, оставшиеся модули выполнены отдельными вызовами — прерванный aggregate не PASS. Отдельно проверены Developer Linux final launcher smoke и owner Windows offline diagnostic (Windows 11 build 22631, CPython 3.13.1 AMD64), каждый 21/21 и 185/185, Godot NOT RUN. S07 PASS_ARCHIVE_TRUST 548 hashes, не подпись происхождения или runtime identity. S09.1–S09.5 synthetic executable E2E PASS: 17/17 restore sequences, 51 child process launches (не утверждение об уникальных PID), 654 inventory hash records; 59 published synthetic ZIPs, 615 inner SHA records, 10 intentional nonarchive collision targets. SYNTHETIC_NOT_RUNTIME. Legacy replay: Extended 160823 74 benchmark + 20 interactive windows PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY; Performance failure 162016 BLOCKED_ENVIRONMENT_IDENTITY; 163621 12 windows MEASURED_NOT_A_PERFORMANCE_VERDICT. Full не переигрывался этим компактным replay; исторический FAIL_STRICT неизменен.

**Последующий Developer disposition — S09.6, НЕ независимый verdict:** [Developer STATE](../plans/DEVELOPER_STATE.md) §§3,5,6 и [исторический §63](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1922-L1934), RES-019.

| Фаза | Developer-reported результат / ожидаемая область независимой оценки |
|---|---|
| Positive Native + GDScript | Developer PASS; 24 enemies, по 1 complete RAMP row, 300 ticks и raw tick-frame samples, 0 draw gaps, exit0 |
| Controlled Negative | Developer PASS ожидаемого fail-closed; S096C-RENDER-LOOP-OFF-250MS-V1, изолированный stress_test.gd, logical/physics ticks 300, tick_frames 287, 3 draw gaps, window_complete=0, header-only sidecars, INVALID rows=0, DRAW_COVERAGE_INCOMPLETE, exit2 |
| Restored Native + GDScript | Функциональные результаты восстановлены: 300/300, 0 gaps, complete1, exit0; reference byte-exact, candidate inventory 255, before/after equal; свежие nonce и isolated paths заявлены |
| Raw wrapper | BLOCKED_OR_FAILED, ValueError: runtime environment differs; сравнение остановилось на driver_info, backends summary empty |
| Developer disposition | PASS_WITH_ENVIRONMENT_VARIANCE; driver_info NVIDIA 32.0.16.1088 → 32.0.16.2147 (обновление драйвера); Developer сообщает совпадение остальных stable fields. Не same-driver Performance comparison |

Developer сообщает 42 process records, без timeout, positive/negative originals сохранены, мутация удалена. Mutated source SHA-256 `e2c4f27a1ce0ad166deb72725e4ba316e892213c2910fa50e4a9652ab1a1305a`; mutation diff `24ff12d800bbdc3332649657b8565df1bfbf733b68b7e78960ec1241255818d8`. Точные вложенные SHA и фазы — в Developer STATE §3 и RES-019; raw wrapper не переписывать. all_frame_budget_status=UNVERIFIED_NO_ALL_FRAME_SIDECAR; identity_status=DIAGNOSTIC_ONLY_NO_TRUSTED_IDENTITY, trusted_identity=null. S09.6 независимый follow-up NOT RUN, RH-A verdict BLOCKED. Не скрывать raw отказ.

**TI1 — заявленные Developer результаты, НЕ QA certification:** [исторический §64](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1935-L1942) / Developer STATE §6, RES-020/021. Owner run TI1-20261207-204409-86519fa5, 8 single-window RAMP (1000 enemies, seed7, Historical pool, warm1/measure5 seconds, cap1), 300 ticks/window, 2400 tick-frame values, 14 663 all-frame values, 26 988 profiling readings; 23/23 targeted offline tests. 56/56 process records exit0; 8 measured PIDs/nonces, capture ON/OFF по 4; Windows 11 build 22631, Godot 4.6.3 Steam DEBUG, i5-9400F / RTX4060, Mobile D3D12, driver 32.0.16.2147. Developer disposition PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY. Producer-backed counts/raw reconciliation заявлены для overlay и single-window RAMP; R14 формально не закрыт, R15 не изменён. Нет независимого live runtime identity, trusted_identity=null, broad Performance PASS, Release, multi-window/other scenario certification, external display-present timing, independent timer calibration или стабильных 60 FPS. Сэмплы — accumulators, не call counts; один повтор, не устойчивая оценка overhead.

### Исторические факты, сохраняющие силу в своей области

- **RES-014 / 02.4h:** evidence SHA-256 `941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20`, 403 926 B, [Drive](https://drive.google.com/file/d/1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f/view). Run 20261205-111338-747; CRC PASS, 64 entries, 63/63 inner hashes; 255/255 source paths, one stress_test.gd target, reference byte-exact. Four profiles × 30 complete 10-s windows, 600–601 ticks/window, sample totals 18 000/18 000/18 000/18 007, exactly 1000 alive on every captured tick, zero violations, 100% measured hold, 60 TPS. 4 import/parse and 4 runtime process records exit0, no timeouts, four PASS markers; QA independently reran 70/70 offline tests, not Godot or PowerShell. DEBUG editor Windows 11 build 22631, Godot 4.6.3.stable.steam.7d41c59c4, i5-9400F / RTX4060. Historical one-minute revision label retained despite five-minute suite. same_backend, strict_cross_backend, known_baseline_exact NOT_RUN; no continuous hold outside captured windows, natural-spawner, Release or Performance certification. [Old §§17–18](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L458-L516).
- **02.4h Runner audit:** exact RES-013 kit SHA-256 `8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0`; source `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`, patch `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`. Stock 70/70, 18/18 independent counterexamples (P1=9/P2=8/P3=1), nine static observations. R05 producer arithmetic mismatch and real Python validator rejection, not executed Godot failure. RES-023 exact Extended 20261205-163827-409 and Full 20261205-164414-288 independently inspected: 46 positive CSV runs, 8 expected setup failures, 6 lifecycle cases, 12 Full traces; AB/DC byte-identical, AD/BC FAIL historical debt. Extended PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY; Full FAIL_STRICT. FINAL summary not separately downloaded by this audit. No fresh Godot/PowerShell execution. [RUNNER-AUDIT-001](reports/C8.1/QA-C8.1b-RUNNER-AUDIT-001.md); [historical §32](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1467-L1518).
- **02.4i RH-A-001:** original RES-024 Runner SHA-256 `79a3bfa544855aaccbe6d4c0e593b03668164ce49e609d61fa252df8a6bdc119` (4 836 933 B, [Drive](https://drive.google.com/file/d/1qEoF7Slh0Spw6yAYd6C5mKZ6xTE69u5B/view)) is not final DRAFT-02.4i-RUNNER-HARDENING-ROUNDING-FIX-REVISION-FIX SHA-256 `e6bdd51bb6ef849c3f41620404c397c6aa733eb41c555a38c588f358798ce3f9`. Four kit revisions / eight child ZIPs; outer handoff `efd114d72bbc7e16912d26e3ee8653ae547900817992a801472bee8f2e754a2a`. Four kits 65/65 sums, latest manifest 64/64. 75/75 independent offline; original counterexamples 18/18 stock, 2/18 latest (R05 deferred, R10 remains); residual R/S findings and missing S09 full E2E preserved in report. 02.4h source/patch unchanged across these kits; reverse/apply exact, six frozen traces exact. Historical RES-014 and 02.4h Extended/Full raw bytes replayed, no 02.4e replay or fresh Godot. Report [RH-A-001 §§Integrity, Runtime](reports/C8.1/QA-C8.1b-RH-A-001.md) is authoritative provenance:

| RH-A-001 evidence run | Actual revision / result | Evidence SHA-256 |
|---|---|---|
| 061329 | 02.4i; BLOCKED_OR_FAILED selftest count; 4/4 sums | `96050b83a26e6c0c7bc43ecad539eaae7203a35f2449906afc4bc30ba2a1129a` |
| 063151 | stdout-fix; BLOCKED_OR_FAILED rounding; 38/38 | `69dbeeed295d19a4892d7208457ac262d155b1789b8e988bddfba2c9bc86c83a` |
| 064454 | rounding-fix despite stale label; PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY; 170/170 | `79f5db1a258d9d89f307991552601f787c52de874e29a8053ae71b703a9dfc9a` |
| 065916 | revision-fix; FAIL_STRICT; 254/254 | `27ddc6dd4d65bc17350ec8319cfd10fd6bcc590a14920cb7b1185021c94a5a95` |

Extended and Full: 23 positive CSV runs/94 rows each, 4 expected negative setup exits each; Full lifecycle 6 cases; AB/DC PASS, AD/BC FAIL; mismatch historical DEBT-QA-003. Coordinator must distinguish RES-024 original vs final revision-fix and establish final exact ZIP availability for reproducibility; no RESOURCE_INDEX edit by QA.

- **C8.1a/Release:** functional prior base e832a45983b37111b5a9b1c45a5c92f6fbca97cd plus patch SHA-256 `5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e`; published bbe494e parent 5fbc6f1d800a3d097665b421dc4107f904838bcd, ten files. Prior QA-001/002 tests and four GDScript/bridge negative mutations; C++ mutation/rebuild NOT RUN. [FINAL](reports/C8.1/QA-C8.1a-FINAL.md) / [C8.1AB-002](reports/C8.1/QA-C8.1AB-002.md) preserve CSV, conditions and limits. No fresh clean main import/smoke in FINAL. Prior RAMP 3000 mean 14.983 ms/P99 32.703/max 39.180, separation +16.9% (+0.255 ms); baseline raw CSV unavailable; historical only. Projectiles synthetic 13 000 fired, zero corpse_hits/dead_shots/orphans; normal arrows=0 not bug. Release six sequential traces, same-backend Debug/Release 6/6 byte-identical (Mixed Native1 recovered v3, other five generated v4); six trace and two lifecycle processes confirm expected Release module; positive and negative sensitivity PASS, no C++ mutation. Strict cross-backend FAIL across three scenarios, DEBT-QA-003 OPEN. Runner v4 R-01 CRLF count, R-02 first-difference classifier, R-03 runtime-status documentation remain; ARCHIVE-FIX-01 archive-only. No current-candidate Release verdict.

## 4. Дефекты и риски

| ID | Состояние / действие |
|---|---|
| DEV-C8.1b | OPEN / NOT ACCEPTED; full QA → owner integration decision → integration → diff/necessary regressions → separate acceptance |
| DEV-C8.1b-RH-A | Developer closeout, QA pending; RH-A OPEN |
| QA-C8.1b-RH-A-002 | BLOCKED; S09.6 at audit NOT RUN, R14/R15 PARTIAL |
| DEV-C8.1b-RH-B / R05 | Deferred, not fixed; separate producer contract integer tick plan or reject unsupported fractional durations before launch, owner-approved scope |
| DEBT-RUNNER-R14 | PARTIAL; sample counts/denominators; TI1 targeted only |
| DEBT-RUNNER-R15 | PARTIAL; lossy trace cannot reconstruct binary shot-state digest |
| S03 | PARTIAL — live-edit negative/restored runtime not demonstrated |
| S04 | PARTIAL — Inspector, live user:// aliases/junctions, full producer scope unconfirmed |
| S05 | PARTIAL — real disk-full/mid-write not executed |
| S08 | PARTIAL / Performance BLOCKED — fresh trusted runtime identity not independently established |
| DEBT-QA-003 | OPEN / FAIL_STRICT; accepted historical debt retire/hit and row IDs; never weaken assertions |
| QA-C8.1b-PERF | BLOCKED — current identity/coverage, R14 and comparable methodology; no owner transfer decision |
| QA-C8.1b-RELEASE | NOT RUN; scope owner decision |
| QA-NATIVE-001 | OPEN — isolated C++ mutation/rebuild with expected FAIL and restored PASS |
| QA-LIFECYCLE-001 | OPEN — per-target gem/drop (one on actual death with resource, zero on despawn), callbacks/reentrancy |
| PERF-C8.1a | OPEN — baseline raw and scene hashes/diffs; comparable RAMP 2000/3000 with mean/P99/max/separation on owner PC |
| QA-001 / QA-002 | CLOSED; reopen on new reproduction only |

R01–R04, R06–R13, R16–R18 PASS only in confirmed targeted/source checks (R05 expressly excluded). S01/S02 PASS documented boundaries (hold within captured windows; natural vs density warmup); S06/S07 offline PASS; S09 PARTIAL pending independent S09.6 disposition. See [RH-A-002 §§5–6,9](reports/C8.1/QA-C8.1b-RH-A-002.md). No blanket runtime PASS. Historical findings remain tied to their specific Runner versions.

## 5. Открытые проверки

**RH-A mandatory closeout** — [RH-A-002 §9](reports/C8.1/QA-C8.1b-RH-A-002.md#9-уточнение-критериев-закрытия-rh-a-07122026), approved historical [Developer plan §33](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1519-L1630):

1. S09.6 real Godot positive → controlled negative → restored on exact game/base + 02.4x; independent review actual evidence and determine whether restored driver variance satisfies mandatory contract. Raw wrapper failure remains; do not silently waive comparison.
2. R14: producer-backed per-metric sample counts/denominators plus positive/negative regression (restored where applicable), or explicit owner-approved defer with corresponding Performance gate disabled/BLOCKED. TI1 overlay evidence must be assessed, not presumed equivalent to original Runner.
3. R15: demonstrable trace-contract boundary without reconstructing binary digest from lossy text or weakening byte-exact strict comparisons; or explicit owner-approved defer with corresponding gate disabled/BLOCKED. Full FAIL_STRICT / DEBT-QA-003 remains.
4. S03/S04/S05/S08 remain PARTIAL; extend only if corresponding live/Performance gate included in approved scope. R05 separate RH-B. Do not automatically repeat 185/185, RES-014 five-minute Endurance or Full replay without affected contract change or insufficient evidence.

**Full C8.1b criteria unchanged** ([TASKS v3.13 DEC-013](../coordination/TASKS.md#dec-013--действующий-scope-и-критерии)): isolated debug stress and external A/B harness, fail-closed runner/comparator; Historical fixed pool, Current actual Spawner.enemy_pool, Custom arbitrary pool without six-type cap, Inspector/CLI configuration and actual pool participation; safe interactive changes (backend/seed restart-only without safe reinit); benchmark immutable snapshot, invalid if changed. Full applicable A/B, strict comparisons, CSV/traces, backend identity, positive/negative/restored sensitivity, preserved assertions and production contracts. Fixed-FPS/headless functional comparison is not GUI Performance. Handoff exact candidate/base/patch/diff, apply/revert instructions, actual evidence and DLL/production invariance. Production Main.tscn, gameplay, C++, DLLs, resources outside scope; preserve fallback, RNG, formulas, events, signals, Inspector/resources.

- Exact 02.4e Extended 20261204-211448-237 / Full 20261204-212142-064 raw archives not found in canonical Drive; RES-023 02.4h is distinct, not automatic substitute. Owner must explicitly approve replacement after QA. Embedded 02.4h kit handoff/manifest historically says runtime NOT RUN; supplemental [historical §32](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1467-L1518) and RES-023 record actual runs. Preserve originals, Developer reconciles current handoff and manifest. Full remains FAIL_STRICT, not relabeled.
- Performance current candidate BLOCKED (R14/S08, scope/identity/coverage/method); RES-009 02.4c source `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048` historical MEASURED_NOT_A_PERFORMANCE_VERDICT; 02.4r3 historical 12-window diagnostic also not current certificate. Owner separately decides Performance as current criterion or post-QA gate. Release/natural-spawner scope separate owner decision; RES-014 doesn't cover them.
- Full QA-C8.1b-FINAL pending exact handoff/candidate/manifest, above gates, owner decisions and independent report. Integration and acceptance NOT DONE/NOT ACCEPTED.
- DEC-013: after C8.1b + agreed bug fixes, mandatory PERF-PRE-GAMEPLAY-001 before gameplay; comparable RAMP 1000/2000/3000, mixed, synthetic projectile stress, mass death, owner PC, scene hashes, seed, modes, profiling on/off, raw CSV, mean/P99/max, >16.67 ms proportion, simulation rate, _act/core/separation/Shots/render and death spikes. Owner decides reserve/necessary optimization; C8.2 remains deferred, PERF-001 after new mechanics separate. Do not infer stable 60 FPS from tick-frame mean or TI1. BACKUP-001 and DESIGN-002 dependencies remain per TASKS.
- Current session: no Godot, PowerShell, builds, mutation/rebuild, new raw measurements, DLL rehash, Drive byte readback or technical follow-up performed. New QA verdict NOT RUN. New operational clean-chat round-trip NOT RUN.

## 6. Зависимости

| Владелец | Необходимое действие / зависимый gate |
|---|---|
| QA | Independent RES-019—021 follow-up and report; archive exact unique QA-run artifacts separately; evidence sufficiency before recommendation |
| Developer | Exact S09.6 command/handoff (use current artifact, not invented CLI), revised S09.6 and TI1 manifest with IDs; technical R14/R15 resolution where required, preserve originals; provide exact missing 02.4e evidence if available |
| Руководитель | Explicit decision on defer R14/R15 (affected gate BLOCKED), Performance, Release/natural-spawner, RH-B, historical 02.4e replacement; integration/acceptance only separately |
| Координатор | Independent STATE commit/blob/diff/readback review; register archival/residual actions and fix dependent historical links within coordination/; ADM-016 remains IN PROGRESS |
| QA / координатор / владельцы документов | ADM-017 — synchronize QA_RULES v1.0, QA_STATE_TEMPLATE, related templates/procedures and applicable CT of new revision; no changes in this task |

RESOURCE_INDEX v3.0 identifies canonical RES-019—021 available (coordinator verified bytes), not newly downloaded by this refactor. Developer manifests pending, not repeat upload; see §9. Current owner checkout unknown, do not reset/overwrite. Historical Entrypoint §13 and README descriptions retain older snapshot references; TASKS v3.13 and exact newer reports govern current task, no autonomous edits outside STATE.

## 7. Точный следующий шаг QA

После публикации этого owner STATE — передать commit/blob/diff/readback и карту §10 координатору для независимой проверки. Следующий технический workstream: новый QA-сеанс, BOOTSTRAP из canonical main, независимый follow-up S09.6/TI1 (proposed QA-C8.1b-RH-A-003; verify unique ID in qa/reports, README, TASKS before publication). Предусловие — exact RES-019—021 available, no scope expansion. План, не результат:

1. Скачать точные RES-019—021 по IDs §2; SHA-256, CRC, inner sums и inventory; проверить provenance каждого nested archive.
2. Сверить Runner/source/patch/overlay/producer identities, applicable Debug/Release DLL, executable/runtime identity records; distinguish archive identity vs observed runtime identity.
3. Positive S09.6 — independently review both Native/GDScript, contract, counts, logs, process exit, sidecars.
4. Controlled negative — проверить изолированную mutation, реальное нарушение draw coverage, ожидаемое fail-closed DRAW_COVERAGE_INCOMPLETE, отсутствие ложного PASS.
5. Restored — проверить восстановленный exact source, устранение mutation, оба backend, results, nonce/identity, inventories and runtime evidence.
6. Оценить driver_info variance и raw wrapper refusal; определить достаточность обязательного restored evidence, нужен ли точечный повтор с неизменной средой. Не заменять raw status Developer disposition.
7. Независимо пересчитать TI1 raw samples, denominators, counts, per-metric mean/P99 и frame statistics/budget shares, ON/OFF controls, applicable/N/A/empty fields; проверить 8 windows, 2400 tick-frame, 14 663 all-frame, 26 988 profiling readings, 23/23 targeted claimed scope.
8. Оценить R14/R15 coverage и остаточные ограничения, не закрывать на основании overlay вне его контракта; owner defer отдельно. Не выполнять broad rerun без причины.
9. Опубликовать новый независимый QA-отчёт с точной областью verdict, limitations, links, run/identity и evidence. Если недостаточно — BLOCKED, если доказанное нарушение — FAIL; PASS WITH RISKS только при выполненных обязательных критериях и явных остаточных некритических рисках. Обновить собственный STATE/README в рамках будущей задачи; передать координатору и руководителю.

В QA-STATE-REFACTOR-001 ни один шаг технического аудита не считается исполненным.

## 8. Границы полномочий

Действуют PROJECT_RULES v1.9 (правила 16,27–29), ROLES v1.8, CONTINUITY_PROTOCOL v1.5, CONTINUITY_ACCEPTANCE_TEST v1.4, MILESTONE_ARCHIVE_PROTOCOL v1.3. QA формирует независимый verdict, ведёт qa/; в текущей задаче единственный разрешённый path — qa/QA_STATE.md. Developer исправляет технику; координатор регистрирует задачи, дефекты, зависимости и archive status; руководитель утверждает scope/criteria, integration и final acceptance. Не менять game code, DLL, scenes/resources, coordination/, plans/, design/, QA_RULES, README, TEST_PLAN, REGRESSION, опубликованные отчёты, Drive или историю Git. Не закрывать RH-A, QA-C8.1b-FINAL, DEV-C8.1b или ADM-016. Не менять критерии без owner decision.

BOOTSTRAP: актуальный Entrypoint, main HEAD, правила/роли/реестры/протоколы, собственный STATE, task/primary sources, отдельные game/base/candidate IDs, scope и evidence; повторная проверка HEAD, diff при изменении. Перед сложной операцией preflight, после логических блоков checkpoint; сохранять собственные уникальные материалы сразу, не полагаться на историю чата. При прерывании/таймауте проверить фактический commit/ref/blob/readback и уникальные артефакты до повтора; не повторять write вслепую. Если конфликт — остановить запись, сверить и передать владельцу. Не force push. Для большого нового workstream новый чат; CHECKPOINT ADVISED при видимом риске, EMERGENCY HANDOFF при непосредственном риске, blocked chat — branch/new chat и BOOTSTRAP; чистый round-trip требует реально отдельного чата, не симуляцию. Точный context remaining неизвестен.

PASS WITH RISKS — только все обязательные критерии выполнены; FAIL — доказанное нарушение; BLOCKED — недостаточность evidence/среды; NOT RUN не равно FAIL/PASS, PARTIAL не равно PASS. Не выдавать чужой runtime, static/source, offline/synthetic, replay или archive verification за новый независимый Godot run. Не переписывать старые verdict; новый аудит — отдельный ID и отчёт.

## 9. Milestone archive checkpoint

| Пакет / ресурс | Актуальное состояние по RESOURCE_INDEX v3.0 |
|---|---|
| ARC-C8.1A-QA-001 | PARTIAL; 11 зарегистрированных файлов (manifest + 6 CSV + 4 ZIP); baseline raw CSV и reproducibility kit/scripts недоступны; точные оригиналы либо явно принятая руководителем граница |
| ARC-QA-RELEASE-001-QA-001 | ARCHIVE PASS, QA READY, coordinator validation PASS; не расширяет технический verdict |
| RES-025 | Два независимых QA reproduction packages зарегистрированы, metadata readback |
| RES-019 | Developer-owned S09.6 handoff доступен, coordinator byte integrity PASS (10/10 outer, 1147/1147 nested checksum records); technical QA pending |
| RES-020 | Developer-owned TI1 kit доступен, 8/8 outer, 548/548 nested Runner hashes PASS по coordinator readback |
| RES-021 | Developer-owned TI1 evidence доступно, 13/13 outer, 352/352 nested hashes PASS по coordinator readback |
| ARC-C8.1b-DEV-001 | PARTIAL, RES-019/026; owner manifest revision pending, then coordinator validation; TI1 owner manifest pending, no invented ARC ID |
| RH-A-002 QA evidence | Незавершённое архивирование; предыдущая byte verification подтверждена отчётом, canonical Drive registration/readback NOT DONE |

**Release archive correction:** original Kit v4 path-qualified 17/17 SHA (не прежнее ошибочное 18/18), root 16/16, baseline 6/6, 18 entries; оба manifest.json имеют различные корректные full paths/hash. ARCHIVE-FIX-01: 20 entries, CRC PASS, 19/19 sums, root 18/18, baseline 6/6, source/config 5/5 byte identical. 4 622 844 B, SHA-256 `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f`; developer-owned Handoffs, не копия QA. Evidence ZIP, original kit, manifest rev01/rev02 — в 02_QA, rev02 исторически PENDING на момент создания, позже coordinator ARCHIVE PASS. Точные IDs, hashes и parent в RESOURCE_INDEX и [исторических §§10–13](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L149-L222). C8.1a archive содержит evidence прежнего локального кандидата, не повторные тесты на main.

**RES-025 QA-owned:** [RUNNER-AUDIT-001 repro](https://drive.google.com/file/d/1q1i_Z6Vb-_PkWwzUxCLaNzNlTwwYRB-U/view), 38 067 B, `cb77fe33927ab6c75f87aee3c71c8038f0ecef5964d37a1ba0b645f5c2d9d4fb`, CRC/10 payload sums PASS; [RH-A-001 repro](https://drive.google.com/file/d/10qyqwr2yRmv4zrwiHj2dnCqhpCsCX_JB/view), 16 854 B, `3e6fbdcec5558cf010f00f0558b71b6d28d87a39ef66ed56abe01a8ba8d59560`, CRC/15 payload sums PASS; parent 02_QA/Reports/C8.1b `1zPmJN5fIhotya3ALGVcF9QSi8nmH2vBj`. No new byte verification in refactor.

**RH-A-002 exact previous handoff objects — report §3, prior CRC PASS all:**

| Объект | Bytes / SHA-256 | Previously verified |
|---|---|---|
| QA-run archive | 1 436 904 / `801023ef48149d09bd2eb058c664c1e5a3d7024efa246ef32ce32b1399e501ae` | 1140/1140 inner sums; QA-owned unique evidence |
| QA transfer ZIP | 8 890 594 / `ba4786f3d153c3d6b4f08b8a18e13ab41a7684b59868663c5f568ef6f35dc7c2` | 24/24 manifest; transfer received in QA handoff, creator/owner and canonical original availability UNKNOWN, establish before archive |
| Developer final evidence | 8 433 793 / `67c90f036f755aed153b0fe7b91824cef9f6b20cffa7ae84a6359cae1c5fbb45` | 1405/1405; Developer-owned |
| Owner Windows diagnostic | 1 193 104 / `ce46c0187e70c38f505ff4b03e69fad2fc5691307537c00f3608f828dff58c97` | 962/962 |
| Linux final launcher diagnostic | 1 178 245 / `e0329e20c93b12ab5deaa0344b966abcd69cfe54aa4c6b563a10c281ba141951` | 962/962; Developer diagnostic |
| Exact 02.4x | 5 311 468 / `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf` | 548/548; Developer-owned |

Отсутствие SHA в RESOURCE_INDEX — отсутствие подтверждённой регистрации, не доказанное физическое отсутствие объекта в Drive. Отдельное owner archive action: установить доступность exact originals (включая QA-run и transfer), происхождение/владельца transfer ZIP, сохранить уникальные QA artifacts в 02_QA, проверить raw bytes/SHA/CRC, metadata/parent, подготовить manifest и передать координатору для independent readback/registration. Developer/owner сохраняют собственные originals; не дублировать RES-019—021 или вложенные Developer archives в QA, использовать canonical links. Проверить доступность exact final 02.4i revision-fix (не подменять RES-024 original). Manifest revision S09.6/TI1 — Developer, координатор регистрирует. Не менять sharing/ownership/retention. Archive не заменяет QA verdict, принятие или BACKUP.

В QA-STATE-REFACTOR-001: NO NEW QA ARCHIVE ARTIFACTS (только Git Markdown); Drive не изменялся, старые незавершённые archival actions не закрыты.

## 10. Источники и историческая навигация

Текущий BOOTSTRAP всегда начинать с [PROJECT_ENTRYPOINT](../coordination/PROJECT_ENTRYPOINT.md), затем актуальный HEAD и canonical documents. На pre-write HEAD проверены: PROJECT_ENTRYPOINT v2.4; [PROJECT_RULES](../coordination/PROJECT_RULES.md) v1.9; [ROLES](../coordination/ROLES.md) v1.8; [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md) v1.5; [CONTINUITY_ACCEPTANCE_TEST](../coordination/CONTINUITY_ACCEPTANCE_TEST.md) v1.4; [MILESTONE_ARCHIVE_PROTOCOL](../coordination/MILESTONE_ARCHIVE_PROTOCOL.md) v1.3; [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md) v3.0; [TASKS](../coordination/TASKS.md) v3.13; [DEV_LOG](../coordination/DEV_LOG.md) v1.19; [compact Developer STATE](../plans/DEVELOPER_STATE.md) 08.12.2026 (blob c568edadef0ffd3a75f086680eacf67e86d555c8); [QA_RULES](QA_RULES.md) v1.0, [TEST_PLAN](TEST_PLAN.md), [REGRESSION](REGRESSION.md), [QA_STATE_TEMPLATE](../coordination/templates/QA_STATE_TEMPLATE.md), [QA README](README.md) v1.4 and reports in §3. Historical source facts retrieved as documents; raw external bytes not reread in refactor. Project Files entrypoint static mirror v2.0 is not canonical.

**QA_STATE history — map for coordinator:** original [immutable document](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md), Git blob `67bd4b7cf0ee0821e8f563b56358bf47c9936747`. Full previous content preserved in Git; no additional large history file; no rewrite of reports. Old section references must resolve against pinned old text, not same-number current sections.

| Старые разделы | Permanent Git link | Текущая навигация |
|---|---|---|
| §§1–9 | [L1–148](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L1-L148) | §§1–8,10 актуализированы; прежние данные только historical |
| §10 | [L149–164](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L149-L164) | §9 C8.1a archive PARTIAL |
| §§11–13 | [L165–222](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L165-L222) | §§3,9 Release verdict/ARCHIVE-FIX-01 |
| §§10–13 (общий диапазон) | [L149–222](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L149-L222) | §9 |
| §14 | [L223–327](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L223-L327) | CT-09 initial checkpoint historical only |
| §15 | [L328–340](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L328-L340) | Release workstream closure historical |
| §16 | [L341–457](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L341-L457) | historical clean-chat round-trip PASS |
| §§14–16 | [L223–457](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L223-L457) | §§1,8,10; no old commands copied |
| §§17–18 | [L458–516](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L458-L516) | §3 RES-014 combined |
| §19 | [L517–526](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L517-L526) | §3 RUNNER-AUDIT-001 |
| §20 | [L527–535](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L527-L535) | §§3,9 RH-A-001 exact provenance |
| §21 | [L536–548](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L536-L548) | §§2–5,9 RH-A-002 |
| §§19–21 | [L517–548](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L517-L548) | Historical independent FAIL/FAIL/BLOCKED preserved |
| §22 | [L549–574](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L549-L574) | §§4–7 current RH-A criteria |

**Historical Developer STATE navigation:** checked exact commit `adcd2389ea2b066d968e18f3c07a6178dfc0358a`, blob `194c4c9b85791fa57b01e5cead9fbf8bad326913` and section boundaries against compact §12. Current state via [live Developer STATE](../plans/DEVELOPER_STATE.md); historical conclusions only via these ranges.

| Former section | Pinned range / topic |
|---|---|
| §30 | [L1428–1456](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1428-L1456) five-minute Endurance |
| §31 | [L1457–1466](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1457-L1466) Developer closeout |
| §32 | [L1467–1518](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1467-L1518) historical exact Extended/Full handoff |
| §33 | [L1519–1630](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1519-L1630) approved RH plan and criteria |
| §50 | [L1793–1802](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1793-L1802) owner-approved Physics Frame Accounting |
| §53 | [L1822–1830](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1822-L1830) historical Performance diagnostic |
| §61 | [L1903–1913](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1903-L1913) S09.5 Developer final regression |
| §62 | [L1914–1921](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1914-L1921) owner Windows offline |
| §63 | [L1922–1934](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1922-L1934) S09.6 phases and raw wrapper |
| §64 | [L1935–1942](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1935-L1942) TI1 targeted telemetry |

Передать карту координатору для исправления зависимых ссылок, включая TASKS/RESOURCE_INDEX/PROJECT_ENTRYPOINT; другие документы не менять. Historical ADM-013 PASS WITH RISKS/clean-chat PASS относятся к 04.12.2026, round-trip HEAD cdeff7458b2acab59b356f5f3115d5db8b3d31d5; полный ход в старых §§14–16. New operational round-trip NOT RUN. ADM-017 отдельно.

**CHECKPOINT:** documentation-only; source blob preserved, scope exactly one Markdown, no new technical verdict or runtime. Publication commit/blob/diff/readback record in external handoff after actual write, not self-referential future SHA in STATE. Next executor coordinator independent review, then separate QA S09.6/TI1 follow-up. Unresolved archive and technical gates explicitly retained.
