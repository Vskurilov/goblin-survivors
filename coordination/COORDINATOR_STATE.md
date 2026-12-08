# COORDINATOR_STATE — рабочее состояние координатора

**Checkpoint:** 08.12.2026 — ADM-017 B.3, CO-01—30 утверждены; DEC-016 сохраняется.
**Владелец:** координатор; собственный STATE — `coordination/COORDINATOR_STATE.md`.
**Pre-write main HEAD:** `cbe9a74eb50d6d6ca7c9587f8d0591bf9a022cad`.
**Game/base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. External 02.4x/TI1 candidates NOT INTEGRATED; no fresh local checkout or runtime verification.
**Предыдущий blob:** `d7f07298696a720977b819e617f86493994fee3b` — [предыдущий STATE](https://github.com/Vskurilov/goblin-survivors/blob/cbe9a74eb50d6d6ca7c9587f8d0591bf9a022cad/coordination/COORDINATOR_STATE.md); [полная историческая редакция до CS](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md), blob `b3d6a840b6a244e4a7c1f1174534e0882bb702e2`.
Фактические commit/blob нового STATE сообщаются после публикации. Локальный checkout руководителя не перепроверялся.

## 1. Текущая позиция

ADM-016 CLOSED / ACCEPTED — PASS 08.12.2026: 12/12 основных документов, SY-01—09 PASS в документационном scope; руководитель подтвердил замену зеркала и принял результат. Доступная копия PROJECT_ENTRYPOINT v2.6 проверена байт-в-байт (16579 B, Git blob `dbd7072b5de1f9550061c514b816066a79478169`, SHA-256 `fbedc4d3d994a33e5f0d1cf958acd8e63a1b40a14341bac1ab10375410c3f237`). ADM-017, ADM-015 открыты; новые CT/round-trip NOT RUN.

| Область | Фактический результат |
|---|---|
| C8.1a / QA-RELEASE-001 | Приняты руководителем 02/03.12, PASS WITH RISKS на game SHA bbe494e; не приёмка C8.1b |
| RES-014 / EVIDENCE-001/002 | Scoped independent PASS WITH RISKS: fixed-density DEBUG Endurance 02.4h; не Release, natural-spawner или Performance |
| RUNNER-AUDIT-001 / RH-A-001 | Исторические независимые FAIL для точных проверенных ревизий 02.4h/02.4i |
| RH-A Developer | Замороженный Runner 02.4x, S09.6 closeout; independent functional PASS WITH RISKS; DEC-016: owner accepted functional sufficiency for exact evidence only; strict environment not satisfied; raw wrapper BLOCKED_OR_FAILED при driver variance, Developer PASS_WITH_ENVIRONMENT_VARIANCE |
| TI1 | Отдельный debug overlay, Developer PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY; independent targeted reconciliation PASS, не Performance PASS |
| RH-A-003 | [DONE — BLOCKED / RH-A OPEN](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md); RES-019—021 exact-byte integrity PASS; R14/R15 PARTIAL; DEC-016 принят, план R14/R15 и точная Performance boundary pending; новый независимый Godot runtime NOT RUN |
| QA-C8.1b-FINAL / DEV-C8.1b | PARTIAL / PENDING / BLOCKED; OPEN / NOT ACCEPTED, интеграция NOT DONE; исторический Full FAIL_STRICT сохранён |

Точный candidate/patch/Runner/DLL identity и результаты — [Developer STATE](../plans/DEVELOPER_STATE.md) §§3–7, [QA STATE](../qa/QA_STATE.md) §§2–5, [RH-A-003 §§2–6](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md), исторический [RH-A-002 §9](../qa/reports/C8.1/QA-C8.1b-RH-A-002.md). Не смешивать административный HEAD, game/base, candidate и TI1.

## 2. Активные задачи и владельцы

Канонический реестр — [TASKS v3.18](TASKS.md), проверен на pre-write HEAD. Здесь только ближайшие зависимости, без новых приоритетов или критериев.

| ID | Owner | Статус / следующий результат |
|---|---|---|
| QA-C8.1b-RH-A-003 | QA | DONE — BLOCKED; historical verdict unchanged; DEC-016 accepted functional sufficiency S09.6, no automatic broad repeat |
| DEV-C8.1b-RH-A / ARC-C8.1b-DEV-001 / TI1 | Developer | Closeout с ограничениями; manifests зарегистрированы, ARCHIVE PASS; frozen 02.4x/TI1 не изменять до отдельного одобрения реализации |
| DEBT-RUNNER-R14/R15 | Developer + QA + руководитель | PARTIAL; QA targeted TI1 PASS; DEC-016 утверждает подготовку исправления, не defer |
| DEV-C8.1b-RH-A-R14R15-PLAN | Developer → QA → руководитель | AUTHORIZED — DESIGN ONLY / NOT RUN; два контракта, план, тест-матрица, проект границы Performance, независимое review, отдельное одобрение реализации |
| QA-C8.1b-FINAL / DEV-C8.1b | QA / Developer / руководитель | Полный QA по действующим критериям, затем отдельное решение об интеграции и приёмке |
| ADM-015 | Геймдизайнер + руководитель + координатор | IN PROGRESS; owner STATE/CT/round-trip NOT RUN; см. §5 |
| ADM-016 / ADM-014 | Координатор | ADM-016 CLOSED; ADM-014 постоянное сопровождение, зеркало PASS |
| ADM-017 | Координатор + владельцы документов | IN PROGRESS: B.1/B.2 проверены, B.3 протоколы; далее C после commit/diff/blob/readback. См. TASKS/DEV_LOG; CT NOT RUN |
| DOC-001 / BACKUP-001 | Координатор + Developer / руководитель | DOC частично выполнена; полный проверяемый бэкап перед gameplay, restore NOT RUN |

Остаток задач/приоритетов и критериев — TASKS. ADM-010/011/012 CLOSED; ADM-013 CLOSED 04.12 PASS WITH RISKS (координатор PASS; QA/Developer PASS WITH RISKS, три исторических round-trip). Не переоткрывать прежние CT без оснований; incident details NOT CAPTURED, Windows checkout не перепроверен. Новые эксплуатационные CT и round-trip NOT RUN.

## 3. Последняя завершённая контрольная точка

08.12: [Developer archive handoff](https://github.com/Vskurilov/goblin-survivors/commit/4ac8470b189284b672247cffaef359d01c081963), blob `f7043e1e2ab9e702c0b41eb3eda2ea40b1f70aad`, only STATE +20/-20. [QA RH-A-003 publication](https://github.com/Vskurilov/goblin-survivors/commit/d089529457fd631296b7dd44f91c8de1b8cdee13), report blob `c444e8c0bc34e779fb16c8df3c10633405e01df5`, STATE `360e3a477d6997615aceac09abd23680443628e9`, README `2545f478281f4a0e55b1c141e1c5213b2bc2bc84`; allowed paths/diff/blob/readback verified. Independent scoped QA result BLOCKED, no live runtime. Manifest content and Drive metadata checked; [RI v3.3](https://github.com/Vskurilov/goblin-survivors/commit/0c14e87d04fe8b2662af8257913f81b90a2c1fc6) and [TASKS v3.17](https://github.com/Vskurilov/goblin-survivors/commit/16b5fe9192d2b8b97241df376d6601b2b9042a40) registered. Prior ADM-016 acceptance and CS/DS/QS historical checkpoints preserved in [previous STATE](https://github.com/Vskurilov/goblin-survivors/blob/306868523cf7c17acdf97448df2e6ae520639a2a/coordination/COORDINATOR_STATE.md) and DEV_LOG; not reopened.

## 4. Последние решения руководителя

- DEC-001/013: вариант B C8.1b → согласованные bugfix → обязательный PERF-PRE-GAMEPLAY-001 → решение о запасе и необходимых оптимизациях → необходимые работы → gameplay. BACKUP-001 перед gameplay; C8.2 только по измерениям и отдельному одобрению; PERF-001 после новых механик. DESIGN-002 BLOCKED действующими gates.
- DEC-008/009: канонические источники и owner STATE; DEC-010: C8.1a принят; DEC-011: owner-based архивирование; DEC-012: подготовительная фаза завершена DEC-013. QA-RELEASE-001 отдельно принят 03.12.
- DEC-014: checkpoint/context guard, сохранение уникальных материалов сразу, ограниченные сессии, recovery после прерываний. DEC-015: только design/, запись геймдизайнера в design/, 05_DESIGN и continuity/archives; без миграции GDD, новых папок/статусов или смены roadmap/баланса.
- ADM-016: утверждены 12 ревизий и SYNC-01 (SY-01—09); DL-11 — индексный BOOTSTRAP после публикации согласованных общих документов. Более строгие профильные требования до owner-синхронизации сохраняются; TS-06/07 разрешают подготовку решений, не исключения. История — [DEV_LOG](DEV_LOG.md), scope — [TASKS](TASKS.md).

**DEC-016 (08.12, 22:37 +03:00):** руководитель принимает S09.6 functional sufficiency с documented variance (не strict PASS), утверждает подготовку контрактов и плана R14/R15 без ослабления strict comparator, согласует направление отдельного обязательного post-QA Performance gate до gameplay. [TASKS](TASKS.md), §DEC-016 — точные границы. Не запускать повтор S09.6 только ради variance; применимость evidence при новом кандидате оценивает QA по правилу 8. R14/R15 PARTIAL, не defer. Точную редакцию Performance и реализацию ещё утверждать; до этого прежний критерий QA-C8.1b-FINAL сохраняется.

**Ещё не решено:** точные контракты R14/R15 и план реализации, критерии/граница Performance, Release/natural-spawner scope, замена exact historical 02.4e Extended/Full, RH-B/R05. Остальные gates без изменений.

## 5. Межролевые зависимости

| От кого | Что ожидается | Кому / условие |
|---|---|---|
| QA | RH-A-003 выполнен/зарегистрирован; независимо review проект R14/R15 и Performance boundary, матрицу sensitivity/evidence | Руководителю: замечания и рекомендация; runtime только после отдельного согласования |
| Developer | S09.6 REV-02 / TI1 REV-01 зарегистрированы; подготовить DEV-C8.1b-RH-A-R14R15-PLAN, собственный STATE | QA + координатору; без реализации, freeze candidates; missing historical evidence — если доступно |
| Руководитель | DEC-016 принято; утвердить конкретные контракты/план и точную редакцию Performance; оставшиеся отдельные решения §4 | Ролям; затем только согласованные остаточные работы |
| Руководитель | Решение об интеграции после независимого QA, интеграция, diff/регрессии и окончательная приёмка | Координатору — регистрация, не принимать вместо владельца |
| Геймдизайнер | Собственный BOOTSTRAP/STATE и два чистых чата, CT-01—09, negative test, archive PASS или подтверждённый NO ARCHIVE ARTIFACTS | ADM-015: руководитель запускает по CT §4.3a/§5.4/§11; координатор проверяет, руководитель принимает. Не создавать STATE за роль |

Административная ревизия и технический follow-up независимы, если нет конкретной зависимости. Не требовать широкого повторного тестирования без основания QA.

## 6. Открытые риски и административные вопросы

- DEBT-QA-003 OPEN / strict FAIL; R05 deferred RH-B; R14/R15 и S03/S04/S05/S08 PARTIAL, Performance BLOCKED, Release нового кандидата NOT RUN. QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a OPEN. Точные критерии в TASKS/QA reports; не ослаблять strict assertions. RAMP 2000/3000 и исторический C5 — PERF-PRE-GAMEPLAY-001; Main.tscn test configuration (goblin, max_health) требует решения перед gameplay, не доказанный дефект; arrows=0 без соответствующих врагов не дефект.
- Архивные блокеры §9; отсутствие регистрации не доказывает отсутствие Drive-файла. BACKUP-001 не выполнен, RES-001 исторический ZIP не доказательство полного restore.
- Активные исторические ссылки TASKS/RESOURCE_INDEX синхронизированы; DEV_LOG correction RES-009 и карты опубликованы. QA_RULES/DESIGN_RULES, templates/examples, эксплуатационные CT — ADM-017. Не править документы других ролей или исторические отчёты.
- Новые runtime, Drive rehash, локальный checkout, эксплуатационные CT NOT RUN в этой ревизии. Точные сведения инцидента ограничения контекста NOT CAPTURED; точный context meter и гарантированный фоновый контроль недоступны.

## 7. Точный следующий шаг

**Административный пакет ADM-017:** после проверки публикации B.3 передать задания C владельцам (Developer STATE и применимые инструкции, QA STATE/QA_RULES/REGRESSION и профиль, DESIGN_RULES/README/owner STATE в рамках ADM-015); проверить их фактические изменения и самостоятельно сократить COORDINATOR_STATE. Затем D шаблоны, E входная инструкция/зеркало, F эксплуатационные CT, G приёмка. До полной согласованной синхронизации прежние объёмы чтения и регистрация. Техническая работа параллельно, Drive и чужие STATE не менять.

**Параллельное техническое действие (не блокируется ADM-017):** передать Developer DEV-C8.1b-RH-A-R14R15-PLAN по DEC-016 (контракты R14/R15 и минимальный план; без патча/изменения Runner), затем независимый QA review; координатор представляет руководителю точный scope и критерии на отдельное утверждение. Performance boundary проектируется параллельно, не считать действующий критерий отменённым. Не закрывать RH-A, QA-FINAL, C8.1b, Performance или ADM-017/015; не повторять широкий QA автоматически.

## 8. Ограничения полномочий

Координатор — coordination/ и собственный STATE; приёмка разрешает регистрацию в coordination/; дальнейшие действия только в согласованном scope. Developer — plans/DEVELOPER_STATE.md; QA — qa/; дизайнер — design/; художнику постоянная запись не делегирована. Руководитель интегрирует и принимает. Организационные разрешения не техническая ACL. Не менять чужие verdict/STATE, код/DLL, критерии, Drive permissions/ownership/retention; не удалять историю или артефакты. Сверять первичные доказательства, не считать handoff доказанным без readback. Rule 16, ROLES, CONTINUITY_PROTOCOL §13.4: fresh HEAD, разрешённый diff, post-write commit/diff/readback; при неопределённом результате проверить фактическую операцию до повторения.

## 9. Milestone archive checkpoint

| Пакет / ресурс | Статус / владелец и действие |
|---|---|
| ARC-QA-RELEASE-001-QA-001 | ARCHIVE PASS; ARCHIVE-FIX-01, rev02; прежний технический PASS WITH RISKS отдельно |
| ARC-C8.1b-DEV-001 | ARCHIVE PASS — REV-02, RES-019/026; предыдущая ревизия сохранена |
| ARC-C8.1b-TI1-DEV-001 | ARCHIVE PASS — TI1 REV-01 RES-020/021, отдельный ID, оригиналы переиспользованы |
| ARC-C8.1b-RH-A-003-QA-001 | ARCHIVE PASS — QA REV-01 в отчёте §7; RES-025 15742 B reproduction; metadata SHA-256 + QA CRC/sums, no fresh coordinator bytes rehash |
| ARC-C8.1A-QA-001 | PARTIAL; 11 файлов зарегистрированы, QA baseline raw CSV и reproducibility kit/scripts не доступны по ранее зафиксированному состоянию |
| RH-A-002 QA-run / Transfer ZIP | QA: оригинал QA-run и owner archive; Transfer — ownership и exact original availability UNKNOWN; см. QA STATE §9 (точные hashes), подтвердить до регистрации |
| RES-024 | Original 02.4i отличается от RH-A-001 final revision-fix; identity уточнена в RI v3.1 (сохраняется в v3.2), exact final availability UNKNOWN; QA/Developer подтвердить оригинал |
| BACKUP-001 | Full/Incremental пусты по инвентаризации 08.12; DOC-001, snapshot/Git bundle, checksums и проверяемое восстановление |

RES-019—021: независимый QA RH-A-003 exact-byte SHA/recursive CRC/inventory PASS (22 unique ZIP, 1191/1191 deduplicated sums); координатор открыл оба manifest и handoff, сверил свежие metadata 4/4 ZIP, canonical parent chains and folder listings. QA reproduction использует QA source/upload/readback CRC and 10/10 sums, доверенный Drive SHA совпадает; повторное скачивание координатором не проводилось. Native Docs — content/metadata readback, SHA N/A. No Drive mutations; доступ через connected account, отдельные permissions не проверены. [RESOURCE_INDEX](RESOURCE_INDEX.md) хранит IDs/hashes/исторические блокеры; RES-009 correction complete. История сохранена.

Owner сохраняет свои уникальные артефакты, координатор проверяет и регистрирует. ARCHIVE PASS не технический QA или приёмка. RH-A-002 historical QA-run/Transfer, C8.1a baseline/repro, RES-024 exact final availability и BACKUP-001 остаются открыты. Нового runtime или raw rehash координатором не было.

## 10. Источники и историческая навигация

На pre-write HEAD: PROJECT_RULES 1.9, ROLES 1.8, CONTINUITY_PROTOCOL 1.6, CT 1.5, MILESTONE_ARCHIVE_PROTOCOL 1.3, RESOURCE_INDEX 3.3, TASKS 3.18, PROJECT_ENTRYPOINT 2.6, DEV_LOG 1.23 (DEC-016 registration follows append-only). Canonical live links проверять на свежем HEAD; исторические — pinned SHA. TASKS — задачи, DEV_LOG — решения/история, RESOURCE_INDEX — IDs/хеши/архивы, owner STATE/QA reports — технические факты/вердикты. Не копировать полностью.

**Полный прежний STATE** — [cf0b6b92](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md), blob до CS указан в заголовке. Карта переноса (все исходные строки сохранены в Git):

| Старый раздел | Постоянная ссылка |
|---|---|
| §§1–8 | [L1–119](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md#L1-L119) |
| §§9–10 Release archive / DEC-012 | [L120–156](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md#L120-L156) |
| §§11–19 CT-09 / промежуточные checkpoints | [L157–405](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md#L157-L405) |
| §20 ADM-013 final closeout | [L406–447](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md#L406-L447) |
| §§21–23 Runner 02.4f/g/h / Endurance | [L448–542](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md#L448-L542) |
| §24 EVIDENCE-001 | [L543–566](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md#L543-L566) |
| §25 EVIDENCE-002 | [L567–594](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md#L567-L594) |
| §26 DEC-015 | [L595–606](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md#L595-L606) |
| 08.12 S09.6/TI1 Drive | [L607–617](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md#L607-L617) |

Историческая навигация других ролей: [Developer STATE §12](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/plans/DEVELOPER_STATE.md#L203-L238), [QA STATE §10](https://github.com/Vskurilov/goblin-survivors/blob/56b9abe54b1dbd44082071d01702a1f4c9b596ae/qa/QA_STATE.md#L209-L249). По этим картам восстанавливать прежние §, не интерпретировать их как номера нового STATE. Исторические DEV_LOG references §§24–25 координатора уточнены append-only. Не удалять единственные доступные evidence. RES-009 историческая ошибка сохранена в прежних версиях/журнале с корректирующей записью v1.20.

## 11. BOOTSTRAP для следующего чата

По CONTINUITY_PROTOCOL v1.6 §4 / ENTRYPOINT v2.6: PROJECT_ENTRYPOINT → fresh main HEAD → общие источники (PROJECT_RULES, ROLES, RESOURCE_INDEX, TASKS, DEV_LOG INDEX по INDEX_END_LINE, CONTINUITY_PROTOCOL) → обязательный профиль CT/archive и собственный STATE → первичные материалы задачи → повторная проверка HEAD/diff. Каждый документ один раз; INDEX_END_LINE и marker END на том же SHA, fallback при конфликте, более строгие профильные требования до owner-синхронизации. BOOTSTRAP REPORT: роль/права, HEAD и отдельный game/base/candidate, задача/owner, подтверждённое и NOT RUN/UNKNOWN/BLOCKED, один следующий шаг с условием. Preflight/checkpoint, CHECKPOINT ADVISED / EMERGENCY HANDOFF; при прерывании §13.4 проверить фактические side effects. Новые round-trip CT NOT RUN.

CS-01—12 и SYNC-01 сохранены в Git; приёмка ADM-016 зарегистрирована. STATE заменяемый, не накопление журнала. Фактический commit/blob/readback в handoff. Не закрывать технические gates.
