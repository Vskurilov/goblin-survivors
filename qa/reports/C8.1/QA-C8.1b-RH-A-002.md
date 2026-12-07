# QA-C8.1b-RH-A-002 — независимый follow-up аудит Runner Hardening

**Дата:** 07.12.2026  
**Роль:** Independent QA  
**Предыдущий отчёт:** [QA-C8.1b-RH-A-001](QA-C8.1b-RH-A-001.md), 06.12.2026 — FAIL для Runner 02.4i  
**Проверяемый кандидат:** **DRAFT-02.4x-RH-A-S09-RESTORE-E2E**  
**Verdict:** **BLOCKED — RH-A gate не закрыт**

- **Game/base SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de
- **Administrative HEAD at audit start:** ca3bbbe265da5aab67aad1ef0ebc2d4888dc459c
- **Runner ZIP SHA-256:** 70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf
- **S07 verifier SHA-256:** 46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b
- **Game candidate source SHA-256:** 39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403
- **Game patch SHA-256:** 13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90

## 1. Резюме руководителю

Текущий Runner 02.4x прошёл независимую проверку архивной целостности, S07 Archive Trust, offline regression и synthetic S09.1–S09.5. Включая восстановление после отрицательных сценариев: **17/17 restore-последовательностей PASS**, 51 реальный дочерний процесс, 654 записи хешей файловых инвентарей.

Проверенные offline результаты:

- Linux final launcher: **21/21 модуль, 185/185 тестов, 0 failed, 0 skipped** — PASS_OFFLINE_SYNTHETIC_ONLY.
- Windows 11 owner diagnostic: **21/21 модуль, 185/185 тестов, 0 failed, 0 skipped, 0 timeout** — PASS_OFFLINE_SYNTHETIC_ONLY.
- S07 Archive Trust на точном Runner 02.4x: **548 hashes PASS**.
- Legacy replay сохранил исходные статусы: Extended — PASS в ограниченной области; Performance identity failure — BLOCKED; Performance — MEASURED_NOT_A_PERFORMANCE_VERDICT.

**Почему BLOCKED, а не PASS WITH RISKS:** §33 Developer STATE определяет S09 как synthetic executable E2E **плюс targeted runtime positive/negative/restored measurement probe**. Synthetic-часть выполнена, но S09.6 — контролируемая Godot Runtime negative/restored проверка — **NOT RUN**. Кроме того, R14/R15 сохраняют документированные ограничения без отдельного owner-approved defer с соответствующим блокированием Performance gate. Это недостаток обязательных доказательств, а не доказанный новый gameplay-дефект.

Предыдущий FAIL QA-C8.1b-RH-A-001 относится к точному Runner 02.4i и сохраняется как исторический verdict. Этот отчёт оценивает другой кандидат — 02.4x — и не переписывает предыдущий результат.

## 2. Bootstrap, scope и provenance

### 2.1. Репозиторий и границы

- Канонический PROJECT_ENTRYPOINT GitHub v2.2 использован вместо локального зеркала v2.0.
- Проверены PROJECT_RULES, ROLES, CONTINUITY_PROTOCOL, TASKS, RESOURCE_INDEX, DEV_LOG, Developer STATE §§33–35 и §§50–62, QA_RULES, TEST_PLAN, REGRESSION, README и QA_STATE.
- GitHub main на старте: ca3bbbe265da5aab67aad1ef0ebc2d4888dc459c.
- Сравнение main с game/base SHA: **252 ahead / 0 behind**. В сравнении присутствуют только административные и QA-документы; игровых исходников в этих изменениях нет.
- QA работал с точным внешним Runner ZIP 02.4x, а не с предположительным Python-снимком из main.
- Изменения QA публикуются только в qa/. Игровой код, coordination/, plans/DEVELOPER_STATE.md, Drive sharing/ownership и чужие STATE не изменялись.

### 2.2. Игровой кандидат и patch scope

- Game/base: bbe494e7ba127b560aba87d233551e53f1ab78de.
- Единственная цель game patch: scripts/debug/stress_test.gd.
- Candidate source SHA-256: 39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403.
- Game patch SHA-256: 13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90.
- git apply --stat на patch подтверждает один целевой файл — scripts/debug/stress_test.gd; игровой patch не интегрирован в main.
- S09.5 Runner patch SHA-256: cba2fba14d948f088d619c27278bb0b7f7ce5d3376464033828b87c4abe390ce. Его diff затрагивает шесть внешних Runner/tools/docs/test файлов; gameplay/C++/DLL не меняет.
- Production CLI не получает synthetic suite/flag: synthetic executor остаётся приватным test-only путём; обычный production path продолжает использовать production executor.

**Ограничение patch-chain проверки:** точный архив predecessor 02.4w не вложен в текущий QA transfer bundle. SHA текущего 02.4x и S09.5 patch проверены; git apply --stat проверен. Developer STATE §61 сообщает, что apply/check/reverse-check и pre-inventory tree equality были выполнены разработчиком против 02.4w, но QA не выдаёт это за повторно выполненную независимую проверку predecessor bytes.

## 3. Целостность доказательств

Все размеры относятся к фактически полученным байтам. CRC и внутренние SHA256SUMS проверены повторно.

| Артефакт | Размер | SHA-256 | Проверка |
|---|---:|---|---|
| QA transfer bundle | 8,890,594 B | ba4786f3d153c3d6b4f08b8a18e13ab41a7684b59868663c5f568ef6f35dc7c2 | ZIP CRC PASS; 24/24 manifest entries |
| Developer final evidence | 8,433,793 B | 67c90f036f755aed153b0fe7b91824cef9f6b20cffa7ae84a6359cae1c5fbb45 | ZIP CRC PASS; 1,405/1,405 SHA |
| Owner Windows diagnostic | 1,193,104 B | ce46c0187e70c38f505ff4b03e69fad2fc5691307537c00f3608f828dff58c97 | ZIP CRC PASS; 962/962 SHA |
| QA-run archive | 1,436,904 B | 801023ef48149d09bd2eb058c664c1e5a3d7024efa246ef32ce32b1399e501ae | ZIP CRC PASS; 1,140/1,140 SHA |
| Exact Runner 02.4x | 5,311,468 B | 70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf | ZIP CRC PASS; 548/548 SHA |
| Linux final launcher diagnostic | 1,178,245 B | e0329e20c93b12ab5deaa0344b966abcd69cfe54aa4c6b563a10c281ba141951 | ZIP CRC PASS; 962/962 SHA |

Transfer manifest — 24/24; Developer evidence — 1,405/1,405; Windows diagnostic — 962/962; QA-run archive — 1,140/1,140. Внутренние SHA списки уникальны, все перечисленные файлы присутствуют, несовпадений нет.

**S07:** внешний verifier SHA совпадает с заявленным 46bb897c...; verifier запущен на точном 02.4x. Вывод: PASS_ARCHIVE_TRUST: 548 hashes. Проверка предшествует использованию локальных Runner модулей. Это подтверждает архивную целостность/инвентарь, не цифровую подпись происхождения.

## 4. Offline regression и synthetic E2E

### 4.1. Offline regression

| Группа | Модулей | Тестов | Результат |
|---|---:|---:|---|
| Base suites + S09.1 | 17 | 165 | PASS |
| S09.2 negative E2E | 1 | 8 | PASS |
| S09.3 process E2E | 1 | 4 | PASS |
| S09.4 archive-conflict E2E | 1 | 5 | PASS |
| S09.5 restore matrix | 1 | 3 test methods / 17 subcases | PASS |
| **Итого** | **21** | **185** | **0 failed / 0 skipped** |

QA-run архив фиксирует, что собственный aggregate-prefix запуск QA не дошёл до terminal result в пределах внешнего лимита; оставшиеся модули были выполнены отдельными вызовами. Поэтому QA не маркирует этот прерванный aggregate invocation как PASS.

Отдельно проверен Developer Linux final launcher smoke: PASS_OFFLINE_SYNTHETIC_ONLY, 21/21 модуль, 185/185 тестов, диагностический ZIP SHA e0329e20..., 962/962 checksum. Owner Windows diagnostic независимо сверен по байтам: Windows 11 build 22631, CPython 3.13.1 AMD64, 21/21 модуль, 185/185 тестов, все module process exit 0, timeout=false, 0 failed/skipped. В обоих случаях godot_runtime: NOT_RUN.

### 4.2. S09.1–S09.5

| Этап | Сценарии | Результат |
|---|---|---|
| S09.1 | Positive synthetic child, production validators и managed evidence lifecycle | 2/2 PASS |
| S09.2 | 8 malformed/missing config, CSV, sidecar и marker случаев | 8/8 ожидаемых отказов PASS |
| S09.3 | Early exit, non-zero exit, timeout с partial и complete evidence | 4/4 ожидаемых отказов PASS |
| S09.4 | 5 реальных filesystem destination conflicts | 5/5 PASS; ложная публикация ZIP не подтверждена |
| S09.5 | Positive → mutation → restored | 17/17 последовательностей PASS |

S09.5 детализация:

- 8 data mutation cases, 4 process failure cases, 5 archive conflict cases.
- 51 реальный дочерний запуск и 51 process record; отдельное утверждение о 51 уникальном PID не делается.
- 654 записи SHA-256 по positive/mutation/restored file inventories: 221 + 212 + 221; расхождений в проверенных инвентарях нет.
- Все 17 sequence records подтверждают previous_evidence_unchanged и restored_payload_matches.
- 59 canonical published synthetic ZIP outputs и 615 внутренних SHA entries; 10 намеренных collision targets — файлы/каталоги, а не корректные ZIP. В QA-run архиве присутствуют ещё 8 дополнительных прямых S09.5 raw rerun ZIPs; они не считаются новыми логическими тест-кейсами.
- Все эти результаты имеют классификацию SYNTHETIC_NOT_RUNTIME.

### 4.3. Legacy replay

Read-only Replay-S09-Legacy.py запущен на точном Runner 02.4x против трёх вложенных исторических архивов:

| Архив | Перепроверено | Сохранённый статус |
|---|---:|---|
| Extended 02.4r2 / 160823 | 74 benchmark + 20 interactive windows | PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY |
| Performance failure / 162016 | 3 окна; identity failure сохранён | BLOCKED_ENVIRONMENT_IDENTITY |
| Performance / 163621 | 12 архивных окон | MEASURED_NOT_A_PERFORMANCE_VERDICT |

Replay завершился PASS_LEGACY_REPLAY. Это повторная проверка архивных результатов текущими валидаторами, не новый Godot запуск и не новая Performance сертификация. Исторический Full FAIL_STRICT / DEBT-QA-003 остаётся без изменений; этот компактный replay не переигрывал Full.

## 5. Матрица R01–R18

Статусы ниже относятся к точному Runner 02.4x и его коду/регрессионным тестам. Это не заявление, что старый 18-case reproducer был запущен неизменённым: его supplementary script привязан к API/путям 02.4i. Эквивалентные актуальные контракты покрываются текущими тестовыми модулями; отдельные residual probes отмечены ниже.

| ID | Статус | Независимый вывод |
|---|---|---|
| R01 | PASS — targeted regression | Exact-density immortal cohort отвергает ненулевые deaths/kills; positive fixture сохраняется. |
| R02 | PASS — targeted regression | TPS/project max steps независимо pin-ятся; CSV и downstream summary/report не могут сами объявить другой cap. |
| R03 | PASS — targeted regression | Arrow/requested/shot registry bounds и consistency проверяются. |
| R04 | PASS — targeted regression | Standalone и extended validators проверяют derived FPS/game-speed/wall bounds; старый путь с произвольными завышенными ratios больше не принимает мутацию. |
| R05 | DEFERRED — RH-B | Producer rounding mismatch не менялся в RH-A; не объявляется исправленным. |
| R06 | PASS — targeted regression | Tick-frame budget fractions пересчитываются по sidecar; rounding bounds и summary consistency проверяются. All-frame budget без sidecar остаётся явно unverified. |
| R07 | PASS — targeted regression | Aborted/incomplete evidence отвергается; restored valid fixture проходит. |
| R08 | PASS — targeted regression | Duplicate/missing/extra sidecar cells и schema/header inconsistencies отвергаются. |
| R09 | PASS — targeted regression | Quantile ordering и summary-only budget monotonicity проверяются, включая ранее пропущенную мутацию. |
| R10 | PASS — offline identity contract | Для Performance comparison требуется полный typed trusted identity; partial/missing/incompatible identity блокируется. Godot runtime identity в этом аудите не собирался. |
| R11 | PASS — targeted regression | Interactive marker authoritative, matching stdout copy допускается; contradictory markers/backend/revisions/rows отвергаются. |
| R12 | PASS — targeted regression | Completion/prefill/ready markers, row count, target, warmup и порядок сверяются с CSV/контрактом. |
| R13 | PASS — targeted regression | ANSI ERROR/FATAL/Parse/crash markers не маскируются ожидаемым setup rejection; действует точная allowlist. |
| R14 | PARTIAL | Missing/duplicate applicable columns, finite/nonnegative values и on/off contract проверяются. Но producer не выдаёт per-metric sample counts; результат прямо содержит UNVERIFIED_PRODUCER_DOES_NOT_EMIT_PER_METRIC_COUNTS. Performance gate остаётся BLOCKED до закрытия/owner-approved defer. |
| R15 | PARTIAL | Trace grammar, finite vectors, event/shot tuple structure и strict byte comparison проверяются. Бинарный shot-state hash нельзя независимо пересчитать из lossy Godot textual representation; не вводить tolerance и не relabel strict parity. |
| R16 | PASS — targeted regression | Machine-readable discovered/executed/failed/skipped counts; нулевой запуск, пропуск, timeout и mismatch не дают ложный PASS. |
| R17 | PASS — targeted regression | Summary/report integer fields требуют строгие int; bool/float/string coercion не допускается. |
| R18 | PASS — targeted regression | Backend tuple строго typed; смешанный/неизвестный backend не нормализуется в C++/GDScript. |

## 6. Матрица S01–S09

| ID | Статус | Независимый вывод |
|---|---|---|
| S01 | PASS — documented boundary | Hold доказывается только внутри captured measurement windows; непрерывный глобальный hold не заявляется. |
| S02 | PASS — documented boundary | Warmup applicability документирована: natural mode не получает искусственно добавленный warmup; density path использует явно заданный warmup. |
| S03 | PARTIAL | Offline interactive contract проверяет применение настроек между окнами и restart-only backend/seed. Реальная Godot live-edit negative/restored проверка не выполнена. |
| S04 | PARTIAL | CLI finite/range/path preflight усилен. Inspector, live user:// aliases/junctions и полный producer scope не подтверждены этим offline аудитом. |
| S05 | PARTIAL | Partial logs, failure manifest, atomic ZIP и сохранение primary error проверены; S09.4 конфликтные targets обработаны fail-closed. Реальные disk-full и mid-write filesystem failures в этом цикле не запускались. |
| S06 | PASS — offline contract | Timeout budget учитывает длительность workload; несовместимый бюджет отклоняется до запуска. Это preflight, не доказательство скорости/завершения игры. |
| S07 | PASS | Exact external verifier прошёл на чистом extraction: 548 hashes; path, manifest, inventory и extraction destination проверки активны. |
| S08 | PARTIAL / Performance BLOCKED | Typed runtime identity collector/validator и unit tests существуют; свежий Godot runtime attestation, renderer/DLL/user-data evidence на owner machine в этом QA-run отсутствуют. |
| S09 | PARTIAL | S09.1–S09.5 synthetic executable E2E PASS. S09.6 controlled Godot Runtime positive/negative/restored measurement probe NOT RUN. |

## 7. Дефекты, риски и непроверенные области

1. **S09.6 — обязательный blocker RH-A.** §33 требует targeted runtime positive/negative/restored measurement probe. Windows offline diagnostic прямо сообщает godot_runtime: NOT_RUN. Для закрытия нужен согласованный Windows/Godot запуск на точном game/base SHA и Runner 02.4x, с реальным положительным запуском, контролируемой отрицательной мутацией и restored запуском. Точную команду должен предоставить Developer из актуального handoff; QA не изобретает CLI.
2. **R14 — Performance gate blocked.** Нет независимых per-metric sample counts/denominators от producer. Нужен минимальный контракт producer либо явное owner-approved defer с блокированием соответствующего Performance gate.
3. **R15 — trace evidence limitation.** Невозможно восстановить binary shot-state digest из lossy text; нужно документировать доказуемую границу/допустимый контракт, не ослабляя byte-exact strict comparisons. Исторический cross-backend FAIL остаётся DEBT-QA-003.
4. **R05 — отдельный RH-B.** Не смешивать с RH-A и не считать закрытым.
5. **S03/S04/S05/S08** имеют ограничения, перечисленные в матрице; они не превращены в runtime PASS.
6. **Performance, Release, gameplay integration, owner acceptance и 60 FPS claim** не выполнялись и не сертифицированы этим отчётом.
7. Полный QA-C8.1b-FINAL и DEV-C8.1b остаются **PARTIAL / PENDING / BLOCKED** и **OPEN / NOT ACCEPTED** соответственно.
8. В coordination/TASKS.md нет отдельной строки для follow-up QA-C8.1b-RH-A-002; есть общий QA-C8.1b-FINAL со статусом PARTIAL/PENDING/BLOCKED. QA не редактирует TASKS/RESOURCE_INDEX/DEV_LOG — регистрацию должен выполнить координатор.
9. QA-run и transfer ZIP предоставлены в текущем QA handoff и проверены по байтам; canonical Drive registration/readback для новых raw QA архивов **не выполнены**. Отчёт и индекс публикуются в GitHub qa/.

## 8. Заключение и передача

**Итоговый verdict: BLOCKED — RH-A OPEN.** Offline hardening и synthetic S09.1–S09.5 подтверждены; обязательная S09.6 Runtime проверка и остаточные R14/R15 gates не закрыты. Доказанного нового gameplay parity FAIL этим follow-up не установлено. Предыдущий QA-C8.1b-RH-A-001 FAIL остаётся историческим результатом для 02.4i.

**Следующие действия:**

- **Developer:** предоставить точный, актуальный PowerShell/Godot command для S09.6 и выполнить positive → controlled negative → restored runtime probe; отдельно решить R14/R15 без ослабления строгих проверок.
- **Owner:** подтвердить, остаётся ли Performance частью C8.1b acceptance или переносится в отдельный post-QA gate; любой defer R14/R15 должен быть явным и с соответствующим gate disabled/blocked.
- **Coordinator:** зарегистрировать этот отчёт и residuals в TASKS/RESOURCE_INDEX/DEV_LOG/PROJECT_ENTRYPOINT, не меняя QA verdict.
- **QA:** повторить только затронутые обязательные проверки после получения exact evidence; не требовать повторного Full/5-minute Endurance без причины изменения соответствующих путей.

QA не интегрирует game patch, не закрывает milestone вместо руководителя и не изменяет документы других ролей.

## 9. Уточнение критериев закрытия RH-A (07.12.2026)

Это уточнение разграничивает обязательные условия закрытия RH-A, ограничения отдельных gates и более широкий scope QA-C8.1b-FINAL. Оно **не является новым запуском тестов и не меняет verdict этого отчёта**.

### 9.1. Что необходимо для закрытия RH-A

1. **S09.6 — обязательный runtime evidence.** Выполнить на точной паре game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de` + Runner `DRAFT-02.4x-RH-A-S09-RESTORE-E2E` контролируемый Godot Runtime probe: positive → controlled negative → restored. Developer предоставляет точную актуальную PowerShell/Godot-команду и ожидаемые артефакты; QA проверяет фактические логи/результаты. До получения evidence S09.6 остаётся NOT RUN, RH-A — BLOCKED.
2. **R14 — закрыть или формально отложить.** Для закрытия исправлением нужен producer-backed per-metric sample count/denominator и positive/negative regression. Альтернатива — явное owner-approved defer; соответствующий Performance gate при этом остаётся disabled/BLOCKED. Сейчас R14 = PARTIAL.
3. **R15 — закрыть или формально отложить.** Зафиксировать доказуемую границу trace contract так, чтобы проверка не претендовала на восстановление binary shot-state hash из lossy text и не ослабляла byte-exact strict comparison. Если контракт не может быть реализован в текущем scope, требуется явный owner-approved defer с блокировкой соответствующего gate. Сейчас R15 = PARTIAL; исторический DEBT-QA-003 / Full FAIL_STRICT не меняется.
4. Сохранить уже подтверждённые RH-A результаты: R01–R13 и R16–R18 — PASS в пределах описанных targeted/source checks; S09.1–S09.5 — synthetic PASS; S07 — 548 hashes PASS; offline — 185/185. Повторять весь набор или 5-minute Endurance без изменения затронутого пути не требуется.

### 9.2. Что остаётся ограничением, но не превращается автоматически в новый широкий rerun

- **S03 / S04 / S05 / S08** сохраняют ровно статусы и ограничения из матрицы §6: S03 — PARTIAL (live-edit runtime negative/restored не выполнен); S04 — PARTIAL (Inspector, live `user://` aliases/junctions и полный producer scope не подтверждены); S05 — PARTIAL (реальные disk-full/mid-write failures не запускались); S08 — PARTIAL / Performance BLOCKED (свежая Godot runtime identity attestation отсутствует). Эти пункты нельзя переименовывать в runtime PASS. Они требуют отдельного расширения проверки только если соответствующий live/Performance gate включается в согласованный scope; до этого такой gate не считается доказанным.
- **R05** относится к отдельному RH-B и не входит в RH-A closeout. Его нельзя считать исправленным, но он не должен смешиваться с RH-A.
- **Performance, Release, natural-spawner endurance, integration и owner acceptance** — отдельные решения/gates полного C8.1b, а не утверждения этого RH-A follow-up. Performance остаётся BLOCKED до достаточной identity/coverage evidence и решения Owner о месте этого gate.

### 9.3. Граница закрытия

RH-A может быть повторно оценён QA после S09.6 и закрытия R14/R15 либо явного owner-approved defer с соответствующими gates disabled/BLOCKED. Это **не закрывает автоматически QA-C8.1b-FINAL или DEV-C8.1b**. Для полного milestone остаются отдельные вопросы: принятие/замена исторических Extended/Full evidence, сохранение Full FAIL_STRICT / DEBT-QA-003, решение по Performance и Release/natural-spawner scope, интеграция и финальная owner acceptance.

Координатор регистрирует RH-A-002 и остаточные действия в coordination-реестрах; QA обновляет только `qa/` и не меняет чужие документы. Текущий verdict остаётся **BLOCKED — RH-A OPEN**.

