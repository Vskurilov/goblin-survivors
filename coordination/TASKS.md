# Beard ’n’ Horde — единый реестр задач

Версия 3.29 (ADM-017 F coordinator) | 09.12.2026 | Владелец: координатор. INDEX_END_LINE=94.
<!-- BOOTSTRAP INDEX BEGIN -->

## Контрольная точка

Исходный HEAD `3f7c7d5a9d47be48f56f7572bf7bf273eb369cb7`; game/base `bbe494e7ba127b560aba87d233551e53f1ab78de`. [Предыдущая точная редакция](https://github.com/Vskurilov/goblin-survivors/blob/3f7c7d5a9d47be48f56f7572bf7bf273eb369cb7/coordination/TASKS.md). Локальный checkout и runtime NOT RUN.

Активная очередь ниже — единственный текущий статус активной задачи в TASKS. По Task ID перейти к подробному разделу и первичным доказательствам на том же SHA; перед действием обязательны критерии и действующие решения. История — после индекса и в Git. ADM-017: A/B/C/D и новый порядок регистрации активированы решением руководителя 09.12.2026; подробности §ADM-017 и DEV_LOG.

**DEC-001 / DEC-013:** C8.1b → согласованные исправления багов → PERF-PRE-GAMEPLAY-001 → решение руководителя о запасе и необходимых работах → выполнение необходимых работ → разработка gameplay. BACKUP-001 сохраняется перед gameplay. C8.2 автоматически не запускается; PERF-001 после новых механик отдельно. Обычная нагрузка arrows=0 без использующих параметр врагов — не дефект.

## Ближайшие действия

1. Developer: выполнить DEV-C8.1b-RH-A-R14R15-PLAN — контракты R14/R15 и план исправления, без реализации; QA независимо проверяет проект контрактов и тест-матрицу; координатор передаёт руководителю на отдельное утверждение.
2. Координатор + QA + Developer: согласовать точную редакцию отдельного обязательного Performance gate по DEC-016; до утверждения редакции действующий критерий QA-C8.1b-FINAL не ослаблять. Owner STATE актуализировать при следующем checkpoint; архивы не перезагружать.
3. Руководитель: утвердить контракты/план и точную границу Performance; отдельно решить historical 02.4e substitution, RH-B и Release/natural-spawner scope. До утверждения реализации Runner остаётся frozen.
4. Developer + QA: необходимые согласованные остаточные проверки/исправления и полный независимый QA C8.1b.
5. Руководитель: решение об интеграции после QA, интеграция, итоговый diff/необходимые регрессии, окончательная приёмка; координатор регистрирует закрытие.

Параллельно — оставшиеся архивные действия, ADM-015/017 в разрешённых границах; ADM-016 CLOSED. Это очередь координации, не изменение DEC-013 и не разрешение нового технического scope.

## Активные задачи и зависимости

P0 — блокирует безопасное продолжение; P1 — ближайший утверждённый этап; P2 — следующая работа/существенный долг; P3 — улучшение. Прежние приоритеты сохранены, P1*/P2* для новых записей — предложения координатора до отдельного подтверждения. Статус задачи, Developer closeout, QA verdict, интеграция, приёмка и архивирование — независимые факты. NOT RUN не равно FAIL. Регистрация ID не разрешает реализацию.

**Обязательные границы:** C8.1b не принят; до отдельного утверждения точной редакции Performance действует прежний QA-C8.1b-FINAL. Не начинать реализацию R14/R15 до одобрения плана. DEC-013/016 и BACKUP-001 сохраняются; критерии в подробных разделах.

| ID | Тип / приоритет | Задача / owner | Статус |
|---|---|---|---|
| [DEV-C8.1b](#dev-c81b) | Debug / P1 | Вариант B; Developer, QA; интеграция/приёмка руководителем | **OPEN / NOT ACCEPTED** |
| [DEV-C8.1b-RH-A](#dev-c81b-rh-a) | Runner / P1* | Точечное исправление внешнего Runner; Developer | Developer closeout; RH-A OPEN |
| [QA-C8.1b-FINAL](#qa-c81b-final) | QA / P1 | Полный независимый QA; QA, handoff Developer | **PARTIAL / PENDING / BLOCKED** |
| [DEBT-RUNNER-R14](#debt-runner-r14) | Runner / P1* | Per-metric sample counts/denominators; Developer + QA | PARTIAL |
| [DEBT-RUNNER-R15](#debt-runner-r15) | Runner / P1* | Проверяемый trace contract; Developer + QA | PARTIAL |
| [DEV-C8.1b-RH-A-R14R15-PLAN](#dev-c81b-rh-a-r14r15-plan) | Runner / P1* | Developer (проект), QA (независимое review), координатор (регистрация), руководитель (утверждение) | **AUTHORIZED — DESIGN ONLY / NOT RUN** |
| [DEV-C8.1b-RH-B](#dev-c81b-rh-b) | Runner / P2* | Producer-часть R05; Developer + QA | Отложена |
| [QA-C8.1b-PERF](#qa-c81b-perf) | QA / P1* | Performance текущего кандидата; Developer + руководитель, QA | BLOCKED |
| [QA-C8.1b-RELEASE](#qa-c81b-release) | QA / P2* | Release точного кандидата; Developer + руководитель, QA | NOT RUN; scope согласовать |
| [DEBT-QA-003](#debt-qa-003) | Техдолг / P2 | Retire/hit и row IDs C++/GDScript; Developer + QA | OPEN, accepted debt; strict FAIL |
| [PERF-C8.1a](#perf-c81a) | Измерения / P2 | RAMP 2000/3000; руководитель + Developer, QA | OPEN |
| [QA-NATIVE-001](#qa-native-001) | QA / P2 | Native negative mutation; Developer + QA | OPEN / NOT RUN |
| [QA-LIFECYCLE-001](#qa-lifecycle-001) | QA / P2 | Gem/drop и callback/reentrancy; Developer + QA | OPEN |
| [PERF-PRE-GAMEPLAY-001](#perf-pre-gameplay-001) | Измерения / P1 | Ревизия оптимизаций; Developer + руководитель, QA | Запланирована, обязательная |
| [DEV-C8.2](#dev-c82) | Оптимизация / условный P2 | Пакетное движение/расталкивание; Developer | Отложен |
| [DESIGN-001](#design-001) | Геймплей / P2 | Камера, размеры, читаемость; геймдизайнер + руководитель | Предложен; часть кода интегрирована |
| [DESIGN-002](#design-002) | Геймплей / P2 | Первый срез «орда с мозгами»; дизайнер → Developer | Предложен / BLOCKED |
| [PERF-001](#perf-001) | Измерения / P2 | Профиль после новых механик; руководитель + Developer | Запланирован условно |

## Действующие ограничения и решения, ожидаемые от руководителя

| Вопрос | Действующий критерий до решения | Предлагаемое действие |
|---|---|---|
| S09.6 | DEC-016: функциональная достаточность принятого evidence только для exact frozen 02.4x, PASS WITH RISKS; strict environment не выполнен | Не повторять six-run triplet только из-за variance; raw BLOCKED_OR_FAILED сохраняется. QA проверяет применимость прежнего evidence к изменённому кандидату по правилу 8; отдельный strict/performance claim не разрешён. |
| R14/R15 | PARTIAL; DEC-016: подготовка контрактов и плана исправления утверждена | DEV-C8.1b-RH-A-R14R15-PLAN; QA review и отдельное одобрение реализации. Не defer, strict comparator неизменен. |
| Исторические 02.4e | Точные Extended run 20261204-211448-237 и Full 20261204-212142-064 отсутствуют в каноническом Drive; требование сохраняется | QA оценивает RES-023 и fresh replay как альтернативу; руководитель отдельно утверждает замену и риск. Исходные архивы не считать проверенными, FAIL_STRICT не отменять |
| Handoff / runner_revision | Embedded 02.4h handoff/manifest содержат устаревшие NOT RUN и one-minute label | Developer даёт актуальный supplement/manifest с точной provenance, не меняет исторические ZIP; QA подтверждает покрытие, S09 handoff не автоматически достаточен |
| Performance | BLOCKED; DEC-016: направление отдельного обязательного post-QA gate до gameplay утверждено | Точную редакцию критериев подготовить и представить руководителю; пока прежнее условие QA-C8.1b-FINAL сохраняется. PERF-PRE-GAMEPLAY-001 обязателен. |
| Release / natural-spawner | Не доказаны RES-014; точный scope требует решения | Определить применимость в полном C8.1b или отдельных gates; не закрывать автоматически |
| RH-B / R05 | Deferred, не исправлен | Выбрать контракт и scope отдельно; не открывать работу самовольно |

TS-06/07 разрешают подготовку решений, не замену evidence, не defer и не изменение QA criteria. Исключения требуют явного решения с обоснованием и риском; фактический verdict не переписывается.

## Архивирование и резервное копирование

| ID | Приоритет / owner | Статус |
|---|---|---|
| [ARC-C8.1A-QA-001](#arc-c81a-qa-001) | P2* / QA, координатор | PARTIAL |
| [BACKUP-001](#backup-001) | P1 / координатор + руководитель | Запланирован |

Статус пакета и состав: [RESOURCE_INDEX](RESOURCE_INDEX.md), manifest; закрытие поручения отдельно, по действующему архивному протоколу. Открытые исторические обязательства — RESOURCE_INDEX; BACKUP-001 — [BACKUP_LOG](BACKUP_LOG.md).

## Административные задачи

| ID | Приоритет / owner | Статус |
|---|---|---|
| [ADM-001](#adm-001) | P1 / координатор | Частично проверен |
| [ADM-002](#adm-002) | P2 / координатор | OPEN; связанная запись |
| [ADM-003](#adm-003) | P2 / координатор + дизайнер | OPEN |
| [ADM-004](#adm-004) | P2 / координатор + дизайнер | OPEN |
| [ADM-005](#adm-005) | P2 / координатор + Developer | Частично выполнен |
| [ADM-007](#adm-007) | P2 / координатор + руководитель | OPEN; связанная запись |
| [ADM-008](#adm-008) | P3 / координатор | OPEN; связанная запись |
| [ADM-009](#adm-009) | P3 / координатор | OPEN, исторический риск |
| [ADM-014](#adm-014) | P1 / координатор | Сопровождение |
| [ADM-015](#adm-015) | P1 / координатор + дизайнер + руководитель | IN PROGRESS; owner BOOTSTRAP/STATE/CT/round-trip NOT RUN |
| [ADM-017](#adm-017) | P2* / координатор, владельцы профильных документов | **IN PROGRESS — A/B/C/D ACTIVE; F coordinator PASS WITH RISKS (1/4)** |
| [DOC-001](#doc-001) | P1 / координатор + Developer | Частично выполнена |

[Дефекты и риски](#дефекты-и-риски--ссылочные-записи) — связанный реестр, не отдельные работы. [Закрытые и исторические задачи](#закрытые-и-исторические-задачи), [историческая навигация](#исторические-решения-и-контрольные-точки--постоянные-ссылки).

При противоречии сверить подробную запись, DEV_LOG, QA report/evidence и владельца; не считать индекс доказательством приёмки. Не подтверждённое обязательное условие — BLOCKED. Правила обновления ниже.
<!-- BOOTSTRAP INDEX END -->
## Подробности задач — критерии, зависимости и доказательства

Статус, приоритет и owner — в активной очереди выше. Ниже сохранены подробные критерии; сведения о результатах конкретных проверок относятся к указанным доказательствам, не заменяют текущий статус.

### DEV-C8.1b

DEC-013 ниже. [historical Developer closeout §31](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1428-L1466)/[RH-A §63](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1922-L1934); [TI1 §64](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1935-L1942) — диагностический overlay. Закрытие: полный независимый QA по утверждённому scope → решение об интеграции → интеграция руководителем → diff/необходимые регрессии → отдельная приёмка. Следующий шаг — DEV-C8.1b-RH-A-R14R15-PLAN по DEC-016; затем отдельное одобрение и согласованные остаточные проверки.

### DEV-C8.1b-RH-A

[RH-A-002 §9](../qa/reports/C8.1/QA-C8.1b-RH-A-002.md), [historical Developer §33](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1519-L1630), [§63](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1922-L1934); [RH-A-003](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md) выполнен: BLOCKED, S09.6 functional PASS WITH RISKS, strict wrapper BLOCKED_OR_FAILED; TI1 targeted PASS; R14/R15 PARTIAL. DEC-016: S09.6 функционально достаточен для проверенного 02.4x с variance; R14/R15 — план исправления, не defer и не реализация. RH-A остаётся OPEN/BLOCKED. R05 отдельно; S03/04/05/08 ограничения ниже. Не расширять архитектуру.

### QA-C8.1b-RH-A-002

[Отчёт 07.12](../qa/reports/C8.1/QA-C8.1b-RH-A-002.md); S09.6 тогда NOT RUN. RES-019—021 теперь доступны, verdict не изменён. Follow-up 003 выполнен; исторический verdict не изменён.

### QA-C8.1b-RH-A-003

[Отчёт 08.12](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md), [commit d089529](https://github.com/Vskurilov/goblin-survivors/commit/d089529457fd631296b7dd44f91c8de1b8cdee13). Exact-byte integrity PASS; S09.6 functional PASS WITH RISKS, raw BLOCKED_OR_FAILED; TI1 targeted independent PASS, 23/23 stock + 10/10 offline sensitivity; R14/R15 PARTIAL. Fresh Godot runtime NOT RUN. Broad rerun not recommended; strict criterion retained → targeted same-driver six-run triplet only after explicit approval. DEC-016 принято после отчёта: functional sufficiency S09.6; R14/R15 design-only; Performance separation direction approved. Исторический verdict не изменён. Archive REV-01 registered separately.

### QA-C8.1b-FINAL

RH-A и обязательные контракты DEC-013; актуальный точный handoff/candidate/manifest, исходные Extended/Full 02.4e либо явно одобренная после QA замена, strict/backend traces, positive/negative/restored, Performance evidence либо явное owner decision о separate post-QA gate. Release/natural-spawner scope — отдельное решение, не доказано RES-014. Полный verdict в qa/. DEC-016 согласует направление separate mandatory post-QA Performance; до утверждения точной редакции критерий не ослаблен. Остальные критерии неизменны.

### DEBT-RUNNER-R14

TI1 counts/raw только single-window RAMP overlay. Producer-backed contract и positive/negative regression (restored по применимому утверждённому контракту) либо явный owner-approved defer; Performance gate BLOCKED при defer. RH-A-003 подтвердил TI1 targeted PASS; это не closure frozen Runner. DEC-016: разработать контракт и план; PARTIAL до реализации и независимого QA; defer не утверждён.

### DEBT-RUNNER-R15

Lossy text не позволяет независимо восстановить binary shot-state digest. Доказуемая граница без ослабления byte-exact strict comparisons либо явный defer с соответствующим gate BLOCKED. DEBT-QA-003 OPEN. DEC-016: разработать проверяемый контракт и план, без реализации; defer не утверждён.

### DEV-C8.1b-RH-A-R14R15-PLAN

DEC-016 и RH-A-003 §§5–6. Два контракта, точные границы файлов/форматов, варианты/риски, совместимость и fail-closed, тест-матрица positive/negative/restored, минимальный runtime и оценка повторного использования evidence, handoff и откат. Проект Performance boundary совместно с QA. Frozen 02.4x/TI1, исходные архивы и код не менять; отдельное одобрение до реализации.

### DEV-C8.1b-RH-B

Отдельный scope и выбор руководителем integer tick plan либо явного отказа неподдерживаемых дробных длительностей до запуска; согласование QA и regression. Не входит в RH-A, не исправлен; без решения не начинать. [historical Developer STATE §33](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1519-L1630).

### QA-C8.1b-PERF

R14, S08 identity/coverage и согласованная сопоставимая методика. DEC-016: направление отдельного обязательного post-QA gate до gameplay утверждено; точная редакция границы pending, до её утверждения действующий критерий полного QA сохраняется. TI1/старые DEBUG измерения не сертификат.

### QA-C8.1b-RELEASE

Не смешивать с принятым QA-RELEASE-001 на bbe494e. Если включён в scope, подтвердить правильную DLL, runtime и согласованные контракты/регрессии.

### DEBT-QA-003

Отдельный согласованный handoff/срез, строгие assertions активны. Закрытие после отдельного решения и подтверждённого parity результата. Не relabel Full FAIL_STRICT.

### PERF-C8.1a

Идентичные сцены, baseline raw CSV, hashes/diff сцен, mean/P99/max/separation; +16,9% (+0,255 мс) при 3000 — историческое наблюдение. Не дублировать замеры при доказанном QA эквивалентном покрытии в PERF-PRE-GAMEPLAY-001.

### QA-NATIVE-001

Изолированная C++ мутация/rebuild → ожидаемый отказ целевого теста → restored PASS; GDScript/bridge mutations не заменяют.

### QA-LIFECYCLE-001

Per-target: один gem на реальную смерть при наличии ресурса, ноль на despawn; callback/reentrancy assertions по согласованному handoff.

### PERF-PRE-GAMEPLAY-001

После C8.1b и согласованных исправлений багов; критерии DEC-013 ниже. Закрытие — проверенные измерения и явное решение руководителя о запасе/работах.

### DEV-C8.2

PERF-PRE-GAMEPLAY-001 либо последующий PERF-001/актуальные измерения; необходимость, отдельное одобрение scope, A/B и независимый QA. Не начинать автоматически.

### DESIGN-001

41df8f6, 5437a18, c6bab85; плейтест, согласованные параметры, не повторять реализованное; самостоятельная роль после ADM-015.

### DESIGN-002

C8.1b принят, согласованные bugfix, PERF-PRE-GAMEPLAY-001, решение и необходимые оптимизации, BACKUP-001; затем утверждение MVP/столпов/архитектуры/плейтест-критериев. Лидер/шаман — варианты, не утверждённое задание.

### PERF-001

После значимого игрового среза; сопоставимые сценарии/CSV с ПК руководителя, реальный bottleneck. Не заменяет PERF-PRE-GAMEPLAY-001.

### Текущий кандидат и границы доказательств

- RH-A Runner `DRAFT-02.4x-RH-A-S09-RESTORE-E2E`, ZIP SHA-256 `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf`; candidate source `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`; game patch `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`; единственный target scripts/debug/stress_test.gd; RES-019, не интегрирован. TI1 — отдельно одобренный debug telemetry overlay, RES-020/021, не замена замороженного Runner.
- RH-A-002: offline 185/185, S07 548 hashes, S09.1–S09.5 synthetic E2E PASS; R01–R13 (R05 producer deferred RH-B) и R16–R18 — PASS в границах targeted/source checks. S03 PARTIAL (live-edit negative/restored), S04 PARTIAL (Inspector, live user:// aliases/junctions, полный producer scope), S05 PARTIAL (real disk-full/mid-write), S08 PARTIAL / Performance BLOCKED (fresh trusted runtime identity). Расширять проверки только для включённых gates; не relabel runtime PASS.
- [S09.6 historical §63 Developer STATE](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1922-L1934): Positive Native/GDScript PASS, controlled negative DRAW_COVERAGE_INCOMPLETE / expected exit2, restored оба backend 300/300 ticks/samples, complete1, exit0. Raw wrapper BLOCKED_OR_FAILED (driver_info NVIDIA 32.0.16.1088 → 32.0.16.2147); Developer disposition PASS_WITH_ENVIRONMENT_VARIANCE. [RH-A-003](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md) подтвердил functional PASS WITH RISKS, strict comparator not satisfied; DEC-016: функциональная достаточность принята только для exact frozen 02.4x; restored-only и six-run только ради variance не назначать; применимость к новому кандидату оценивает QA по правилу 8. Не same-driver Performance. RES-019 exact bytes/CRC/sums подтверждены; блокер отсутствия binary снят, QA BLOCKED не снят.
- TI1 §64: run TI1-20261207-204409-86519fa5, PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY (8 single RAMP windows, 1000 enemies, 300 ticks, raw/count reconciliation); no trusted identity/independent live observation, no broad/multi-window/Release/Performance/60 FPS claim. [RH-A-003](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md) независимо подтвердил raw reconciliation (2400 tick-frame, 14663 all-frame, 26988 profiling readings), 23/23 stock и 10/10 offline negative/restored checks; R14/R15 не закрыты. Freeze TI1/02.4x без конкретного дефекта/одобренного scope. Не повторять весь 185/185, Full, Extended, 5-minute Endurance или Performance без path-specific причины; необходимую проверку определяет QA.
- Исторический 02.4h: RES-014 5-minute PASS_HIGH_DENSITY_ENDURANCE_ONLY, 4×30 complete windows, 600–601 ticks/window, exact 1000 alive, zero violations; independent EVIDENCE-001/002 PASS WITH RISKS, Windows 11 build 22631, DEBUG, offline 70/70. Не natural-spawner, Release, Performance, same_backend/strict_cross_backend/known_baseline_exact (NOT RUN в RES-014), не full-scope acceptance.
- Исторические 02.4h Extended/Full RES-023: PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY / FAIL_STRICT. RH-A-001 independently replayed fresh Extended/Full и historical RES-014/02.4h evidence; tested mismatch — исторический DEBT-QA-003. Точные 02.4e Extended/Full не replayed. Сохранить FAIL_STRICT. [QA STATE §§19–21](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/qa/QA_STATE.md), [RESOURCE_INDEX](RESOURCE_INDEX.md). Старые версии не launch instructions.

## DEC-016 — решение руководителя 08.12.2026 (22:37 +03:00)

Основание: [RH-A-003 §§5–6](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md), [исходный TASKS v3.17](https://github.com/Vskurilov/goblin-survivors/blob/d40f1bfb54eddc74845f638f12e6956c21127bbf/coordination/TASKS.md). Утверждены только четыре пункта:

1. S09.6 — функциональная достаточность exact frozen 02.4x с документированной NVIDIA driver variance (32.0.16.1088 → 32.0.16.2147). Риск: отсутствует строгое совпадение среды между фазами; не использовать как same-environment или Performance PASS. RH-A-003 BLOCKED, raw BLOCKED_OR_FAILED и Developer PASS_WITH_ENVIRONMENT_VARIANCE не переписывать. Новая версия кандидата требует оценки применимости по правилу 8.
2. R14 — подготовить producer-backed контракт телеметрии и план исправления (counts, denominators, applicability, window coverage); R14 PARTIAL. TI1 — проверенный диагностический single-window RAMP overlay, не замена основного Runner.
3. R15 — подготовить проверяемый versioned trace contract и план исправления без ослабления byte-exact strict comparator; R15 PARTIAL. Не реконструировать binary digest из lossy text и не скрывать DEBT-QA-003 / FAIL_STRICT. Ни реализация, ни defer не утверждены.
4. Performance — согласовано направление отдельного обязательного post-QA gate до gameplay; подготовить точное уточнение критериев для утверждения руководителем. Предлагаемая граница: QA-C8.1b-FINAL проверяет функциональность Runner, проверяемость данных, строгие сравнения и все остальные действующие применимые контракты; QA-C8.1b-PERF остаётся BLOCKED до R14/S08 и согласованной сопоставимой методики, затем независимые измерения в обязательном PERF-PRE-GAMEPLAY-001 после C8.1b и согласованных bugfix. Не требовать общего Performance PASS внутри функционального QA только после отдельного утверждения этой редакции. Не считать перенос PASS, не переносить проверку корректности измерительного инструмента, не открывать gameplay до решения руководителя/необходимых оптимизаций/BACKUP-001. Точные пороги, режимы, Release/natural-spawner и порядок проверки подлежат согласованию; DEC-013 остальные условия сохранены.

DEV-C8.1b-RH-A-R14R15-PLAN: только проектирование, точные контракты/альтернативы, QA критерии и план минимального исправления; Developer не изменяет Runner, game patch, TI1 overlay или код. QA review отдельно; реализация, новые runtime и интеграция требуют следующего согласования. Исторические verdict, gate statuses, R05/RH-B, 02.4e substitution, Release/natural-spawner, ADM-016/017 и архивные статусы не изменены.

## DEC-013 — действующий scope и критерии

Решение руководителя 03.12.2026: вариант B, отдельный debug-кандидат/patch/handoff и внешний A/B harness; DEC-012 завершена согласованием. [Исходное решение](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L181-L204), [Developer STATE 83110e4](https://github.com/Vskurilov/goblin-survivors/blob/83110e46078d6455077baad88d6799adf909c6ab/plans/DEVELOPER_STATE.md).

### Согласованный scope C8.1b

- Изолированная конфигурация debug stress-сцены и актуализированный внешний A/B harness, Windows runner с fail-closed проверками, строгий comparator.
- Historical — фиксированный исторический пул; Current — фактический Spawner.enemy_pool; Custom — произвольный тестовый пул. Настройка через Inspector и CLI; без фиксированного ограничения количества типов (в частности, без лимита в шесть); фиксировать настроенный пул, веса/порядок и фактическое участие.
- Interactive — поддерживаемые изменения параметров в эксперименте; не обещать горячую смену backend/seed без безопасной переинициализации. Benchmark — неизменяемый snapshot условий; вмешательство аннулирует сопоставимость.
- Воспроизводимые функциональные проверки, строгие сравнения, CSV/traces, подтверждение backend и контроль чувствительности positive/negative/restored; полная матрица A/B для затронутых общих/нативных контрактов, без ослабления утверждённых assertions. Функциональные fixed-FPS/headless сравнения не подменяют GUI performance.
- Non-scope: производственная Main.tscn, gameplay, C++, Debug/Release DLL и игровые ресурсы остаются неизменными; сохранить GDScript fallback, игровые контракты, формулы, RNG, порядок событий/сигналов и Inspector/resources. Изменения разрешены в согласованной тестовой инфраструктуре, не в production. QA-003 / DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a остаются отдельными задачами, не закрываются автоматически. Строгий cross-backend parity FAIL по QA-003 не скрывать, не фильтровать и не выдавать за PASS.

**Передача:** эталонный patch/handoff с base/candidate identity, diff/списком файлов, шагами применения и отката, тестами, фактическими доказательствами, SHA-256 артефактов и проверкой неизменности DLL/production. Разработчик готовит отдельно, не пушит игровые изменения; независимый QA кандидата → решение руководителя → интеграция руководителем → diff и необходимые регрессии → окончательная приёмка. При изменении кандидата QA определяет повторные проверки. Архивирование отдельно по действующему протоколу.

### Обязательная контрольная точка PERF-PRE-GAMEPLAY-001

Уточнение DEC-001: после внедрения и приёмки C8.1b и исправления багов отдельными согласованными задачами, но **до начала разработки геймплея**, пересмотреть исторический план предыдущего разработчика по углублённой оптимизации (RES-001 и последующие C8.1/C8.2 материалы), сверить с фактическим кодом и актуальными CSV. Объём исправлений багов не расширяется автоматически; оставшиеся риски/долги учитываются отдельно и требуют явного решения руководителя, если влияют на переход.

- Сопоставимые RAMP 1000/2000/3000, representative mixed, synthetic projectile stress отдельно от обычного arrows=0, mass death и другие необходимые измерения. Решающие замеры на ПК руководителя. Фиксировать SHA, Godot/сборку, платформу, native/fallback, сцены/ресурсы и их хеши, seed, фактическое число врагов и снарядов, режим, profiling on/off, повторяемость и raw CSV.
- Анализировать mean/P99/max, долю кадров выше 16,67 мс, скорость симуляции, разбивку _act/core/separation/Shots/render, пики смертей, актуальные bottlenecks и необходимый запас для будущих механик. Не выводить стабильные 60 FPS из среднего и не считать старые измерения актуальными.
- Результат: проверенная методика и доказательства, сопоставимые измерения, обоснованный целевой запас, ранжированные варианты с прогнозом отдельно от фактов, рисками, контрактами и тестами; решение руководителя о том, какие оптимизации необходимы до gameplay или почему текущего запаса достаточно. Любая необходимая оптимизация — отдельный согласованный срез с проверкой; необходимые работы выполнить до начала разработки gameplay.
- C8.2 остаётся отложенным и не запускается автоматически. PERF-001 после новых механик остаётся отдельной задачей; не заменяет эту контрольную точку. DESIGN-002 ожидает выполнения новых зависимостей.

## Подробности архивных и резервных задач

### ARC-C8.1b-DEV-001

REV-02; RES-019/026, existing originals, previous REV-01 retained; coordinator content/metadata + earlier exact-byte and RH-A-003 checks. Registration in RESOURCE_INDEX v3.3, full readback after publication. Не technical PASS.

### ARC-C8.1A-QA-001

11 файлов зарегистрированы в RESOURCE_INDEX; baseline raw CSV и reproducibility kit/scripts отсутствуют. Точные оригиналы либо документированное owner-approved ограничение; verdict не менять.

### ARC-C8.1b-TI1-DEV-001

REV-01 RES-020/021, 2 original ZIPs, 6400303 B; coordinator assigned ID after collision check, no upload. RESOURCE_INDEX v3.3; targeted QA PASS only.

### ARC-C8.1b-RH-A-003-QA-001

REV-01 RH-A-003 §7; RES-025 15742 B reproduction ZIP, metadata SHA match and QA exact CRC/sums evidence; no fresh coordinator bytes rehash. Technical verdict BLOCKED.

### BACKUP-001

DOC-001; полный snapshot, Git bundle/репозиторий и ресурсы, hashes, проверка восстановления, BACKUP_LOG. Full/Incremental пусты по инвентаризации 08.12; RES-001 не полноценный restore.

Точные hashes/Run ID — [RESOURCE_INDEX](RESOURCE_INDEX.md), [BACKUP_LOG](BACKUP_LOG.md). RES-019—021 raw bytes, recursive CRC и sums PASS: [исходный checkpoint](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L258-L268). ARCHIVE PENDING, owner readiness, coordinator verification и итоговый статус различать. Закрытие archive action при принятом руководителем PARTIAL/BLOCKED не делает архив PASS. Отсутствующие исторические материалы 02.4d/02.4h smoke отслеживаются по RESOURCE_INDEX: владелец подтверждает необходимость сохранения. Коррекция RES-009 завершена; историческая запись сохранена. Не повторять upload существующих файлов.

## Подробности административных задач

### ADM-001

GitHub/архив сверены частично; сопоставить остаточные исторические эталоны/отчёты и решения по новым срезам, не повторять подтверждённые сверки.

### ADM-002

Исторический C8 (замеры C5) отделить от C8.1/2; дальнейшая сверка в PERF-PRE-GAMEPLAY-001, не отдельный профиль.

### ADM-003

Исторический game_design_core.md v0.7, ссылки v14/v1.9/v1.10; после ADM-015 дизайнер проверяет актуальность, согласует изменения, сохраняет историю.

### ADM-004

Исторический game_design_run_arc.md не текущий roadmap; после ADM-015 оформить ссылки без смены дизайна.

### ADM-005

Основные регламенты больше не привязаны к Claude; сверить старые профильные инструкции, сохранить инженерные требования.

### ADM-007

Нет .git в историческом ZIP; выполнение в BACKUP-001, не отдельный backup.

### ADM-008

README сверить в DOC-001; exports — исторические снимки.

### ADM-009

Два нечитаемых имени README в ZIP; будущие служебные имена латиницей, сохранить оригиналы.

### ADM-014

PROJECT_ENTRYPOINT v2.6 (08.12), [RES-010](RESOURCE_INDEX.md), [SY-07 commit](https://github.com/Vskurilov/goblin-survivors/commit/8cdbd7fbbe19c49005fe55e5f4fb5af4e8832481); 08.12 руководитель заменил Project Files; доступная копия проверена координатором, 16579 B, Git blob `dbd7072b5de1f9550061c514b816066a79478169`, SHA-256 `fbedc4d3d994a33e5f0d1cf958acd8e63a1b40a14341bac1ab10375410c3f237` — PASS. Новые эксплуатационные CT NOT RUN (ADM-017).

### ADM-015

DEC-015 только четыре пункта: design/, запись design/, 05_DESIGN, continuity/archives. Owner commit только design/DESIGNER_STATE.md, два чистых чата, CT-01—09, negative test, archive PASS или подтверждённый NO ARCHIVE ARTIFACTS, coordinator HEAD/game SHA/diff/readback/metadata и решение руководителя. [CT §11](CONTINUITY_ACCEPTANCE_TEST.md). GDD/roadmap/баланс/DESIGN-001/002/DEC-013 не менять.

### ADM-016

Руководитель явно принял ADM-016 и SYNC-01, подтвердил замену Project Files. Основная ревизия 12/12, 125 утверждённых пунктов; SY-01—09 PASS в документационном scope. [SYNC-01 diff](https://github.com/Vskurilov/goblin-survivors/compare/07cdf5dd6f29eee5d88e37feace135a6f9013b0b...2bd923927edeae788f638eae0a2bafbe2ebfd2a6): 7 ahead/0 behind, только 7 coordination files, commit/blob/readback и 143 относительных пути PASS, DEV_LOG history preserved, 26 RES IDs сохранены. Зеркало v2.6 проверено байт-в-байт (ADM-014). [Предыдущая регистрация v3.15](https://github.com/Vskurilov/goblin-survivors/blob/2bd923927edeae788f638eae0a2bafbe2ebfd2a6/coordination/TASKS.md); решения и evidence в DEV_LOG. ADM-017 и ADM-015 остаются открыты; новые CT/round-trip NOT RUN. RES-024 exact final availability UNKNOWN, RH-A-002 archive action pending. Технические verdict/gates/критерии неизменны.

### ADM-017

Расширенная Documentation & Context Optimization; CO-01—30 утверждены, A и B.1—B.3 опубликованы/проверены (B.3 112db9c). C.1–C.3: владельцы опубликовали [семь коммитов, восемь файлов](https://github.com/Vskurilov/goblin-survivors/compare/112db9cf6e2d8112bd9c220c9d735e29a4ab7c15...82cfdc5b922af684f90c844e765b584920e3b387), координатор сверил commit chain, blob/readback, разрешённые пути и ключевые требования. Developer 51078→30958 (+958 к верхнему ориентиру), QA_STATE 40876→24995, весь QA-профиль 56464→49457, дизайнерские инструкции 6292→10990 (+74,7%). C.4: собственный STATE 18671→9870 символов, предыдущий текст закреплён. Документарная проверка публикации PASS, C.1/C.3 PASS WITH RISKS по объёмам; C.2 ключевые критерии сохранены, обязательный остаток D — согласовать условность обновления README в QA_RULES/REPORT_TEMPLATE по решению о крупных этапах, RT-01—09 предложения QA, проверить дублирование (прогноз QA 116697, выше 110 тыс.). DESIGNER_STATE 404, ADM-015 отдельно. Полная проверка всех ссылок не завершена; 49 проверенных внутренних якорей PASS. C.1—C.4 NO ARCHIVE ARTIFACTS в документарном scope (owner обоснования, Markdown в GitHub; без новых внешних raw/binary), регистрация RESOURCE_INDEX/DEV_LOG. D.1—D.4: 4 STATE-шаблона, EMERGENCY_HANDOFF_TEMPLATE, MILESTONE_ARCHIVE_MANIFEST_TEMPLATE и CONTINUITY_EXAMPLES обновлены; CT-промпты §§4–5 уже унифицированы в B.3, критерии CT не менялись. D.5—D.6: по прямому поручению руководителя «Сделай за qa изменения» выполнена делегированная редактура пяти qa-документов, не независимый QA verdict. [Коммит](https://github.com/Vskurilov/goblin-survivors/commit/e98cb4eb40a7a1c04354d212e47eea7d90a44c33), parent 78661e9; 5/5 blobs/readback PASS, scope только QA_RULES, README, TEST_PLAN, REGRESSION, REPORT_TEMPLATE. RT-01—09 реализованы; README только крупные принятые этапы и финальные Release-проверки, промежуточные отчёты в reports/ и QA_STATE. Четыре инструкции 24462→17013 символов, QA_STATE 24995 неизменён, профиль 42008; прогноз общего ядра 67240 даёт 109248 (цель ≤110000). REPORT_TEMPLATE 2546→5439, вне обычного обязательного чтения после активации. Таблица verdict, семь уровней, REG-001—012, раздел производительности и две итоговые строки README сохранены дословно. QA_STATE, исторические QA-отчёты и технические критерии неизменны. D.7: документарная проверка D.1—D.6 завершена (PASS в проверенном scope), [совокупный diff](https://github.com/Vskurilov/goblin-survivors/compare/409d9674048d8c952164078eeabcfc8b2d7b1c61...6e4bd307a9471f77ae16e6b6a08e08657027b66d): 3 коммита, 15 согласованных Markdown-файлов, без изменения игрового кода, QA_STATE/отчётов, общих критериев и Drive. Все шесть шаблонов сохраняют 58 исходных основных разделов (41 в STATE, 10 emergency, 7 manifest); CT-01—09 дословно, RT-01—09, 4 verdict rows, 7 TEST_PLAN levels, REG-001—012, 2 итоговые README rows сохранены. 26 уникальных Markdown-целей ссылок QA-пакета доступны на проверенных SHA (12 исторических/отчётных перепроверены отдельно, включая DEC-016 L1044–1055); не полный аудит всех внешних ссылок/байтов проекта. Границы индексов 94/51/44/68 проверены. Уточнённый прогноз ядра 67253 при ENTRYPOINT 4000; QA 109261, Developer 98211, координатор около 77 тыс., Designer 88243 с условным STATE 10000. Прежние прогнозы 67240/109248 отличались на 13 символов из-за роста индексов. D.5—D.6 выполнены координатором по прямому поручению, не независимый QA verdict. NO ARCHIVE ARTIFACTS для D: только GitHub Markdown, внешние уникальные материалы не создавались. D COMPLETED (documentary). E.1: подготовлена каноническая редакция PROJECT_ENTRYPOINT 3.0 по CO-01/09 и правилу 29: 11089→4623 символа, 7069 bytes UTF-8 LF, blob `4516f1f3f9c2ad6a177357f01b00dc2b4d38f03d`, SHA-256 `43dda703bd8f6ea4594ddb8d169fa627543c2633e648a506d809f96e621885d6` точной копии. Предыдущая v2.6 доступна на [исходном SHA](https://github.com/Vskurilov/goblin-survivors/blob/2254fd8393803f7df33031307b591430d8ddae0e/coordination/PROJECT_ENTRYPOINT.md), blob dbd7072b5de1f9550061c514b816066a79478169. Удалены динамические статусы, оставлены видение/пять столпов, уровни A/B/C/D, ролевые права, BOOTSTRAP/report, триггеры процедур и переходный режим. Прогноз обязательного ядра 67872, QA 109880, Developer 98830, Designer 88862 с условным STATE 10000 (без материалов задачи). E.2: руководитель сообщил «готово» после ручной замены зеркала. Координатор проверил актуальный Project Files: PROJECT_ENTRYPOINT.md с source_kind=project присутствует, старый PROJECT_ENTRYPOINT.txt в актуальном списке отсутствует; локально предоставленная копия проекта и подготовленный файл идентичны по 7069 bytes, 4623 символам, SHA-256 43dda703bd8f6ea4594ddb8d169fa627543c2633e648a506d809f96e621885d6 и Git blob 4516f1f3f9c2ad6a177357f01b00dc2b4d38f03d, совпадающему с каноном на HEAD 56ef302b2577a2e0fddd469b6b41e93f1aab433c. Mirror verification PASS. E.1/E.2 документарно выполнены. Четыре индексные границы 94/51/44/68 проверены. До отдельного решения руководителя режим оставался неактивным (исторический результат E.2). NO ARCHIVE ARTIFACTS для E: GitHub Markdown и идентичное зеркало, не новый внешний оригинал. 09.12.2026 — руководитель явно утвердил активацию ADM-017: «Утверждаю активацию нового режима BOOTSTRAP A/B/C/D и порядка архивной регистрации ADM-017. Зарегистрируй решение и переходи к этапу F.» Предусловия A—E выполнены документарно, канон PROJECT_ENTRYPOINT v3.0 и фактическое зеркало проверены в [E.2](https://github.com/Vskurilov/goblin-survivors/commit/3d2937ddd0b2d66f38361419d51045365c1d2279), blob 4516f1f3f9c2ad6a177357f01b00dc2b4d38f03d. С публикации данного решения режим A/B/C/D и порядок архивной регистрации MILESTONE_ARCHIVE_PROTOCOL v1.4 §6 активны. Обязательные применимые контракты, evidence, профиль и полные ситуационные процедуры сохраняются. F — эксплуатационные CT-01—09 для четырёх ролей по CONTINUITY_ACCEPTANCE_TEST v1.6 §§3–10, по два чистых чата каждой роли, без переноса готовых ответов; только собственный STATE в испытательном коммите. На момент активации все новые CT NOT RUN, F IN PROGRESS (подготовка). ADM-015 оценивается отдельно по §11; DESIGNER_STATE создаёт только владелец, READY не присвоен. Возможность переиспользования evidence ADM-015 лишь при сопоставимости и раздельной оценке. G — явная приёмка руководителем после проверок. ADM-017 IN PROGRESS; ADM-016 закрыта; технические критерии, DEC-016, игровые статусы и архивные verdict неизменны. F, координатор (09.12.2026): CT-01—09 PASS в применимом scope, continuity PASS WITH RISKS; отдельная приёмка руководителем на G. Два чистых чата. [Финальный STATE](https://github.com/Vskurilov/goblin-survivors/blob/6d89818d863bd26020d141ead5b42b3e416c1f13/coordination/COORDINATOR_STATE.md), blob 0318085972c8462cac232f44adaadd0c40d109d8; [три checkpoint-коммита](https://github.com/Vskurilov/goblin-survivors/compare/a7aa68713c8a1d51d3d608aabda7b9256cf509ee...6d89818d863bd26020d141ead5b42b3e416c1f13) только COORDINATOR_STATE. По дополнению второго чата восстановление CT-07/09 выполнено, повторных записей/загрузок 0. NO ARCHIVE ARTIFACTS для роли подтверждено и зарегистрировано в RESOURCE_INDEX. STATE 9909→14257 (+43,9%), превышение ориентира 8–10 тыс., не жёсткий критерий; испытательный снимок закреплён, рабочий STATE сокращён после теста. Отчёты обоих чатов (второе дополнение в извлечённом виде) и независимая проверка GitHub; полный журнал инструментов недоступен. Реальный сбой, новый runtime/rehash и полный Drive inventory NOT RUN. F: 1/4 ролей, 2/8 чистых чатов; Developer/QA/Designer NOT RUN. Далее Developer, CT §§3–10; ADM-015 отдельно, G pending. ADM-018 не создавать.

### DOC-001

TASKS/DEV_LOG/QA index уже обновлялись. Корневой README отсутствует на проверенном HEAD; подготовить сводку и сверить техдокументы/экспортные исторические снимки. Публикация вне coordination/ и собственного STATE — отдельное разрешение руководителя; QA-отчёты не переписывать.

## Дефекты и риски — ссылочные записи

Не параллельные задачи исполнения. Severity прежних findings сохранена. [Исходная матрица](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L70-L83), [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md).

| ID | Серьёзность / приоритет | Статус | Основная задача / граница |
|---|---|---|---|
| QA-001 | High | CLOSED 02.12 | DEV-C8.1a; совпадающие тела и separation исправлены на bbe494e; без нового воспроизведения не переоткрывать |
| QA-002 | High | CLOSED 02.12 | DEV-C8.1a; lifecycle/invalidation подтверждены; без нового воспроизведения не переоткрывать |
| QA-003 | Medium, accepted debt | OPEN / strict FAIL | DEBT-QA-003 |
| QA-010 | Medium | OPEN | PERF-C8.1a |
| QA-012 | Medium | OPEN | QA-NATIVE-001; четыре bridge/GDScript mutations не native rebuild |
| F-06 / handoff §7 | Medium | OPEN | QA-LIFECYCLE-001 |
| F-07 / handoff §7 | Medium | Release проверен/принят 03.12 с рисками | QA-RELEASE-001; исторический NOT RUN финального аудита 02.12 сохранён; не распространять на C8.1b Release |
| F-08 / QA-C8.1AB | Medium | Историческое отсутствие handoff superseded; full QA OPEN | DEV-C8.1b / QA-C8.1b-FINAL |
| RISK-001 | P1 | Требует решения назначения, не доказанный дефект | QA + руководитель; [Main.tscn](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/scenes/Main.tscn#L54-L69): enemy_pool содержит только goblin, max_health=9999999999999.0. Перед gameplay согласовать тестовую/игровую конфигурацию; изменения отдельным scope. |
| RISK-002 | P2 | Историческое наблюдение | C5 при 3000: mean 14,44 мс, p99 32,21 мс; проверить в PERF-PRE-GAMEPLAY-001 и далее PERF-001 при необходимости, не выводить стабильные 60 FPS. |


## Завершённые проверки и архивные действия

Исторические результаты; не повторять автоматически. Блокирующие результаты сохраняются, связанные активные задачи выше.

| ID | Тип / приоритет | Задача / owner | Статус |
|---|---|---|---|
| [QA-C8.1b-RH-A-002](#qa-c81b-rh-a-002) | QA / P1* | Независимый аудит 02.4x; QA | **BLOCKED / RH-A OPEN** |
| [QA-C8.1b-RH-A-003](#qa-c81b-rh-a-003) | QA / P1* | Независимый follow-up RES-019—021; QA | **DONE — BLOCKED / RH-A OPEN** |

| ID | Приоритет / owner | Статус |
|---|---|---|
| [ARC-C8.1b-DEV-001](#arc-c81b-dev-001) | P1 / Developer, координатор | ARCHIVE PASS |
| [ARC-C8.1b-TI1-DEV-001 (TI1 archive action)](#arc-c81b-ti1-dev-001) | P1* / Developer, координатор | ARCHIVE PASS |
| [ARC-C8.1b-RH-A-003-QA-001](#arc-c81b-rh-a-003-qa-001) | QA / coordinator | ARCHIVE PASS |
| [ADM-016](#adm-016) | P1* / координатор; владельцы своих STATE | **CLOSED / ACCEPTED — PASS (08.12.2026)** |

## Закрытые и исторические задачи

Краткий индекс; полные исходные записи — [TASKS v3.12](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L17-L36), [DEV_LOG](DEV_LOG.md). Завершённый аудит не означает PASS продукта.

| ID | Приоритет / owner | Итог / ссылка |
|---|---|---|
| ADM-000 | P1 / координатор | CLOSED, организационный комплект cd64690 |
| ADM-006 | P2 / координатор + QA | CLOSED 02.12, QA-площадка и первый опубликованный финальный отчёт |
| ADM-010 | P1 / координатор + Developer + QA | CLOSED 02.12, CT-01—08, три role STATE/round-trip/negative tests PASS, commit/diff; исторический объём |
| ADM-011 | P2 / координатор + QA + Developer | CLOSED 02.12 PASS, оба STATE checkpoints; [QA commit](https://github.com/Vskurilov/goblin-survivors/commit/194a04f9d9a0f5947a067328114b635cc3d8f368), [Developer commit](https://github.com/Vskurilov/goblin-survivors/commit/16561080b4454ce3364317bcba442cca62ef503f) |
| ADM-012 | P2 / координатор + Developer + QA | CLOSED 02.12, DEC-011, первый archive PASS 03.12 |
| ADM-013 | P2 / координатор + Developer + QA | CLOSED 04.12 PASS WITH RISKS, CT-09, три round-trip; incident details NOT CAPTURED, Windows checkout не перепроверен; не переоткрывать |
| DEV-C8.1 | P1 / Developer | Интегрирован e832a45; историческая сверка эталона/CSV/QA/решения — ADM-001, приёмку не выдумывать |
| DEV-C8.1a | P1 / Developer + руководитель | CLOSED / ACCEPTED 02.12, DEC-010, bbe494e, QA PASS WITH RISKS |
| DEV-C8.1a-PUB | P1 / Developer + руководитель | CLOSED 02.12, 10 файлов, DLL SHA, опубликованный bbe494e |
| QA-C8.1AB | P1 / QA | Исторический зонтичный ID; [001](../qa/reports/C8.1/QA-C8.1AB-001.md), [002](../qa/reports/C8.1/QA-C8.1AB-002.md); не отдельная активная задача. C8.1a-FINAL закрыт, C8.1b-FINAL открыт |
| QA-C8.1a-FINAL | P1 / QA | CLOSED 02.12 PASS WITH RISKS на bbe494e; [отчёт](../qa/reports/C8.1/QA-C8.1a-FINAL.md) |
| QA-DOC-C8.1a-FINAL | P2 / QA | CLOSED 02.12, отчёт и индекс a32db8975df3b181dc5d59d36eb39c84db33a200 |
| QA-RELEASE-001 | P2 / Developer + руководитель + QA | CLOSED / ACCEPTED 03.12 PASS WITH RISKS на bbe494e, [QA-RELEASE-001-002](../qa/reports/RELEASE/QA-RELEASE-001-002.md); same-backend 6/6 PASS, Release lifecycle sensitivity; strict cross-backend FAIL / QA-003 сохраняется |
| ARC-QA-RELEASE-001-QA-001 | P1 / QA + координатор | ARCHIVE PASS, corrected ARCHIVE-FIX-01, rev02; hashes и internal verification — RESOURCE_INDEX; история сохранена |
| QA-C8.1b-EVIDENCE-001 | P1 / QA | CLOSED 05.12 PASS WITH RISKS — RES-014 only; [отчёт](../qa/reports/C8.1/QA-C8.1b-EVIDENCE-001.md); OS исправлена 002 |
| QA-C8.1b-EVIDENCE-002 | P1 / QA | CLOSED 05.12 PASS WITH RISKS — RES-014 only; [отчёт](../qa/reports/C8.1/QA-C8.1b-EVIDENCE-002.md); Windows 11 build 22631, QA не перезапускала Godot |
| QA-C8.1b-RUNNER-AUDIT-001 | P1* / QA | Аудит завершён — FAIL, 02.4h; [отчёт](../qa/reports/C8.1/QA-C8.1b-RUNNER-AUDIT-001.md); 18 контрпримеров, 9 static замечаний, не новый gameplay FAIL |
| QA-C8.1b-RH-A-001 | P1* / QA | Аудит завершён — FAIL, 02.4i; [отчёт](../qa/reports/C8.1/QA-C8.1b-RH-A-001.md); не переписывать |

Исторические срезы по документации 25.10: C1/C2/C3/C7/C4, Native Core, C5, исходный C8 (замеры C5); C6 исключён. Не новая проверка. Полные основания — [предыдущая редакция](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L85-L103), DEV_LOG.

## Исторические решения и контрольные точки — постоянные ссылки

Подробные архивные записи удалены только из актуального текста TASKS. Полный предыдущий blob `5ff17638f2b4642abdb9ad1493edad6b3a70f521` доступен на фиксированном Git commit. Не читать историю Runner при обычном BOOTSTRAP; открывать по конкретной необходимости. При ссылке из другого документа на прежний раздел TASKS использовать точный исторический URL.

| Источник | Постоянная ссылка |
|---|---|
| Первоначальные передачи ролей, ADM-010/013, DEC-011/012 | [v3.12 L50–69](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L50-L69), [L109–180](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L109-L180), [L208–223](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L208-L223) |
| DEC-010, C8.1a, DLL SHA и приёмка | [v3.12 L85–99](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L85-L99) |
| DEC-013 scope / pre-gameplay критерии | [v3.12 L181–204](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L181-L204) |
| История Release acceptance и FIX-01 | [v3.12 L136–166](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L136-L166) |
| Runner 02.4f, aggregate tick guard, raw evidence, метрики, dirty paths | [v3.12 L225–237](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L225-L237) |
| Runner 02.4g/h, report assembly и smoke | [v3.12 L240–247](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L240-L247) |
| Runner 02.4h 5-minute Endurance | [v3.12 L249–256](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L249-L256) |
| S09.6/TI1 exact Drive readback, hashes и архивные статусы | [v3.12 L258–268](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/coordination/TASKS.md#L258-L268) |
| История Developer и независимого QA на исходном HEAD | [Developer STATE](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/plans/DEVELOPER_STATE.md), [QA STATE](https://github.com/Vskurilov/goblin-survivors/blob/235fa92be19693b5dd27ef25741703b294a326a9/qa/QA_STATE.md), [QA reports](../qa/README.md), [ресурсы](RESOURCE_INDEX.md) |

## Правила обновления

Координатор ведёт один ID на задачу: тип, owner, priority, scope/non-scope, status, зависимости/блокер, проверяемые критерии, evidence и следующий шаг. Не дублировать историю из STATE/DEV_LOG/QA/RESOURCE_INDEX; при закрытии фиксировать дату, решение, точный SHA и доказательства. Состояние роли не заменяет QA verdict/owner acceptance. Изменение критериев, приоритета, scope, defer или замена evidence требуют согласованного решения; сохранять FAIL и риски. Владелец обновляет свои документы, руководитель интегрирует. Безопасная запись по PROJECT_RULES rule 16: fresh HEAD, исходный текст, scope/diff, commit/diff/readback. При прерывании сверять фактическую операцию по CONTINUITY_PROTOCOL §13.4. Ссылки на старые разделы переносить на фиксированный Git SHA при ревизии зависимых документов; не удалять оригинальные артефакты.

**Редакция 3.13 (08.12.2026):** утверждены TS-01—TS-12. Реестр сокращён; история сохранена в точной версии Git, старые Runner checkpoint-блоки заменены указателем. Приоритеты новых задач предложены; QA-C8.1b-RH-A-003 — предварительный ID, TI1 ARC ID не выдуман. TS-06/07 только подготовка отдельных решений, без отмены QA критериев. DEC-001/010–015, исторические QA/архивные итоги и действующий технический scope сохранены. Новые runtime/QA тесты, локальный checkout и повторный Drive rehash — NOT RUN. Запись об утверждении — при отдельной ревизии DEV_LOG.

