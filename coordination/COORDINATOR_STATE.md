# COORDINATOR_STATE — рабочее состояние координатора

**Checkpoint:** 08.12.2026 — ADM-016 / SYNC-01 accepted by leader.
**Владелец:** координатор; собственный STATE — `coordination/COORDINATOR_STATE.md`.
**Pre-write main HEAD:** `c946e7d59c155f5125c4de800db839976d1f05c1`.
**Game/base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. Compare game → accepted SYNC-01 HEAD `2bd923927edeae788f638eae0a2bafbe2ebfd2a6`: 292 ahead / 0 behind, 32 paths, no game source paths.
**Предыдущий blob:** `7998d228247642a99e976211b807b622f32c8a8d` — [SYNC-01 snapshot](https://github.com/Vskurilov/goblin-survivors/blob/74b6ad886bc026b6b9742093160b9249e2f67dcd/coordination/COORDINATOR_STATE.md); [полная историческая редакция до CS](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md), blob `b3d6a840b6a244e4a7c1f1174534e0882bb702e2`.
Фактические commit/blob нового STATE сообщаются после публикации. Локальный checkout руководителя не перепроверялся.

## 1. Текущая позиция

ADM-016 CLOSED / ACCEPTED — PASS 08.12.2026: 12/12 основных документов, SY-01—09 PASS в документационном scope; руководитель подтвердил замену зеркала и принял результат. Доступная копия PROJECT_ENTRYPOINT v2.6 проверена байт-в-байт (16579 B, Git blob `dbd7072b5de1f9550061c514b816066a79478169`, SHA-256 `fbedc4d3d994a33e5f0d1cf958acd8e63a1b40a14341bac1ab10375410c3f237`). ADM-017, ADM-015 открыты; новые CT/round-trip NOT RUN.

| Область | Фактический результат |
|---|---|
| C8.1a / QA-RELEASE-001 | Приняты руководителем 02/03.12, PASS WITH RISKS на game SHA bbe494e; не приёмка C8.1b |
| RES-014 / EVIDENCE-001/002 | Scoped independent PASS WITH RISKS: fixed-density DEBUG Endurance 02.4h; не Release, natural-spawner или Performance |
| RUNNER-AUDIT-001 / RH-A-001 | Исторические независимые FAIL для точных проверенных ревизий 02.4h/02.4i |
| RH-A Developer | Замороженный Runner 02.4x, S09.6 closeout; raw wrapper BLOCKED_OR_FAILED при driver variance, Developer PASS_WITH_ENVIRONMENT_VARIANCE |
| TI1 | Отдельный debug overlay, Developer PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY; не Performance PASS |
| RH-A-002 / follow-up | Independent BLOCKED / RH-A OPEN; новый QA follow-up NOT RUN, evidence RES-019—021 доступно |
| QA-C8.1b-FINAL / DEV-C8.1b | PARTIAL / PENDING / BLOCKED; OPEN / NOT ACCEPTED, интеграция NOT DONE; исторический Full FAIL_STRICT сохранён |

Точный candidate/patch/Runner/DLL identity и результаты — [Developer STATE](../plans/DEVELOPER_STATE.md) §§3–7, [QA STATE](../qa/QA_STATE.md) §§2–5, [RH-A-002 §9](../qa/reports/C8.1/QA-C8.1b-RH-A-002.md). Не смешивать административный HEAD, game/base, candidate и TI1.

## 2. Активные задачи и владельцы

Канонический реестр — [TASKS v3.16](TASKS.md), проверен на pre-write HEAD. Здесь только ближайшие зависимости, без новых приоритетов или критериев.

| ID | Owner | Статус / следующий результат |
|---|---|---|
| QA-C8.1b-RH-A-003 (proposed) | QA | PENDING / NOT RUN; проверить уникальность ID, независимо оценить RES-019—021, restored и TI1, опубликовать новый отчёт |
| DEV-C8.1b-RH-A / ARC-C8.1b-DEV-001 / TI1 | Developer | Closeout с ограничениями; owner manifest revision S09.6 и manifest TI1; не повторять upload, не начинать Runner без отдельного основания |
| DEBT-RUNNER-R14/R15 | Developer + QA + руководитель | PARTIAL; QA оценивает доказательства, затем исправление либо отдельное решение о defer с соответствующим gate BLOCKED |
| QA-C8.1b-FINAL / DEV-C8.1b | QA / Developer / руководитель | Полный QA по действующим критериям, затем отдельное решение об интеграции и приёмке |
| ADM-015 | Геймдизайнер + руководитель + координатор | IN PROGRESS; owner STATE/CT/round-trip NOT RUN; см. §5 |
| ADM-016 / ADM-014 | Координатор | ADM-016 CLOSED; ADM-014 постоянное сопровождение, зеркало PASS |
| ADM-017 | Владельцы документов | Запланирована / NOT RUN: шаблоны, примеры, owner QA_RULES/DESIGN_RULES и согласованные эксплуатационные CT |
| DOC-001 / BACKUP-001 | Координатор + Developer / руководитель | DOC частично выполнена; полный проверяемый бэкап перед gameplay, restore NOT RUN |

Остаток задач/приоритетов и критериев — TASKS. ADM-010/011/012 CLOSED; ADM-013 CLOSED 04.12 PASS WITH RISKS (координатор PASS; QA/Developer PASS WITH RISKS, три исторических round-trip). Не переоткрывать прежние CT без оснований; incident details NOT CAPTURED, Windows checkout не перепроверен. Новые эксплуатационные CT и round-trip NOT RUN.

## 3. Последняя завершённая контрольная точка

08.12: 12/12 ревизий проверены, [DEV_LOG v1.20](https://github.com/Vskurilov/goblin-survivors/blob/91a3cc83fc15b99d44f2aacc925a367606858d31/coordination/DEV_LOG.md) регистрирует первые 10, [ENTRYPOINT v2.5](https://github.com/Vskurilov/goblin-survivors/commit/07cdf5dd6f29eee5d88e37feace135a6f9013b0b) — EP-01—12. SYNC-01 проверены: [CP v1.6](https://github.com/Vskurilov/goblin-survivors/commit/f31adcdf025367d0a7ebe61504df3057404d1929), [CT v1.5](https://github.com/Vskurilov/goblin-survivors/commit/2c08005c4893f69b21e69a2058b90e0550671f49), [EP v2.6](https://github.com/Vskurilov/goblin-survivors/commit/8cdbd7fbbe19c49005fe55e5f4fb5af4e8832481), [RI v3.1](https://github.com/Vskurilov/goblin-survivors/commit/77e55142cf5f5c23631bb6bb60872fbacb80280e), [TASKS v3.15](https://github.com/Vskurilov/goblin-survivors/commit/634db81d5e19e124a53dbc9ea9a629aab6c51cd2). SY-06/SY-03/SY-08/09 проверены; [SYNC-01 final](https://github.com/Vskurilov/goblin-survivors/commit/2bd923927edeae788f638eae0a2bafbe2ebfd2a6). Приёмка: [TASKS v3.16](https://github.com/Vskurilov/goblin-survivors/commit/1ac816caf0efd14801a1bd5b90d485b2d045275d), [RES-010 verification](https://github.com/Vskurilov/goblin-survivors/commit/c946e7d59c155f5125c4de800db839976d1f05c1).

| Checkpoint | Commit / blob | Подтверждение |
|---|---|---|
| DEV-STATE-REFACTOR-001, DS-01—12 | [f1777032](https://github.com/Vskurilov/goblin-survivors/commit/f1777032e1056c8c691e7f3f52b40d1a9b46105c) / `c568edadef0ffd3a75f086680eacf67e86d555c8` | PASS, только plans/DEVELOPER_STATE.md; 318599 → 49966 символов |
| QA-STATE-REFACTOR-001, QS-01—12 | [56b9abe5](https://github.com/Vskurilov/goblin-survivors/commit/56b9abe54b1dbd44082071d01702a1f4c9b596ae) / `c36dff7aa9f390225958b5db5de54a01a0edfcb1` | PASS, только qa/QA_STATE.md; 78717 → 41457 символов |

Owner snapshots проверены; CS-01—12 [commit](https://github.com/Vskurilov/goblin-survivors/commit/339ee1ff274eec066499d4846ffa5007034645c1), 87934 → 17112 символов. Размеры выше ориентира допустимы; не технический verdict, runtime или round-trip. SYNC-01 ограничен утверждёнными coordination files; Drive не изменять.

## 4. Последние решения руководителя

- DEC-001/013: вариант B C8.1b → согласованные bugfix → обязательный PERF-PRE-GAMEPLAY-001 → решение о запасе и необходимых оптимизациях → необходимые работы → gameplay. BACKUP-001 перед gameplay; C8.2 только по измерениям и отдельному одобрению; PERF-001 после новых механик. DESIGN-002 BLOCKED действующими gates.
- DEC-008/009: канонические источники и owner STATE; DEC-010: C8.1a принят; DEC-011: owner-based архивирование; DEC-012: подготовительная фаза завершена DEC-013. QA-RELEASE-001 отдельно принят 03.12.
- DEC-014: checkpoint/context guard, сохранение уникальных материалов сразу, ограниченные сессии, recovery после прерываний. DEC-015: только design/, запись геймдизайнера в design/, 05_DESIGN и continuity/archives; без миграции GDD, новых папок/статусов или смены roadmap/баланса.
- ADM-016: утверждены 12 ревизий и SYNC-01 (SY-01—09); DL-11 — индексный BOOTSTRAP после публикации согласованных общих документов. Более строгие профильные требования до owner-синхронизации сохраняются; TS-06/07 разрешают подготовку решений, не исключения. История — [DEV_LOG](DEV_LOG.md), scope — [TASKS](TASKS.md).

**Ещё не решено:** после независимой оценки S09.6 — достаточность restored при driver variance; R14/R15 исправление или явный defer; Performance evidence текущего кандидата либо отдельно утверждённый post-QA gate; Release/natural-spawner scope; допустимость замены точных historical 02.4e Extended/Full; RH-B/R05 контракт и scope. Не отменять критерии QA или объявлять решения принятыми заранее.

## 5. Межролевые зависимости

| От кого | Что ожидается | Кому / условие |
|---|---|---|
| QA | Новый независимый отчёт S09.6/TI1 (exact bytes, positive/negative/restored, driver variance, raw/count reconciliation и R14/R15) | Руководителю + координатору; RES-019—021 доступны, manifest closure не подменяет QA |
| Developer | S09.6 revision manifest, TI1 manifest, точный handoff/supplement | QA + координатору; отдельное разрешённое архивное действие, reuse имеющихся файлов |
| Руководитель | Решения §4 на основании QA | Ролям; затем только согласованные остаточные работы |
| Руководитель | Решение об интеграции после независимого QA, интеграция, diff/регрессии и окончательная приёмка | Координатору — регистрация, не принимать вместо владельца |
| Геймдизайнер | Собственный BOOTSTRAP/STATE и два чистых чата, CT-01—09, negative test, archive PASS или подтверждённый NO ARCHIVE ARTIFACTS | ADM-015: руководитель запускает по CT §4.3a/§5.4/§11; координатор проверяет, руководитель принимает. Не создавать STATE за роль |

Административная ревизия и технический follow-up независимы, если нет конкретной зависимости. Не требовать широкого повторного тестирования без основания QA.

## 6. Открытые риски и административные вопросы

- DEBT-QA-003 OPEN / strict FAIL; R05 deferred RH-B; R14/R15 и S03/S04/S05/S08 PARTIAL, Performance BLOCKED, Release нового кандидата NOT RUN. QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a OPEN. Точные критерии в TASKS/QA reports; не ослаблять strict assertions. RAMP 2000/3000 и исторический C5 — PERF-PRE-GAMEPLAY-001; Main.tscn test configuration (goblin, max_health) требует решения перед gameplay, не доказанный дефект; arrows=0 без соответствующих врагов не дефект.
- Архивные блокеры §9; отсутствие регистрации не доказывает отсутствие Drive-файла. BACKUP-001 не выполнен, RES-001 исторический ZIP не доказательство полного restore.
- Активные исторические ссылки TASKS/RESOURCE_INDEX синхронизированы; DEV_LOG correction RES-009 и карты опубликованы. QA_RULES/DESIGN_RULES, templates/examples, эксплуатационные CT — ADM-017. Не править документы других ролей или исторические отчёты.
- Новые runtime, Drive rehash, локальный checkout, эксплуатационные CT NOT RUN в этой ревизии. Точные сведения инцидента ограничения контекста NOT CAPTURED; точный context meter и гарантированный фоновый контроль недоступны.

## 7. Точный следующий шаг

**Действие:** передать QA новый рабочий пакет — независимый S09.6/TI1 follow-up RES-019—021, proposed QA-C8.1b-RH-A-003 (проверить ID). Developer параллельно готовит S09.6 manifest revision и TI1 manifest. После независимого verdict координатор сверяет точные evidence/commit, регистрирует результат и выносит руководителю оставшиеся решения §4. ADM-017/ADM-015 отдельно, не закрывать технические gates.

## 8. Ограничения полномочий

Координатор — coordination/ и собственный STATE; приёмка разрешает регистрацию в coordination/; дальнейшие действия только в согласованном scope. Developer — plans/DEVELOPER_STATE.md; QA — qa/; дизайнер — design/; художнику постоянная запись не делегирована. Руководитель интегрирует и принимает. Организационные разрешения не техническая ACL. Не менять чужие verdict/STATE, код/DLL, критерии, Drive permissions/ownership/retention; не удалять историю или артефакты. Сверять первичные доказательства, не считать handoff доказанным без readback. Rule 16, ROLES, CONTINUITY_PROTOCOL §13.4: fresh HEAD, разрешённый diff, post-write commit/diff/readback; при неопределённом результате проверить фактическую операцию до повторения.

## 9. Milestone archive checkpoint

| Пакет / ресурс | Статус / владелец и действие |
|---|---|
| ARC-QA-RELEASE-001-QA-001 | ARCHIVE PASS; ARCHIVE-FIX-01, rev02; прежний технический PASS WITH RISKS отдельно |
| ARC-C8.1b-DEV-001 | PARTIAL; RES-019/026 доступны; Developer manifest revision, затем coordinator validation/registration |
| TI1 RES-020/021 | Binary integrity PASS; Developer manifest, ARC ID после manifest, coordinator registration pending |
| ARC-C8.1A-QA-001 | PARTIAL; 11 файлов зарегистрированы, QA baseline raw CSV и reproducibility kit/scripts не доступны по ранее зафиксированному состоянию |
| RH-A-002 QA-run / Transfer ZIP | QA: оригинал QA-run и owner archive; Transfer — ownership и exact original availability UNKNOWN; см. QA STATE §9 (точные hashes), подтвердить до регистрации |
| RES-024 | Original 02.4i отличается от RH-A-001 final revision-fix; identity уточнена в RI v3.1 (сохраняется в v3.2), exact final availability UNKNOWN; QA/Developer подтвердить оригинал |
| BACKUP-001 | Full/Incremental пусты по инвентаризации 08.12; DOC-001, snapshot/Git bundle, checksums и проверяемое восстановление |

RES-019—021: 08.12 ранее выполнен independent raw SHA/size/parent/MIME/recursive CRC/internal sums readback; зарегистрированы, повторный upload не нужен. Manifest S09.6 upload NOT DONE — устаревшая запись, требуется новая ревизия, не перепаковка. Точные IDs, SHA, результаты и недостающие historical 02.4d/02.4e/02.4h материалы — [RESOURCE_INDEX](RESOURCE_INDEX.md) и [исторический checkpoint](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md#L607-L617). RES-009 Endurance корректный SHA-256 `46cc1628cb7b3549a6fe8c86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7` подтверждён точными байтами и 61/61 sums; Developer STATE исправлен, DEV_LOG correction опубликована. Старый blob не переписывать.

Owner сохраняет свои уникальные артефакты, координатор проверяет и регистрирует. READY/ARCHIVE PENDING/FAIL technical/ARCHIVE PASS различать по MILESTONE_ARCHIVE_PROTOCOL; PARTIAL/BLOCKED не объявлять PASS. Эта редакция не создаёт внешних артефактов и не выполняет новый Drive readback; не присваивать новый ARC PASS.

## 10. Источники и историческая навигация

На pre-write HEAD: PROJECT_RULES 1.9, ROLES 1.8, CONTINUITY_PROTOCOL 1.6, CT 1.5, MILESTONE_ARCHIVE_PROTOCOL 1.3, RESOURCE_INDEX 3.2, TASKS 3.16, PROJECT_ENTRYPOINT 2.6, DEV_LOG 1.21 (приёмка регистрируется append-only). Canonical live links проверять на свежем HEAD; исторические — pinned SHA. TASKS — задачи, DEV_LOG — решения/история, RESOURCE_INDEX — IDs/хеши/архивы, owner STATE/QA reports — технические факты/вердикты. Не копировать полностью.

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
