# COORDINATOR_STATE — рабочее состояние координатора

**Checkpoint:** 2026-12-09 (+03:00; точное время не фиксировано) — ADM-017/F, регистрация оценки координатора.
**Владелец:** координатор; `coordination/COORDINATOR_STATE.md`.
**Pre-write main HEAD:** `6d89818d863bd26020d141ead5b42b3e416c1f13`.
**Game SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. **Base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. **Candidate:** внешний frozen `DRAFT-02.4x-RH-A-S09-RESTORE-E2E`, Git SHA N/A, NOT INTEGRATED; отдельный TI1 overlay. SHA-256 Runner `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf`, source `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`, patch `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`, Debug DLL `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e`, Release DLL `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`, TI1 overlay `0b36cec7d94916237f08b72f5f630a90c09f75acf9bc8ccfef7ff66a8d01e0e2`. Источник [RH-A-003 §2](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md); не новый rehash. Локальный checkout UNKNOWN; runtime NOT RUN.
**Предыдущий STATE:** [финальный испытательный STATE](https://github.com/Vskurilov/goblin-survivors/blob/6d89818d863bd26020d141ead5b42b3e416c1f13/coordination/COORDINATOR_STATE.md), blob `0318085972c8462cac232f44adaadd0c40d109d8`; прежние checkpoints и историческая карта внутри. SHA текущего commit/blob — после публикации.

## 1. Текущая позиция

ADM-017 IN PROGRESS, CO-01—30 утверждены; A и B.1–B.3 выполнены. C.1–C.4 проверены; D COMPLETED (documentary); E.1/E.2 канон и зеркало PASS; A/B/C/D и новый порядок регистрации утверждены и активны; F: координатор 2/2 чистых чата, CT-01—09 PASS, итог continuity PASS WITH RISKS, NO ARCHIVE ARTIFACTS; 1/4 ролей, остальные NOT RUN; ADM-016 CLOSED/ACCEPTED, ADM-015 IN PROGRESS. Канон — TASKS / DEV_LOG / RESOURCE_INDEX.

Техническая позиция: C8.1a и QA-RELEASE-001 приняты PASS WITH RISKS (не C8.1b). RH-A-003 — независимый [BLOCKED](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md); RH-A OPEN. S09.6 functional PASS WITH RISKS, raw BLOCKED_OR_FAILED при driver variance, Developer PASS_WITH_ENVIRONMENT_VARIANCE; DEC-016 принимает только функциональную достаточность exact frozen 02.4x, не strict/Performance PASS. TI1 targeted PASS, не замена Runner. QA-C8.1b-FINAL PARTIAL/PENDING/BLOCKED, DEV-C8.1b OPEN/NOT ACCEPTED; интеграция NOT DONE. Ранее RES-014 scoped PASS WITH RISKS (fixed-density DEBUG five-minute), не natural-spawner/Release/Performance. История FAIL/FAIL_STRICT неизменна.

## 2. Активные задачи и владельцы

| Задача | Owner / ближайший результат |
|---|---|
| DEV-C8.1b-RH-A-R14R15-PLAN | Developer: AUTHORIZED DESIGN ONLY / NOT RUN, два контракта, минимальный план/откат, test matrix; QA independent review; руководитель отдельно утверждает реализацию |
| DEBT-RUNNER-R14/R15, QA-C8.1b-PERF | Developer + QA + руководитель: R14/R15 PARTIAL; точная Performance boundary ещё не утверждена |
| QA-C8.1b-FINAL / DEV-C8.1b | QA / Developer / руководитель: полный QA по действующим критериям, затем отдельное решение об интеграции и приёмке |
| ADM-017 / F | P2*, координатор + владельцы: IN PROGRESS; CT-01—09, четыре роли × два чата; только свой STATE, без игрового QA/реализации/интеграции; G принимает руководитель |
| ADM-015 | Геймдизайнер + руководитель + координатор: owner STATE отсутствует (404 на pre-write HEAD), CT и round-trip NOT RUN; отдельные критерии, READY не присвоен |
| DOC-001 / BACKUP-001 | Координатор + Developer/руководитель: DOC частично выполнена; полный проверяемый бэкап перед gameplay, restore NOT RUN |

## 3. Последняя завершённая контрольная точка

F координатор: [финальный испытательный STATE](https://github.com/Vskurilov/goblin-survivors/blob/6d89818d863bd26020d141ead5b42b3e416c1f13/coordination/COORDINATOR_STATE.md) §§3/9/10, [три checkpoint-коммита](https://github.com/Vskurilov/goblin-survivors/compare/a7aa68713c8a1d51d3d608aabda7b9256cf509ee...6d89818d863bd26020d141ead5b42b3e416c1f13) только собственный STATE. CT-01—09 PASS по отчётам двух чатов и сверке GitHub, итог PASS WITH RISKS. Второй чат восстановил checkpoint, no retry/write/upload; CT-09 симуляции. NO ARCHIVE ARTIFACTS зарегистрирован. Детальный результат/evidence — DEV_LOG, 09.12 ADM-017 F; прежний снимок закреплён.

## 4. Последние решения руководителя

DEC-001/013: C8.1b → согласованные bugfix → обязательный PERF-PRE-GAMEPLAY-001 → решение руководителя и необходимые оптимизации → gameplay. BACKUP-001 обязателен перед gameplay; C8.2 по измерениям и отдельному одобрению; DESIGN-002 BLOCKED. DEC-014 — context guard/checkpoint/recovery; DEC-015 — только design/, запись документации, 05_DESIGN, owner continuity/CT/архивирование, без расширения GDD/roadmap. Точные решения — DEV_LOG и TASKS.

DEC-016: функциональная достаточность S09.6 только exact evidence; R14 producer counts/denominators/applicability/window coverage; R15 versioned trace contract, canonical bytes/provenance или ограниченный проверяемый слой, fail closed; no lossy text reconstruction, strict comparator unchanged. Разрешены контракты/план, не реализация/defer. Направление отдельного обязательного post-QA Performance gate до gameplay утверждено, точная граница pending; прежний QA-FINAL критерий сохраняется. Не повторять S09.6 только из-за variance; применимость evidence к изменённому кандидату оценивает QA по правилу 8. Отдельно решить 02.4e substitution, R05/RH-B, Release/natural-spawner и Performance.

## 5. Межролевые зависимости

Developer design-only handoff → QA independent review (test matrix и Performance boundary) → координатор → отдельное утверждение руководителем. Frozen 02.4x/TI1 не менять. ADM-015: owner STATE, два чистых чата/CT-01—09, проверка полномочий, archive PASS или подтверждённый NO ARCHIVE ARTIFACTS; координатор проверяет, руководитель принимает. Не подменять владельцев. Техническая работа параллельна ADM-017.

## 6. Открытые риски и административные вопросы

- DEBT-QA-003 OPEN / FAIL_STRICT; R05 deferred RH-B; R14/R15 и S03/S04/S05/S08 PARTIAL, Performance BLOCKED, Release нового кандидата NOT RUN. QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a OPEN. Main.tscn test configuration (goblin/max_health) требует решения перед gameplay; arrows=0 без соответствующих врагов не дефект. RAMP 2000/3000 — TASKS.
- A—E завершены; C.1/C.3 PASS WITH RISKS (объёмы). ADM-010/011/012/013/016 закрыты, не переоткрывать. Исторические основания, 49 якорей и 26 QA targets — pinned STATE §6.
- F: STATE 9909→14257 (+43,9%), ориентир 8–10 тыс.; детали вынесены в DEV_LOG/pinned STATE. Извлечённые отчёты, не полный журнал инструментов; checkout UNKNOWN, runtime/build/rehash и полный аудит ссылок NOT RUN.

## 7. Точный следующий шаг

**F:** руководитель открывает первый чистый чат Developer, CT §4 + §4.2; затем CT-08, CT-09 часть 1, CHECKPOINT §4.4 и второй чистый чат §5. Только plans/DEVELOPER_STATE.md в испытательных коммитах, без реализации/игрового QA. Координатор проверяет и регистрирует результат. Предусловие: режим активен, координаторское испытание зарегистрировано. QA и Designer далее; ADM-015 отдельно, G приёмка.

Технически остаётся DEV-C8.1b-RH-A-R14R15-PLAN (DEC-016, только контракты/план) → QA review → отдельное утверждение руководителем реализации и точной Performance boundary. Не начинать в испытании.

## 8. Ограничения полномочий

Координатор — coordination/; в ADM-017/F запись исключительно coordination/COORDINATOR_STATE.md, TASKS/DEV_LOG/RESOURCE_INDEX и все чужие файлы запрещены. Права остальных — ROLES §3. Руководитель интегрирует и принимает, QA независим. Правило 16: fresh HEAD/исходник, scope/diff, commit/blob/readback, при прерывании сначала фактические побочные эффекты (§13.4). Чужие STATE/verdict, код, Drive и настройки не изменять.

## 9. Milestone archive checkpoint

| Пакет/ресурс | Зарегистрированный статус |
|---|---|
| ARC-QA-RELEASE-001-QA-001 | ARCHIVE PASS; ARCHIVE-FIX-01 rev02 |
| ARC-C8.1b-DEV-001 | ARCHIVE PASS REV-02 RES-019/026 |
| ARC-C8.1b-TI1-DEV-001 | ARCHIVE PASS REV-01 RES-020/021 |
| ARC-C8.1b-RH-A-003-QA-001 | ARCHIVE PASS REV-01 RES-025; independent BLOCKED unchanged |
| ARC-C8.1A-QA-001 | PARTIAL; baseline raw CSV и repro kit/scripts |
| RH-A-002 QA-run / Transfer ZIP | QA / owner Transfer уточняется; оригиналы/регистрация UNKNOWN |
| RES-024 | Exact final revision-fix UNKNOWN; не original 02.4i |
| BACKUP-001 | План; полный бэкап/restore NOT RUN |

F координатор: NO ARCHIVE ARTIFACTS зарегистрировано в RESOURCE_INDEX/DEV_LOG. Новых внешних оригиналов нет; существующие RES — источники, metadata по отчётам, не rehash. Детали [испытательного STATE §9](https://github.com/Vskurilov/goblin-survivors/blob/6d89818d863bd26020d141ead5b42b3e416c1f13/coordination/COORDINATOR_STATE.md#9-milestone-archive-checkpoint). C/D/E NO ARCHIVE ARTIFACTS, RES-009 и оригиналы 02.4d/02.4h/02.4e — RESOURCE_INDEX; не общий archive PASS F.

## 10. Источники и историческая навигация

ENTRYPOINT 3.0, RULES/ROLES 2.0, CP 1.7, CT 1.6, MA 1.4; актуальные TASKS/RESOURCE_INDEX/DEV_LOG. [Испытательный STATE](https://github.com/Vskurilov/goblin-survivors/blob/6d89818d863bd26020d141ead5b42b3e416c1f13/coordination/COORDINATOR_STATE.md) §10: точные диапазоны, прежние checkpoints, C/D/E, историческая карта; §3 результаты, §9 архивы. DEV_LOG 09.12 ADM-017 F — оценка. [Developer STATE](../plans/DEVELOPER_STATE.md), [QA STATE](../qa/QA_STATE.md), [RH-A-003](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md). Старые номера § только pinned SHA; DEV_LOG append-only. Не удалять единственные доказательства.

## 11. BOOTSTRAP для следующего чата

Первым ENTRYPOINT, fresh HEAD, A/B/C/D по CP §4; при F полные CT/MA. Повторить HEAD, проверить game/base/candidate, источники и evidence. Следующий шаг §7. Recovery §13.4: проверить фактический результат до повтора.
