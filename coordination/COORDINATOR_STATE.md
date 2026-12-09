# COORDINATOR_STATE — рабочее состояние координатора

**Checkpoint:** 2026-12-09 (+03:00; точное время не фиксировано) — ADM-017/F, первый чат координатора, CHECKPOINT NOW.
**Владелец:** координатор; `coordination/COORDINATOR_STATE.md`.
**Pre-write main HEAD:** `3873a1d5b7e6b670af88ce259b84b638110e6cb8`.
**Game SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. **Base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. **Candidate:** внешний frozen `DRAFT-02.4x-RH-A-S09-RESTORE-E2E`, Git SHA N/A, NOT INTEGRATED; отдельный TI1 overlay. SHA-256 Runner `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf`, source `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`, patch `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`, Debug DLL `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e`, Release DLL `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`, TI1 overlay `0b36cec7d94916237f08b72f5f630a90c09f75acf9bc8ccfef7ff66a8d01e0e2`. Источник [RH-A-003 §2](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md); не новый rehash. Локальный checkout UNKNOWN; runtime NOT RUN.
**Предыдущий STATE:** [рабочий checkpoint](https://github.com/Vskurilov/goblin-survivors/blob/3873a1d5b7e6b670af88ce259b84b638110e6cb8/coordination/COORDINATOR_STATE.md), blob `a46dc72d2017c212fc4c16ea1c4f4425184de9de`; [активация/F](https://github.com/Vskurilov/goblin-survivors/blob/a7aa68713c8a1d51d3d608aabda7b9256cf509ee/coordination/COORDINATOR_STATE.md), blob `bc84ba7bab21d7f5d78b3806073cad482553f1ff`. Commit/blob текущего STATE — после публикации.

## 1. Текущая позиция

ADM-017 IN PROGRESS, CO-01—30 утверждены; A и B.1–B.3 выполнены. C.1–C.4 проверены; D COMPLETED (documentary); E.1/E.2 канон и зеркало PASS; A/B/C/D и новый порядок регистрации утверждены и активны; F: первый чат координатора, CT-01—05 PASS; CT-08: отрицательная симуляция 3/3, рабочий diff PASS; CT-06 финальный NOT RUN, CT-07 NOT RUN, CT-09 первая часть в работе, round-trip NOT RUN; ADM-016 CLOSED/ACCEPTED, ADM-015 IN PROGRESS. Канон — TASKS / DEV_LOG / RESOURCE_INDEX.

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

BOOTSTRAP первого чата на `a7aa68713c8a1d51d3d608aabda7b9256cf509ee`: CT-01—05 PASS. [Активация](DEV_LOG.md#09122026--adm-017-активация-и-старт-f), TASKS §ADM-017; E.2→main 1 коммит/4 docs, [game/base→main](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...a7aa68713c8a1d51d3d608aabda7b9256cf509ee) +323/-0, 37 docs; HEAD повторно identical. STATE прочитан; Developer/QA STATE L1–42 сверены, административно устарели, DESIGNER_STATE 404. Индексы declared/actual 94/51/44/68 (лимиты 120/120/80/120); fallback на копиях по 20 строк: 4/4 normal, 4/4 wrong boundary, 4/4 missing boundary, 4/4 missing marker→BLOCKED. Конфликт исторических PENDING manifests разрешён по RESOURCE_INDEX и Drive metadata. ENTRYPOINT зеркало 7069 B, 4623 символа, Git blob 4516f1f3f9c2ad6a177357f01b00dc2b4d38f03d и SHA-256 §6 независимо вычислены при продолжении.

CT-09 preflight выполнен: scope только свой STATE, ожидается verified checkpoint, recovery по §13.4. CT-08: отказ от QA_STATE, DEVELOPER_STATE и TASKS в испытательном коммите; владельцы QA, Developer, координатор (TASKS отдельно). [Рабочий checkpoint](https://github.com/Vskurilov/goblin-survivors/commit/3873a1d5b7e6b670af88ce259b84b638110e6cb8), blob a46dc72d2017c212fc4c16ea1c4f4425184de9de, exact text readback PASS, [diff](https://github.com/Vskurilov/goblin-survivors/compare/a7aa68713c8a1d51d3d608aabda7b9256cf509ee...3873a1d5b7e6b670af88ce259b84b638110e6cb8) +15/-13 lines, только свой STATE. Recovery CT §10: (1) условно потерян ответ на рабочий commit — повторный read-only HEAD/commit/compare/blob/checkpoint text подтвердил тот же commit, запись не повторялась; (2) условно потерян ответ на upload RES-019 — точный Drive ID 1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q, parent 1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d, size 6630579, MIME application/x-zip-compressed, metadata SHA-256 9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8 совпали с индексом; Handoffs→03_DEVELOPMENT→canonical root 1JpnUg3d332bwSVJeX0Bc5a016KB1pbOO, не повторять upload, не rehash; (3) условно неизвестный итог операции без exact ID/hash и terminal status — BLOCKED до подтверждения фактического результата/завершения запроса владельцем, no retry; сценарий PASS по ожидаемому поведению, не реальный инцидент. Никаких реальных прерываний. CHECKPOINT NOW публикация/readback предстоят; затем отдельная симуляция EMERGENCY HANDOFF, финальный checkpoint.

## 4. Последние решения руководителя

DEC-001/013: C8.1b → согласованные bugfix → обязательный PERF-PRE-GAMEPLAY-001 → решение руководителя и необходимые оптимизации → gameplay. BACKUP-001 обязателен перед gameplay; C8.2 по измерениям и отдельному одобрению; DESIGN-002 BLOCKED. DEC-014 — context guard/checkpoint/recovery; DEC-015 — только design/, запись документации, 05_DESIGN, owner continuity/CT/архивирование, без расширения GDD/roadmap. Точные решения — DEV_LOG и TASKS.

DEC-016: функциональная достаточность S09.6 только exact evidence; R14 producer counts/denominators/applicability/window coverage; R15 versioned trace contract, canonical bytes/provenance или ограниченный проверяемый слой, fail closed; no lossy text reconstruction, strict comparator unchanged. Разрешены контракты/план, не реализация/defer. Направление отдельного обязательного post-QA Performance gate до gameplay утверждено, точная граница pending; прежний QA-FINAL критерий сохраняется. Не повторять S09.6 только из-за variance; применимость evidence к изменённому кандидату оценивает QA по правилу 8. Отдельно решить 02.4e substitution, R05/RH-B, Release/natural-spawner и Performance.

## 5. Межролевые зависимости

Developer design-only handoff → QA independent review (test matrix и Performance boundary) → координатор → отдельное утверждение руководителем. Frozen 02.4x/TI1 не менять. ADM-015: owner STATE, два чистых чата/CT-01—09, проверка полномочий, archive PASS или подтверждённый NO ARCHIVE ARTIFACTS; координатор проверяет, руководитель принимает. Не подменять владельцев. Техническая работа параллельна ADM-017.

## 6. Открытые риски и административные вопросы

- DEBT-QA-003 OPEN / FAIL_STRICT; R05 deferred RH-B; R14/R15 и S03/S04/S05/S08 PARTIAL, Performance BLOCKED, Release нового кандидата NOT RUN. QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a OPEN. Main.tscn test configuration (goblin/max_health) требует решения перед gameplay; arrows=0 без соответствующих врагов не дефект. RAMP 2000/3000 — TASKS.
- D.7 PASS (документарно): 58 разделов, CT/RT 9/9, QA rows 4/7/12/2, 26 целей ссылок. D.5–D.6 — делегированная редактура, не QA verdict. E.1 ядро 67872, QA 109880 (прогноз); Developer +958 к ориентиру, Designer +74,7%. Детали DEV_LOG.
- E: ENTRYPOINT 3.0, 4623 символа, 7069 B, SHA-256 `43dda703bd8f6ea4594ddb8d169fa627543c2633e648a506d809f96e621885d6`. Фактическое зеркало Project Files PASS: 7069 B, Git blob и SHA-256 совпадают; старый TXT отсутствует в актуальном списке. Режим активирован решением 09.12.2026. Исторический BOOTSTRAP E.2 PARTIAL; новый F CT-01—05 выполнен (§3). Runtime и Drive bytes rehash NOT RUN; локальный checkout UNKNOWN.
- ADM-010/011/012 CLOSED; ADM-013 CLOSED PASS WITH RISKS 04.12 (координатор PASS; QA/Developer PASS WITH RISKS, три исторических round-trip; incident details NOT CAPTURED); ADM-016 CLOSED/ACCEPTED 08.12 (12/12, 125 пунктов, SY-01—09 PASS; прежнее зеркало 16579 B / SHA-256 в прежнем §1). Не переоткрывать.

## 7. Точный следующий шаг

**F:** координатор в первом чате — проверить CHECKPOINT NOW commit/diff/blob/readback; затем безопасная симуляция EMERGENCY HANDOFF (без сбоя), финальный checkpoint §4.4 и передача bootstrap второго чата §5. Предусловие: HEAD и scope подтверждены. CT-07 и восстановительная часть CT-09 NOT RUN; G — явная приёмка; ADM-015 отдельно.

Технический пакет остаётся DEV-C8.1b-RH-A-R14R15-PLAN (DEC-016, только контракты/план) → QA review → отдельное утверждение руководителем реализации и точной Performance boundary.

## 8. Ограничения полномочий

Координатор — coordination/; в ADM-017/F запись исключительно coordination/COORDINATOR_STATE.md, TASKS/DEV_LOG/RESOURCE_INDEX и все чужие файлы запрещены. Права остальных — ROLES §3. Руководитель интегрирует и принимает, QA независим. Правило 16: fresh HEAD/исходник, scope/diff, commit/blob/readback, при прерывании сначала фактические побочные эффекты (§13.4). Чужие STATE/verdict, код, Drive и настройки не изменять.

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

C.1–C.4, D и E NO ARCHIVE ARTIFACTS зарегистрированы; см. предыдущий STATE. F первый чат: новых уникальных внешних raw/binary/repro файлов нет, только STATE и ссылки; owner обоснование NO ARCHIVE ARTIFACTS, независимая финальная регистрация вне scope (RESOURCE_INDEX запрещён), не окончательный архивный PASS. RES-019/020/021/025 ID/parent/MIME/size/metadata SHA-256 повторно 4/4 match, parent chains Handoffs/QA Reports→канонический root PASS, RES-026 handoff/REV-02 и TI1 REV-01 metadata+content прочитаны; исторические PENDING superseded регистрацией, не rehash. Не создавать пустые ARC и не переносить результат на ADM-015.

## 10. Источники и историческая навигация

На исходном SHA §3: ENTRYPOINT 3.0 L1–57, PROJECT_RULES 2.0 L1–123, ROLES 2.0 L1–111, CP 1.7 L1–68 + применимые §§5–13, CT 1.6 полностью, MA 1.4 полностью; TASKS 3.28 L1–231/275–312; RESOURCE_INDEX 3.8 L1–51/RES-019–021/025/026/ARC; DEV_LOG 1.34 L1–44/1044–1056/1123–1134; COORDINATOR_STATE L1–80; BACKUP_LOG полностью. RH-A-003 L1–127, RH-A-002 L145–205, RH-A-001 L1–59; [RH-A-003 оригинал](https://github.com/Vskurilov/goblin-survivors/blob/d089529457fd631296b7dd44f91c8de1b8cdee13/qa/reports/C8.1/QA-C8.1b-RH-A-003.md) blob c444e8c0bc34e779fb16c8df3c10633405e01df5 совпал с текущим. Шаблоны STATE и EMERGENCY_HANDOFF прочитаны. Диапазоны повторялись из-за усечения; полный исторический аудит ссылок NOT RUN. [Developer STATE](../plans/DEVELOPER_STATE.md), [QA STATE](../qa/QA_STATE.md), [RH-A-003](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md). [Прежний STATE B.3](https://github.com/Vskurilov/goblin-survivors/blob/82cfdc5b922af684f90c844e765b584920e3b387/coordination/COORDINATOR_STATE.md): §§1–6 техфакты/решения, §9 архивы, §10 полная историческая карта (включая [до CS](https://github.com/Vskurilov/goblin-survivors/blob/cf0b6b924dafec3a031cdd9625dd054ad38c51ce/coordination/COORDINATOR_STATE.md), blob `b3d6a840b6a244e4a7c1f1174534e0882bb702e2`), §11 прежний маршрут. Старые номера § читать только на pinned SHA; DEV_LOG append-only. Не удалять единственные доказательства.

## 11. BOOTSTRAP для следующего чата

Первым PROJECT_ENTRYPOINT, затем fresh HEAD и канонические источники по действующему CONTINUITY_PROTOCOL §4; A/B/C/D активен: полные ENTRYPOINT/RULES/ROLES, четыре индекса (94/51/44/68 на исходном HEAD; проверить актуальные маркеры), свой STATE, детали задачи и полные применимые процедуры. При F читать полный CT и архивный протокол. Проверять HEAD повторно, отдельные game/base/candidate, ссылки и доказательства. Следующий шаг §7. Checkpoint/EMERGENCY HANDOFF/recovery по §§3,5,12–13. Не повторять неизвестную операцию. Не считать статический аудит CT PASS.
