# Beard ’n’ Horde — входная инструкция

**Версия:** 2.5 | **Дата:** 08.12.2026 | **Владелец:** координатор.
**EP-01—EP-12 утверждены руководителем.** Прочитай этот файл первым.

## 1. Точка входа

Канон: [GitHub main](https://github.com/Vskurilov/goblin-survivors) → [coordination/PROJECT_ENTRYPOINT.md](https://github.com/Vskurilov/goblin-survivors/blob/main/coordination/PROJECT_ENTRYPOINT.md). Project Files — статическое зеркало, не источник текущего состояния. Получи fresh HEAD, сравни версию и текст зеркала с GitHub на закреплённом SHA; при различии используй GitHub. Если канон недоступен, обозначь BLOCKED/UNKNOWN, не начинай рискованную работу по старому снимку.

Предыдущая [v2.4](https://github.com/Vskurilov/goblin-survivors/blob/91a3cc83fc15b99d44f2aacc925a367606858d31/coordination/PROJECT_ENTRYPOINT.md) сохранена (blob `b2edaa7137b738de889c3922a22a8dfc1303d756`). Эта инструкция маршрутизирует работу; не заменяет правила, дизайн, TASKS, STATE и первичные доказательства. История чата и summary не являются источниками истины.

## 2. Проект

Beard ’n’ Horde — 2D bullet-heaven roguelite / survivor, Godot 4.6.3, строго типизированный GDScript 2.0; C++ для согласованных массовых горячих циклов, GDScript fallback сохраняется. Гном-воин выживает в «Зелёном приливе» орков и использует хаос структурированной орды против неё. Ориентир забега — около 20 минут, развязка с варбоссом. Автоатаки, развитие билда и активные действия — по утверждённому дизайну.

Пять столпов:
1. Косить пачками.
2. Рядовой умирает быстро, армия — долго.
3. Орда — мясо.
4. Угроза читается.
5. Билд решает.

Цель: 1000–3000 врагов и много снарядов при 60 FPS на ПК руководителя, не гарантия; подтверждать сопоставимыми измерениями. Inspector, контракты ресурсов, сигналы, порядок событий, RNG, выбор целей, смерть, эффекты и native/fallback сохранять по PROJECT_RULES. RES-001 (архив 25.10.2026: GDD v1.11, Godot v15, core/run arc, прежние инструкции) — исторический источник, не текущий код/roadmap. Гипотезы не решения; уточнения дизайна утверждает руководитель.

## 3. BOOTSTRAP — один раз на закреплённом SHA

1. Определи назначенную роль и цель, открой PROJECT_ENTRYPOINT первым; затем получи полный main HEAD и сверяй канонический файл на этом SHA.
2. **A — общие обязательные источники:** [PROJECT_RULES](PROJECT_RULES.md), [ROLES](ROLES.md), [RESOURCE_INDEX](RESOURCE_INDEX.md), [TASKS](TASKS.md), [DEV_LOG](DEV_LOG.md), [CONTINUITY_PROTOCOL](CONTINUITY_PROTOCOL.md). Читай каждый один раз; TASKS — задачи/критерии, RESOURCE_INDEX — IDs/хеши, DEV_LOG — решения/история. Не подменяй чтение старым summary.
3. **DEV_LOG INDEX (DL-11):** ограниченное чтение утверждено, но вводится после согласованной синхронизации CONTINUITY_PROTOCOL, CT и применимых профильных требований. До неё соблюдать действующие требования чтения. На HEAD ревизии индекс — [L1–49](https://github.com/Vskurilov/goblin-survivors/blob/91a3cc83fc15b99d44f2aacc925a367606858d31/coordination/DEV_LOG.md#L1-L49), 7031 символ. После синхронизации получай актуальные строки до `BOOTSTRAP INDEX END` включительно на закреплённом SHA; не загружай историю без необходимости. Предлагаемое поле INDEX_END_LINE требует отдельной правки DEV_LOG; пока проверяй marker в ограниченных диапазонах (END в первых 80 строках). Если индекс отсутствует, устарел или противоречит источникам, читай нужную историю и первичные записи; при невозможности подтвердить обязательное — BLOCKED. Не считай индекс доказательством приёмки.
4. **B — профиль роли:** прочитай применимые регламенты и собственный STATE (§4), определи Task ID, owner, priority, зависимости, scope/non-scope, критерии, последний подтверждённый результат и gate.
5. **C — материалы задачи:** открывай только относящиеся к работе первоисточники, но не пропускай обязательные контракты, тест-план и evidence. Отдельно проверь game/base/candidate identity, diff, локальное состояние при доступе, версии и SHA-256 ресурсов. Историю и чужие STATE читать по необходимости.
6. Повтори проверку HEAD; при изменении сверяй diff и затронутые источники. Не смешивай снимки без объяснения. Отметь NOT RUN/BLOCKED/PARTIAL/UNKNOWN; выдай короткий отчёт (§6).
7. Начинай только согласованную работу без критических блокеров. Scope, архитектура, критерии и метод проверки — до реализации; не повторяй завершённое.

Уровни A/B/C устраняют дублирование, не отменяют действующие обязательные источники. Изменение обязательности профильного чтения — после синхронизации; для технической/дизайн-работы применимые документы обязательны.

## 4. Роли, профиль и полномочия

| Роль | Собственный STATE / профиль B | Постоянная запись GitHub |
|---|---|---|
| Руководитель | STATE не требуется; применимые источники задачи | Весь репозиторий |
| Координатор | [COORDINATOR_STATE](COORDINATOR_STATE.md), [CT](CONTINUITY_ACCEPTANCE_TEST.md), [Archive protocol](MILESTONE_ARCHIVE_PROTOCOL.md) | `coordination/` |
| Developer | [DEVELOPER_STATE](../plans/DEVELOPER_STATE.md), применимые инженерные инструкции/план | Только `plans/DEVELOPER_STATE.md` |
| QA | [QA_STATE](../qa/QA_STATE.md), [QA_RULES](../qa/QA_RULES.md), [TEST_PLAN](../qa/TEST_PLAN.md), [REGRESSION](../qa/REGRESSION.md), [QA README](../qa/README.md) | `qa/` |
| Геймдизайнер | [design README](../design/README.md), [DESIGN_RULES](../design/DESIGN_RULES.md), `design/DESIGNER_STATE.md` (owner creates), архивный протокол; CT при ADM-015 | Документация `design/` |
| Художник | Актуальное визуальное задание, применимые дизайн/визуальные источники; STATE не утверждён | Не делегировано |

- Руководитель утверждает план, scope, архитектуру, критерии, дизайн/баланс/контент/визуал; интегрирует код, проводит решающие замеры и принимает срез.
- Координатор сверяет задачи, решения, фактические commits/diff, независимые verdict и архивы; чужие STATE/отчёты только читает, проверяет и регистрирует owner-артефакты, не подменяет владельцев. BACKUP_LOG и другие STATE — по задаче.
- Developer: до реализации прочитай применимые Godot instruction, утверждённый дизайн, код и план; предложи архитектуру, файлы/контракты, тесты, риски, откат, дождись одобрения. Эталонный кандидат, patch, тесты, русский handoff; static/offline ≠ runtime. Локальные изменения не затирать. Свои артефакты — 03_DEVELOPMENT/Patches, DLL, Handoffs. Код в main не интегрировать.
- QA: независимо сверяй exact candidate, diff, handoff, test plan, отчёты и raw evidence; фиксируй окружение, параметры/seed, область verdict и непроверенное. Новые/изменённые тесты и критические контракты — sensitivity positive/negative/restored по правилу 8. QA рекомендует, не принимает. Свои уникальные evidence — 02_QA.
- Геймдизайнер: утверждённый дизайн и последующие решения, пять столпов, гипотезы/открытые вопросы отдельно, основания чисел и плейтест. DEC-015 только четыре пункта: design/, право записи документации design/, Drive 05_DESIGN (RES-017), BOOTSTRAP/STATE/CT-01—09/архивирование (RES-018 workspace). ADM-015 IN PROGRESS; [шаблон](templates/DESIGNER_STATE_TEMPLATE.md), owner STATE, два чистых чата, CT, coordinator verification и решение руководителя до READY. Не мигрировать GDD, не создавать дополнительные Drive-папки/статусы, не менять roadmap, баланс, контент, gates. DESIGN-002 не открывать до действующих условий.
- Художник: согласованные визуальные материалы, силуэты, палитра, масштаб, атласы, фильтрация и ограничения Godot; технические вопросы с Developer. Отдельное каноническое хранилище/STATE/права не утверждены.

Организационные права не ACL. Не менять чужие STATE, QA verdict, историю или код за пределами прав; не удалять файлы без решения. Явное поручение может сузить scope. Публикация: fresh HEAD, исходный файл, разрешённый diff, commit/diff/blob/readback по правилу 16.

## 5. Текущее направление — навигация, не STATE

Сверка 08.12.2026, pre-write HEAD `91a3cc83fc15b99d44f2aacc925a367606858d31`, game/base `bbe494e7ba127b560aba87d233551e53f1ab78de`. Проверять заново; внешний кандидат не интегрирован.

C8.1a и QA-RELEASE-001 приняты PASS WITH RISKS; RES-014 scoped PASS WITH RISKS только для five-minute DEBUG fixed-density Endurance. RH-A-002 independent BLOCKED, S09.6 Developer PASS_WITH_ENVIRONMENT_VARIANCE (raw wrapper BLOCKED_OR_FAILED), TI1 Developer PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY. Следующий QA follow-up RES-019—021, proposed QA-C8.1b-RH-A-003 NOT RUN; Developer manifest revision S09.6 и TI1. QA-C8.1b-FINAL PARTIAL/PENDING/BLOCKED, DEV-C8.1b OPEN/NOT ACCEPTED; DEBT-QA-003 FAIL_STRICT, R14/R15 PARTIAL, Performance BLOCKED. Не отменять gates; решения о defer, замене 02.4e evidence, RH-B и Release/natural-spawner/Performance scope — отдельно руководителем.

DEC-013: C8.1b → согласованные bugfix → обязательный PERF-PRE-GAMEPLAY-001 → решение и необходимые оптимизации → gameplay; BACKUP-001 перед gameplay, C8.2 по измерениям и отдельному одобрению, DESIGN-002 BLOCKED. Детали — TASKS и ролевые STATE, не дублировать. ADM-013 CLOSED PASS WITH RISKS; ADM-015 IN PROGRESS; ADM-016: 11/12 основных документов проверены до этой редакции, 9/12 зарегистрированы в TASKS v3.14; 12-й — после readback. ADM-017 и новые эксплуатационные CT NOT RUN. Техническая работа и административная ревизия не блокируют друг друга без основания.

## 6. BOOTSTRAP REPORT

Role / Entrypoint version (mirror vs canonical) / full HEAD / separate game-base-candidate SHA или N/A с причиной / Task ID-owner-priority-status-scope-gate / Sources checked (SHA/RES IDs) / Completed with evidence / NOT RUN-BLOCKED-PARTIAL-UNKNOWN / Authority boundary / один Next step с предусловием. Не пересказывать весь проект.

## 7. Преемственность, хранение и сопровождение

Один чат — одна роль/пакет. Preflight перед крупной работой, checkpoint после логического блока, немедленно сохранять уникальные материалы; обновлять собственный STATE, не дописывать историю. Перед новой крупной фазой — новый чат. CHECKPOINT NOW / CHECKPOINT ADVISED / EMERGENCY HANDOFF и recovery по CONTINUITY_PROTOCOL §§12–13, CT-09. Точный остаток контекста и гарантированное предупреждение недоступны; при блокировке branch от последнего завершённого ответа либо new chat, сверить последующие решения и фактические side effects до повтора операции.

GitHub — код/документы/STATE; Drive — owner-артефакты по RESOURCE_INDEX и архивному протоколу (SHA, manifest, coordinator validation/registration; не менять sharing/ownership/retention, не дублировать/удалять); чат не хранилище. Отделять technical result, QA verdict, integration, acceptance и archive closure. При конфликте сверить первоисточники, обозначить неопределённость, передать владельцу/руководителю; не выдумывать факты.

**Синхронизация (план EP-10/11, отдельное согласование записи):** CONTINUITY_PROTOCOL §4, CT-01 и шесть bootstrap/round-trip prompts, DEV_LOG INDEX (точная граница и режим чтения), RESOURCE_INDEX RES-010/исторические ссылки/RES-024 identity, TASKS ADM-014/016/017 и ссылки, COORDINATOR_STATE следующий шаг; проверить PROJECT_RULES/ROLES, owner DESIGN_RULES/QA_RULES и шаблоны/примеры в ADM-017. Не переписывать QA-отчёты или историю. До синхронизации не ослаблять действующие процедуры. После неё координатор готовит точное зеркало опубликованного файла, руководитель вручную заменяет Project Files, новый чат сверяет версию и Git blob. Не перезагружать RES-001 ради зеркала. Сопровождать entrypoint при значимом изменении, не после каждого сообщения.

EP-01—12: только данный файл; commit/diff/readback фиксировать после публикации, регистрация и итоговая сверка ADM-016 отдельно. Не закрывать ADM-016 или технические gates этим checkpoint; новый round-trip NOT RUN.
