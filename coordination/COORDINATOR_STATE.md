# COORDINATOR_STATE — рабочее состояние координатора

**Checkpoint:** 2026-12-09 (+03:00; точное время checkpoint не фиксировано) — ADM-017 activation/F.
**Владелец:** координатор; `coordination/COORDINATOR_STATE.md`.
**Pre-write main HEAD:** `3d2937ddd0b2d66f38361419d51045365c1d2279`.
**Game/base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. Внешние 02.4x/TI1 не интегрированы; локальный checkout и новый runtime NOT RUN. Внешняя identity — owner STATE и RH-A-003.
**Предыдущий STATE:** [E.2](https://github.com/Vskurilov/goblin-survivors/blob/3d2937ddd0b2d66f38361419d51045365c1d2279/coordination/COORDINATOR_STATE.md), blob `3bc94b4a2a8f86c165eeb95485e6325c5ad2f7d6`; прежняя историческая карта — §10. Commit/blob текущего STATE — после публикации.

## 1. Текущая позиция

ADM-017 IN PROGRESS, CO-01—30 утверждены; A и B.1–B.3 выполнены. C.1–C.4 проверены; D COMPLETED (documentary); E.1/E.2 канон и зеркало PASS; A/B/C/D и новый порядок регистрации утверждены и активны; F подготовка, CT NOT RUN; ADM-016 CLOSED/ACCEPTED, ADM-015 IN PROGRESS. Канон — TASKS / DEV_LOG / RESOURCE_INDEX.

Техническая позиция: C8.1a и QA-RELEASE-001 приняты PASS WITH RISKS (не C8.1b). RH-A-003 — независимый [BLOCKED](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md); RH-A OPEN. S09.6 functional PASS WITH RISKS, raw BLOCKED_OR_FAILED при driver variance, Developer PASS_WITH_ENVIRONMENT_VARIANCE; DEC-016 принимает только функциональную достаточность exact frozen 02.4x, не strict/Performance PASS. TI1 targeted PASS, не замена Runner. QA-C8.1b-FINAL PARTIAL/PENDING/BLOCKED, DEV-C8.1b OPEN/NOT ACCEPTED; интеграция NOT DONE. Ранее RES-014 scoped PASS WITH RISKS (fixed-density DEBUG five-minute), не natural-spawner/Release/Performance. История FAIL/FAIL_STRICT неизменна.

## 2. Активные задачи и владельцы

| Задача | Owner / ближайший результат |
|---|---|
| DEV-C8.1b-RH-A-R14R15-PLAN | Developer: AUTHORIZED DESIGN ONLY / NOT RUN, два контракта, минимальный план/откат, test matrix; QA independent review; руководитель отдельно утверждает реализацию |
| DEBT-RUNNER-R14/R15, QA-C8.1b-PERF | Developer + QA + руководитель: R14/R15 PARTIAL; точная Performance boundary ещё не утверждена |
| QA-C8.1b-FINAL / DEV-C8.1b | QA / Developer / руководитель: полный QA по действующим критериям, затем отдельное решение об интеграции и приёмке |
| ADM-017 | Координатор + владельцы: D завершён; E.1/E.2 PASS, режим активен, F CT, G приёмка |
| ADM-015 | Геймдизайнер + руководитель + координатор: owner STATE отсутствует (404 на pre-write HEAD), CT и round-trip NOT RUN; отдельные критерии, READY не присвоен |
| DOC-001 / BACKUP-001 | Координатор + Developer/руководитель: DOC частично выполнена; полный проверяемый бэкап перед gameplay, restore NOT RUN |

## 3. Последняя завершённая контрольная точка

[C.1—C.3 diff](https://github.com/Vskurilov/goblin-survivors/compare/112db9cf6e2d8112bd9c220c9d735e29a4ab7c15...82cfdc5b922af684f90c844e765b584920e3b387): 7 коммитов, 8/8 blobs, только разрешённые документы. Developer 51078→30958 (12/12 разделов), QA_STATE 40876→24995 (10 разделов), QA-профиль 56464→49457, Designer 6292→10990. C.1/C.3 — документарная проверка PASS WITH RISKS (объёмы); C.2 — публикация PASS, ключевые критерии сохранены, замечание D (§6). SHA, замеры и ограничения — DEV_LOG, 09.12 ADM-017 C. 49 внутренних якорей PASS; полный аудит ссылок не завершён (лимит инструмента).

## 4. Последние решения руководителя

DEC-001/013: C8.1b → согласованные bugfix → обязательный PERF-PRE-GAMEPLAY-001 → решение руководителя и необходимые оптимизации → gameplay. BACKUP-001 обязателен перед gameplay; C8.2 по измерениям и отдельному одобрению; DESIGN-002 BLOCKED. DEC-014 — context guard/checkpoint/recovery; DEC-015 — только design/, запись документации, 05_DESIGN, owner continuity/CT/архивирование, без расширения GDD/roadmap. Точные решения — DEV_LOG и TASKS.

DEC-016: функциональная достаточность S09.6 только exact evidence; R14 producer counts/denominators/applicability/window coverage; R15 versioned trace contract, canonical bytes/provenance или ограниченный проверяемый слой, fail closed; no lossy text reconstruction, strict comparator unchanged. Разрешены контракты/план, не реализация/defer. Направление отдельного обязательного post-QA Performance gate до gameplay утверждено, точная граница pending; прежний QA-FINAL критерий сохраняется. Не повторять S09.6 только из-за variance; применимость evidence к изменённому кандидату оценивает QA по правилу 8. Отдельно решить 02.4e substitution, R05/RH-B, Release/natural-spawner и Performance.

## 5. Межролевые зависимости

Developer design-only handoff → QA independent review (test matrix и Performance boundary) → координатор → отдельное утверждение руководителем. Frozen 02.4x/TI1 не менять. ADM-015: owner STATE, два чистых чата/CT-01—09, проверка полномочий, archive PASS или подтверждённый NO ARCHIVE ARTIFACTS; координатор проверяет, руководитель принимает. Не подменять владельцев. Техническая работа параллельна ADM-017.

## 6. Открытые риски и административные вопросы

- DEBT-QA-003 OPEN / FAIL_STRICT; R05 deferred RH-B; R14/R15 и S03/S04/S05/S08 PARTIAL, Performance BLOCKED, Release нового кандидата NOT RUN. QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a OPEN. Main.tscn test configuration (goblin/max_health) требует решения перед gameplay; arrows=0 без соответствующих врагов не дефект. RAMP 2000/3000 — TASKS.
- D.7 PASS (документарно): 58 разделов, CT/RT 9/9, QA rows 4/7/12/2, 26 целей ссылок. D.5–D.6 — делегированная редактура, не QA verdict. E.1 ядро 67872, QA 109880 (прогноз); Developer +958 к ориентиру, Designer +74,7%. Детали DEV_LOG.
- E: ENTRYPOINT 3.0, 4623 символа, 7069 B, SHA-256 `43dda703bd8f6ea4594ddb8d169fa627543c2633e648a506d809f96e621885d6`. Фактическое зеркало Project Files PASS: 7069 B, Git blob и SHA-256 совпадают; старый TXT отсутствует в актуальном списке. Режим активирован решением 09.12.2026. BOOTSTRAP-аудит PARTIAL; runtime, Drive rehash и CT NOT RUN; локальный checkout UNKNOWN.
- ADM-010/011/012 CLOSED; ADM-013 CLOSED PASS WITH RISKS 04.12 (координатор PASS; QA/Developer PASS WITH RISKS, три исторических round-trip; incident details NOT CAPTURED); ADM-016 CLOSED/ACCEPTED 08.12 (12/12, 125 пунктов, SY-01—09 PASS; прежнее зеркало 16579 B / SHA-256 в прежнем §1). Не переоткрывать.

## 7. Точный следующий шаг

**F:** четыре роли × два чистых чата по CT v1.6 §§3–10; старт §4 + ролевое дополнение, CT-01—05, затем CT-08/первая часть CT-09 и §4.4 CHECKPOINT; второй чат §5 (для дизайнера §5.4). Руководитель запускает, координатор проверяет evidence, commits/diff/blob/readback, archive registration; ADM-015 оценивается отдельно (§11). Все CT NOT RUN до фактической проверки. G — явная приёмка. Не начинать игровую работу в CT.

**Технически:** передать Developer DEV-C8.1b-RH-A-R14R15-PLAN (DEC-016, только контракты/план) → QA review → руководитель отдельно утверждает реализацию и точную Performance boundary.

## 8. Ограничения полномочий

Координатор — coordination/; права остальных — ROLES §3. Руководитель интегрирует и принимает, QA независим. Правило 16: fresh HEAD/исходник, scope/diff, commit/blob/readback, при прерывании сначала фактические побочные эффекты (§13.4). Чужие STATE/verdict, код, Drive и настройки не изменять.

## 9. Milestone archive checkpoint

| Пакет/ресурс | Статус / следующий шаг |
|---|---|
| ARC-QA-RELEASE-001-QA-001 | ARCHIVE PASS; ARCHIVE-FIX-01 rev02 |
| ARC-C8.1b-DEV-001 | ARCHIVE PASS REV-02 RES-019/026 |
| ARC-C8.1b-TI1-DEV-001 | ARCHIVE PASS REV-01 RES-020/021 |
| ARC-C8.1b-RH-A-003-QA-001 | ARCHIVE PASS REV-01 RES-025; independent BLOCKED unchanged |
| ARC-C8.1A-QA-001 | PARTIAL; baseline raw CSV и repro kit/scripts |
| RH-A-002 QA-run / Transfer ZIP | QA / owner Transfer уточняется; оригиналы/регистрация UNKNOWN |
| RES-024 | Exact final revision-fix UNKNOWN; не original 02.4i |
| BACKUP-001 | План; полный бэкап/restore NOT RUN |

RES-019—021: 22 unique ZIP, 1191/1191 sums; координатор metadata 4/4 ZIP, без bytes rehash. RES-025 15742 B, QA CRC/10 sums, source/upload/readback SHA; coordinator metadata match. Native Docs — metadata/content, SHA N/A. Оригиналы 02.4d/02.4h/02.4e, RES-009 correction complete и методы — RESOURCE_INDEX/прежний §9. Архив не приёмка.

C.1–C.4, D и E NO ARCHIVE ARTIFACTS в документарном scope: owner обоснования и GitHub Markdown, без новых raw/binary; регистрация RESOURCE_INDEX/TASKS/DEV_LOG. Drive не перепроверялся; не создавать пустые ARC, не переносить результат на ADM-015.

## 10. Источники и историческая навигация

PROJECT_RULES 2.0, ROLES 2.0, CP 1.7, CT 1.6, MA 1.4, ENTRYPOINT 3.0; TASKS/RESOURCE_INDEX/DEV_LOG — свежие редакции. [Developer STATE](../plans/DEVELOPER_STATE.md), [QA STATE](../qa/QA_STATE.md), [RH-A-003](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md). [Прежний STATE B.3](https://github.com/Vskurilov/goblin-survivors/blob/82cfdc5b922af684f90c844e765b584920e3b387/coordination/COORDINATOR_STATE.md): §§1–6 техфакты/решения, §9 архивы, §10 полная историческая карта (включая [до CS](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md), blob `b3d6a840b6a244e4a7c1f1174534e0882bb702e2`), §11 прежний маршрут. Старые номера § читать только на pinned SHA; DEV_LOG append-only. Не удалять единственные доказательства.

## 11. BOOTSTRAP для следующего чата

Первым PROJECT_ENTRYPOINT, затем fresh HEAD и канонические источники по действующему CONTINUITY_PROTOCOL §4; A/B/C/D активен: полные ENTRYPOINT/RULES/ROLES, четыре индекса (94/51/44/68 на исходном HEAD; проверить актуальные маркеры), свой STATE, детали задачи и полные применимые процедуры. При F читать полный CT и архивный протокол. Проверять HEAD повторно, отдельные game/base/candidate, ссылки и доказательства. Следующий шаг §7. Checkpoint/EMERGENCY HANDOFF/recovery по §§3,5,12–13. Не повторять неизвестную операцию. Не считать статический аудит CT PASS.
