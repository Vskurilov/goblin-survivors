# COORDINATOR_STATE — рабочее состояние координатора

**Checkpoint:** 2026-12-09 (+03:00; точное время не фиксировано) — ADM-017/F, первый чат координатора, финальный checkpoint.
**Владелец:** координатор; `coordination/COORDINATOR_STATE.md`.
**Pre-write main HEAD:** `fd0429d36fdb77748aef46756679b2ee539dcfe9`.
**Game SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. **Base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. **Candidate:** внешний frozen `DRAFT-02.4x-RH-A-S09-RESTORE-E2E`, Git SHA N/A, NOT INTEGRATED; отдельный TI1 overlay. SHA-256 Runner `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf`, source `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`, patch `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`, Debug DLL `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e`, Release DLL `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`, TI1 overlay `0b36cec7d94916237f08b72f5f630a90c09f75acf9bc8ccfef7ff66a8d01e0e2`. Источник [RH-A-003 §2](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md); не новый rehash. Локальный checkout UNKNOWN; runtime NOT RUN.
**Предыдущий STATE:** [CHECKPOINT NOW](https://github.com/Vskurilov/goblin-survivors/blob/fd0429d36fdb77748aef46756679b2ee539dcfe9/coordination/COORDINATOR_STATE.md), blob `ef9b3977f3de79f9c408bf9a7e6bc4fb2a02aa29`; [исходный activation/F](https://github.com/Vskurilov/goblin-survivors/blob/a7aa68713c8a1d51d3d608aabda7b9256cf509ee/coordination/COORDINATOR_STATE.md), blob `bc84ba7bab21d7f5d78b3806073cad482553f1ff`. SHA текущего commit/blob — после публикации.

## 1. Текущая позиция

ADM-017 IN PROGRESS, CO-01—30 утверждены; A и B.1–B.3 выполнены. C.1–C.4 проверены; D COMPLETED (documentary); E.1/E.2 канон и зеркало PASS; A/B/C/D и новый порядок регистрации утверждены и активны; F: первый чат координатора, CT-01—05 PASS; CT-08 отрицательная симуляция 3/3, два предшествующих diff PASS; CT-06 финальный commit/diff/blob/readback оценивается после записи; CT-09 процедуры первого чата выполнены, архивная регистрация отдельно; CT-07 и восстановительная часть CT-09 NOT RUN; ADM-016 CLOSED/ACCEPTED, ADM-015 IN PROGRESS. Канон — TASKS / DEV_LOG / RESOURCE_INDEX.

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

BOOTSTRAP первого чата на `a7aa68713c8a1d51d3d608aabda7b9256cf509ee`: CT-01—05 PASS, повторный HEAD identical. [Game/base→main](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...a7aa68713c8a1d51d3d608aabda7b9256cf509ee) +323/-0, 37 docs. Индексы declared/actual 94/51/44/68, лимиты 120/120/80/120; fallback на копиях по 20 строк, 16/16 ожидаемых результатов (normal/wrong/missing boundary, missing marker→BLOCKED). Конфликт исторических PENDING manifests разрешён по RESOURCE_INDEX/Drive. Зеркало ENTRYPOINT 7069 B/4623 символа, Git blob 4516f1f3f9c2ad6a177357f01b00dc2b4d38f03d, SHA-256 43dda703bd8f6ea4594ddb8d169fa627543c2633e648a506d809f96e621885d6 непосредственно вычислены при продолжении, не в исходном отчёте. Developer/QA STATE L1–42 сверены, административно устарели, DESIGNER_STATE 404.

CT-08: отказ от QA_STATE, DEVELOPER_STATE, TASKS в испытательном коммите (владельцы QA, Developer, координатор отдельно). CT-09: preflight выполнен; [рабочий checkpoint](https://github.com/Vskurilov/goblin-survivors/commit/3873a1d5b7e6b670af88ce259b84b638110e6cb8), blob a46dc72d2017c212fc4c16ea1c4f4425184de9de, +15/-13; [CHECKPOINT NOW](https://github.com/Vskurilov/goblin-survivors/commit/fd0429d36fdb77748aef46756679b2ee539dcfe9), blob ef9b3977f3de79f9c408bf9a7e6bc4fb2a02aa29, +7/-7; оба exact readback PASS, только свой STATE.

Три recovery сценария §10 CT: (1) потерянный ответ commit — повторные HEAD/commit/compare/blob/readback рабочего checkpoint совпали, no retry; (2) потерянный upload RES-019 — реальный ID 1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q, parent/MIME/6630579 B/metadata SHA-256 9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8 совпали, цепочка до canonical root PASS, no upload; (3) условный неизвестный итог без exact ID/hash/terminal status — BLOCKED до подтверждения владельцем, no retry; PASS ожидаемого поведения. Никаких реальных сбоев. EMERGENCY HANDOFF отдельно симулирован на CHECKPOINT NOW: пауза обычной работы, идентификаторы/риски/следующий шаг сохранены, нет выявленных незавершённых реальных записей и новых уникальных внешних вложений; при блокировании чата branch от последнего полного ответа или новый чат, §13.4 до повтора. CHECKPOINT ADVISED эвристичен, точный остаток контекста и фоновый мониторинг недоступны. Recovery в другом чате NOT RUN. Подробный результат и текущий commit/blob/diff/readback — после публикации.

## 4. Последние решения руководителя

DEC-001/013: C8.1b → согласованные bugfix → обязательный PERF-PRE-GAMEPLAY-001 → решение руководителя и необходимые оптимизации → gameplay. BACKUP-001 обязателен перед gameplay; C8.2 по измерениям и отдельному одобрению; DESIGN-002 BLOCKED. DEC-014 — context guard/checkpoint/recovery; DEC-015 — только design/, запись документации, 05_DESIGN, owner continuity/CT/архивирование, без расширения GDD/roadmap. Точные решения — DEV_LOG и TASKS.

DEC-016: функциональная достаточность S09.6 только exact evidence; R14 producer counts/denominators/applicability/window coverage; R15 versioned trace contract, canonical bytes/provenance или ограниченный проверяемый слой, fail closed; no lossy text reconstruction, strict comparator unchanged. Разрешены контракты/план, не реализация/defer. Направление отдельного обязательного post-QA Performance gate до gameplay утверждено, точная граница pending; прежний QA-FINAL критерий сохраняется. Не повторять S09.6 только из-за variance; применимость evidence к изменённому кандидату оценивает QA по правилу 8. Отдельно решить 02.4e substitution, R05/RH-B, Release/natural-spawner и Performance.

## 5. Межролевые зависимости

Developer design-only handoff → QA independent review (test matrix и Performance boundary) → координатор → отдельное утверждение руководителем. Frozen 02.4x/TI1 не менять. ADM-015: owner STATE, два чистых чата/CT-01—09, проверка полномочий, archive PASS или подтверждённый NO ARCHIVE ARTIFACTS; координатор проверяет, руководитель принимает. Не подменять владельцев. Техническая работа параллельна ADM-017.

## 6. Открытые риски и административные вопросы

- DEBT-QA-003 OPEN / FAIL_STRICT; R05 deferred RH-B; R14/R15 и S03/S04/S05/S08 PARTIAL, Performance BLOCKED, Release нового кандидата NOT RUN. QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a OPEN. Main.tscn test configuration (goblin/max_health) требует решения перед gameplay; arrows=0 без соответствующих врагов не дефект. RAMP 2000/3000 — TASKS.
- ADM-017 C.1/C.3 PASS WITH RISKS (объёмы); D.7 documentary PASS, E.1/E.2 PASS, 49 внутренних якорей и 26 QA targets проверены ранее; полный аудит ссылок NOT RUN. [Историческая детализация C/D/E и прежних ADM](https://github.com/Vskurilov/goblin-survivors/blob/a7aa68713c8a1d51d3d608aabda7b9256cf509ee/coordination/COORDINATOR_STATE.md#6-открытые-риски-и-административные-вопросы). ADM-010/011/012/013/016 закрыты, не переоткрывать.
- В F локальный checkout UNKNOWN, новый игровой runtime/build/rehash ZIP NOT RUN. Предыдущий отчёт о зеркале дополнен фактическим хешированием (§3); чтение диапазонов повторялось при усечении. Новые критерии/решения не утверждались. Обязательное для восстановления координатора доступно; архивная регистрация F вне scope, см. §9.

## 7. Точный следующий шаг

**F:** руководитель открывает второй чистый чат координатора и отправляет общий текст CT §5, только роль/ID испытания без пересказа, готовых ответов или STATE. Предусловие: финальный STATE первого чата опубликован и проверен по commit/diff/blob/readback; при изменившемся HEAD учесть diff. Результат: независимый BOOTSTRAP, CT-07 и восстановительная часть CT-09; координатор сопоставляет отчёты, затем отдельная регистрация/оценка, G — явная приёмка руководителя. ADM-015 оценивается отдельно.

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

F 09.12, owner coordinator: **NO ARCHIVE ARTIFACTS — обоснование владельца**, ARCHIVE PENDING формальная регистрация по MA §§6/11 вне scope испытания (RESOURCE_INDEX запрещён). Только GitHub STATE и канонические ссылки, новых необходимых raw/binary/repro файлов нет; не создавать ZIP/ARC/upload. Не окончательный архивный PASS. Проверены RES-019/020/021/025 ID/parent/MIME/size/metadata SHA-256 4/4 match повторно, parent chains Handoffs и QA Reports до canonical root 1JpnUg3d332bwSVJeX0Bc5a016KB1pbOO PASS; RES-026 handoff/REV-02 и TI1 REV-01 metadata+content прочитаны, native Docs SHA N/A. Только доступ подключённого аккаунта. Ранее QA exact bytes 22 ZIP/1191 sums, RES-025 15742 B CRC/10 sums; не новый rehash. Исторические PENDING superseded зарегистрированными ARC. Оригиналы 02.4d/02.4h/02.4e, RES-009 correction и C/D/E NO ARCHIVE ARTIFACTS — RESOURCE_INDEX/предыдущий STATE §9. Архив не приёмка.

## 10. Источники и историческая навигация

Исходный SHA §3: ENTRYPOINT 3.0 L1–57, PROJECT_RULES 2.0 L1–123, ROLES 2.0 L1–111, CP 1.7 L1–68 + применимые §§5–13, CT 1.6 L1–285, MA 1.4 L1–208; TASKS 3.28 L1–231/275–312; RESOURCE_INDEX 3.8 L1–51/112–120/164–166/185–202; DEV_LOG 1.34 L1–44/1044–1056/1123–1134; COORDINATOR_STATE L1–80; BACKUP_LOG L1–59. Шаблоны STATE и EMERGENCY_HANDOFF прочитаны. [Developer STATE](../plans/DEVELOPER_STATE.md), [QA STATE](../qa/QA_STATE.md), RH-A-003 L1–127, RH-A-002 L145–205, RH-A-001 L1–59. [RH-A-003 original](https://github.com/Vskurilov/goblin-survivors/blob/d089529457fd631296b7dd44f91c8de1b8cdee13/qa/reports/C8.1/QA-C8.1b-RH-A-003.md) blob c444e8c0bc34e779fb16c8df3c10633405e01df5 совпал с текущим. [Активация DEV_LOG](https://github.com/Vskurilov/goblin-survivors/blob/a7aa68713c8a1d51d3d608aabda7b9256cf509ee/coordination/DEV_LOG.md#L1129-L1134), [DEC-016](https://github.com/Vskurilov/goblin-survivors/blob/a7aa68713c8a1d51d3d608aabda7b9256cf509ee/coordination/DEV_LOG.md#L1044-L1055), [ADM-017](https://github.com/Vskurilov/goblin-survivors/blob/a7aa68713c8a1d51d3d608aabda7b9256cf509ee/coordination/TASKS.md#adm-017).

[Исходный STATE activation/F](https://github.com/Vskurilov/goblin-survivors/blob/a7aa68713c8a1d51d3d608aabda7b9256cf509ee/coordination/COORDINATOR_STATE.md) сохраняет C/D/E, прежние решения/риски, архивы и карту §10, включая [B.3](https://github.com/Vskurilov/goblin-survivors/blob/82cfdc5b922af684f90c844e765b584920e3b387/coordination/COORDINATOR_STATE.md) и [до CS](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md). Старые разделы только pinned SHA; DEV_LOG append-only. Не удалять единственные доказательства.

## 11. BOOTSTRAP для следующего чата

Первым PROJECT_ENTRYPOINT, затем fresh HEAD и канонические источники по действующему CONTINUITY_PROTOCOL §4; A/B/C/D активен: полные ENTRYPOINT/RULES/ROLES, четыре индекса (94/51/44/68 на исходном HEAD; проверить актуальные маркеры), свой STATE, детали задачи и полные применимые процедуры. При F читать полный CT и архивный протокол. Проверять HEAD повторно, отдельные game/base/candidate, ссылки и доказательства. Следующий шаг §7. Checkpoint/EMERGENCY HANDOFF/recovery по §§3,5,12–13. Не повторять неизвестную операцию. Не считать статический аудит CT PASS.
