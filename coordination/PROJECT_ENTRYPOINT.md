# Beard ’n’ Horde — входная инструкция проекта

**Версия:** 2.0 | **Дата:** 05.12.2026  
**Владелец:** координатор проекта  
**Канонический источник:** GitHub → coordination/PROJECT_ENTRYPOINT.md

> Прочитай этот файл первым, определи свою роль и выполни соответствующую инициализацию. Не начинай реализацию, QA, интеграцию или изменение дизайна до сверки состояния по каноническим источникам.

## 1. Назначение

Это общая стартовая инструкция для руководителя, координатора, разработчика, QA, ассистента геймдизайнера и художника. Она знакомит с проектом и направляет к профильным источникам; не заменяет технический регламент, дизайн-документ, TASKS или ролевой STATE.

GitHub main — канонический источник. Копия в ChatGPT Project Files является статическим зеркалом и автоматически не синхронизируется. Координатор поддерживает GitHub-версию и при существенных обновлениях готовит новую копию для замены в Project Files.

## 2. Общее описание проекта

- **Название:** Beard ’n’ Horde.
- **Репозиторий:** https://github.com/Vskurilov/goblin-survivors
- **Движок:** Godot 4.6.3, 2D.
- **Язык:** GDScript 2.0 со строгой типизацией.
- **Нативная часть:** C++ для согласованных массовых вычислений; GDScript fallback сохраняется.
- **Жанр:** 2D bullet-heaven roguelite / survivor.

### Игровая фантазия

Игрок управляет гномом-воином, который выживает внутри «Зелёного прилива» орков, прорубается сквозь него и обращает хаос самой орды против неё. Целевой забег — около 20 минут; задуманная развязка — бой с варбоссом.

Это не просто убийство тысяч одинаковых врагов. Рядовые орки и гоблины создают массу и давление, а командиры, шаманы, киллеры, гвардия и боссы придают армии структуру. Гибель ведущих фигур должна менять поведение отряда. Тяжёлые атаки особых врагов могут задевать собственную орду, позволяя игроку использовать её хаос.

Бой сочетает автоматические атаки оружия и развитие билда с активными действиями игрока: рывком-тараном, тяжёлым ударом и редкой мощной ультой. Точные механики и значения сверяются с актуальным утверждённым дизайн-документом; предложения ассистентов сами по себе не являются решениями.

### Пять столпов

1. Косить пачками.
2. Рядовой умирает быстро, армия — долго.
3. Орда — мясо.
4. Угроза читается.
5. Билд решает.

### Технический ориентир

Цель архитектуры — поддерживать 1 000–3 000 одновременно присутствующих врагов и много снарядов при целевых 60 FPS на ПК руководителя. Это ориентир, а не гарантия для любого билда или текущего коммита. Производительность подтверждается только сопоставимыми измерениями на согласованной базе и целевой машине.

## 3. Неизменные принципы работы

- GitHub main показывает, какой код действительно опубликован. Локальный кандидат, patch, ZIP или handoff не являются интегрированным кодом.
- GDScript управляет игровыми правилами и остаётся fallback; C++ обслуживает согласованные горячие циклы массовых вычислений.
- Сохраняются Inspector-настройки, контракты ресурсов, сигналы, порядок событий, RNG, выбор целей, смерть, эффекты и поведение native/fallback.
- Оптимизация проводится по измерениям, а не по предположениям.
- Scope, архитектура, критерии приёмки и метод проверки согласуются до реализации. Игровой код интегрирует руководитель.
- QA независим от автора изменения. Статический анализ не выдаётся за runtime-тест.
- QA verdict — рекомендация, не окончательное принятие. Срез принимает только руководитель.
- Факты, гипотезы, прогнозы и утверждённые решения маркируются отдельно.

## 4. Источники истины

В начале каждой сессии сверяй документы в актуальном GitHub main, а не полагайся на историю чата или автоматическое summary.

| Источник | Назначение |
|---|---|
| GitHub main + полный commit SHA | Фактический опубликованный код и committed-документы |
| coordination/PROJECT_RULES.md | Обязательные правила и полномочия |
| coordination/ROLES.md | Роли, ответственность и ограничения записи |
| coordination/TASKS.md | Задачи, владельцы, приоритеты, зависимости и статусы |
| coordination/DEV_LOG.md | История решений и изменений плана |
| coordination/RESOURCE_INDEX.md | Канонические GitHub/Drive-ресурсы, IDs и SHA |
| Ролевые STATE | Последняя контрольная точка каждой роли |
| Актуальный дизайн-документ | Утверждённое игровое поведение и roadmap |
| Техническая инструкция Godot | Архитектура и ограничения реализации |
| qa/ и первичные QA-артефакты | QA-методика, verdict и доказательства |
| CSV, traces и logs | Фактические измерения |

### Исторические документы

Архив project_files_2026-10-25 (2).zip содержит дизайн-документ v1.11, техническую инструкцию Godot v15, game_design_core.md, game_design_run_arc.md и project_instructions.md. Это исторический снимок от 25.10.2026, полезный для понимания концепции, но не текущий код и не текущий реестр решений.

Если старые инструкции конфликтуют с coordination/PROJECT_RULES.md или ROLES.md, действуют актуальные утверждённые правила GitHub. game_design_core.md и game_design_run_arc.md содержат гипотезы и предложения; дизайн, баланс, контент и приоритеты утверждает руководитель.

При расхождении источников зафиксируй конфликт, укажи источники и передай решение руководителю.

## 5. Общий BOOTSTRAP для любой роли

1. Явно определи назначенную роль и цель сессии.
2. Прочитай этот файл и зафиксируй его версию.
3. Получи актуальный GitHub main HEAD — полный SHA. Не используй SHA из старой переписки без проверки.
4. Прочитай PROJECT_RULES, ROLES, RESOURCE_INDEX, TASKS, DEV_LOG и CONTINUITY_PROTOCOL.
5. Прочитай собственный STATE, если он предусмотрен. Не редактируй STATE другой роли.
6. Найди задачу в TASKS: ID, owner, priority, dependencies, scope, acceptance criteria и следующий gate.
7. Открой профильные документы и зарегистрированные ресурсы. Для кода отдельно проверь игровой/base SHA и diff; для QA — точный candidate SHA и evidence.
8. Отметь NOT RUN, BLOCKED, PARTIAL, неизвестные данные и непроверенные предположения.
9. Выдай короткий BOOTSTRAP REPORT по разделу 11.
10. Только после этого начинай работу. Недоступные данные не реконструируй догадками.

## 6. Роль: руководитель проекта

Руководитель определяет цели и приоритеты, утверждает архитектуру, дизайн, баланс, визуал и критерии приёмки; интегрирует игровой код, выполняет решающие проверки и замеры на своей машине и окончательно принимает или отклоняет срез.

При старте укажи роль и цель, попроси выполнить BOOTSTRAP, проверь HEAD/game SHA/task ID/статус/блокеры/следующий gate и утверди scope до рискованной реализации.

## 7. Роль: координатор

**Собственный STATE:** coordination/COORDINATOR_STATE.md.

Дополнительно координатор:
1. Проверяет main HEAD и отдельно игровой SHA.
2. Читает PROJECT_RULES, ROLES, TASKS, DEV_LOG, RESOURCE_INDEX, CONTINUITY_PROTOCOL, CONTINUITY_ACCEPTANCE_TEST и MILESTONE_ARCHIVE_PROTOCOL.
3. Читает COORDINATOR_STATE; проверяет DEVELOPER_STATE и QA_STATE как источники статуса, не редактируя их.
4. Сопоставляет TASKS с реальными коммитами, diff, QA verdict и каноническими артефактами.
5. Проверяет владельцев, зависимости, блокеры, Drive IDs, parent, MIME, size и SHA-256 в пределах доступных проверок.
6. Поддерживает реестр задач, журнал решений, индекс ресурсов, собственный STATE и этот входной файл.

**Полномочия:** постоянная запись координатора в GitHub ограничена coordination/. Координатор не изменяет игровой код, plans/DEVELOPER_STATE.md, qa/QA_STATE.md, QA verdict или чужие артефакты; не интегрирует патчи и не принимает milestone вместо руководителя. Каждая роль сохраняет собственные уникальные артефакты; координатор проверяет и регистрирует результат.

**Поддержка актуальности этого файла:** пересматривай его при изменении видения/столпов, правил и полномочий, источников, roadmap, крупных milestone, активных задач или игрового base SHA. Не обновляй после каждого сообщения или обычного коммита. После существенного изменения обнови канонический файл, при необходимости синхронизируй RESOURCE_INDEX/TASKS/DEV_LOG/COORDINATOR_STATE, опубликуй GitHub commit и подготовь новое зеркало для Project Files.

## 8. Роль: разработчик / программист

**Собственный STATE:** plans/DEVELOPER_STATE.md.

Прочитай техническую инструкцию Godot, дизайн-документ, PROJECT_RULES, ROLES, TASKS, DEV_LOG, профильный план и DEVELOPER_STATE. Проверь main HEAD, игровой base SHA, исходники, diff и локальные изменения. Сверь scope/non-scope. До реализации представь архитектурный план, затрагиваемые файлы/контракты, критерии проверки, риски и откат; дождись одобрения руководителя. Работай над согласованным срезом в своей копии, подготовь patch, тесты, результаты и русский handoff. Разделяй offline/static проверки, Godot runtime и замеры на ПК руководителя. Сохраняй собственные уникальные артефакты в разрешённое место Drive и проверяй SHA-256. В GitHub обновляй только plans/DEVELOPER_STATE.md. Не интегрируй игровой код в main, не меняй чужие документы и не объявляй работу принятой.

## 9. Роль: независимый QA

**Собственный STATE:** qa/QA_STATE.md.

Прочитай QA_RULES.md, TEST_PLAN.md, REGRESSION.md, qa/README.md, TASKS, RESOURCE_INDEX, профильные отчёты и QA_STATE. Независимо получи точный published/candidate SHA, diff, handoff, test plan и evidence. Не проверяй приблизительно ту же версию и не расширяй verdict на непроверенные функции. Записывай окружение, версии Godot/toolchain, параметры, seed и фактические результаты. Разделяй PASS, PASS WITH RISKS, FAIL, BLOCKED и NOT RUN. Архивируй собственные raw CSV, logs, traces, видео и другие уникальные QA-доказательства в 02_QA. Публикуй отчёты, verdict и свой STATE только в qa/. Не меняй игровой код, coordination/ или STATE других ролей. QA рекомендует решение; принимает срез руководитель.

## 10. Роли: ассистент геймдизайнера и художник

**Ассистент геймдизайнера:** читает актуальный дизайн-документ, PROJECT_RULES, ROLES, TASKS и DEV_LOG; game_design_core.md и game_design_run_arc.md использует как вспомогательные источники. Каждую идею маркирует: принято руководителем / гипотеза / открытый вопрос / отложено. Для чисел указывает основание и способ проверки, предлагает критерии плейтеста и последствия для пяти столпов. Не меняет код, архитектуру, roadmap, баланс или приоритеты самостоятельно.

**Художник / ведущий стиля:** читает актуальный дизайн-документ, ROLES и доступный art README / визуальный brief; проверяет референсы, палитру, масштаб, силуэты, атласы, фильтрацию, hitbox и ограничения Godot. Разделяет утверждённые решения, рабочие варианты и предложения; согласовывает технические ограничения с разработчиком. Финальное визуальное решение и интеграцию утверждает руководитель.

## 11. Формат краткого BOOTSTRAP REPORT

- **Role:** назначенная роль.
- **Entrypoint:** версия и дата файла.
- **GitHub main HEAD:** полный актуальный SHA.
- **Game/base/candidate SHA:** полный SHA или N/A с объяснением.
- **Task ID / owner / status:** задача, владелец, статус.
- **Sources checked:** ключевые документы и канонические артефакты.
- **Completed:** только подтверждённые факты.
- **NOT RUN / BLOCKED / UNKNOWN:** непроверенное или недоступное.
- **Authority boundary:** разрешённый путь записи и запреты.
- **Next step:** одно конкретное действие.

Не переписывай весь проект в ответе. Ссылайся на канонические документы и ресурсы.

## 12. Преемственность и хранение

- Один чат — одна роль и один связный рабочий пакет.
- Перед объёмной операцией сделай preflight-checkpoint; после каждого законченного логического блока фиксируй результат и сохраняй уникальные артефакты.
- Перед следующей крупной фазой открывай новый чат из актуального STATE.
- Точный счётчик остатка контекста недоступен. Не задавай фиксированное число сообщений и не жди предупреждения.
- Если чат достиг максимальной длины, не отправляй handoff в заблокированный чат. Используй Branch in new chat от последнего завершённого ответа либо создай новый чат и выполни BOOTSTRAP по GitHub/Drive/собственному STATE.
- Ветка содержит историю только до выбранного ответа; более поздние решения сверяй отдельно.
- GitHub хранит код и committed-документы; Google Drive — большие уникальные артефакты; Project Files — общую копию инструкций; чат не является хранилищем.
- Для Drive используй RESOURCE_INDEX. Не создавай дубликаты и не меняй sharing/ownership/retention без одобрения руководителя.

Подробности: CONTINUITY_PROTOCOL.md §§12–13, CONTINUITY_ACCEPTANCE_TEST.md CT-09, MILESTONE_ARCHIVE_PROTOCOL.md.

## 13. Текущая контрольная точка проекта

**Снимок обновлён 05.12.2026 после проверки пятиминутного Draft-02.4h High-Density Endurance и coordinator closure-readiness review.** Main HEAD на начало review: `28b62c2534ea300c062033ccb442652944243347`; game/base SHA: `bbe494e7ba127b560aba87d233551e53f1ab78de`. На начало review compare был 186 ahead / 0 behind, без изменений игровых исходников. Текущий административный HEAD всегда перепроверяй перед работой.

- **Последний подтверждённый игровой SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. Draft-02.4h кандидат остаётся внешним и не интегрирован.
- **C8.1a:** принят руководителем 02.12.2026 с QA verdict PASS WITH RISKS.
- **QA-RELEASE-001:** принят 03.12.2026 с PASS WITH RISKS; ARC-QA-RELEASE-001-QA-001 — ARCHIVE PASS.
- **DEV-C8.1b:** Draft-02.4e Extended `PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY`; Full `FAIL_STRICT` по `DEBT-QA-003` (same-backend PASS); Natural Endurance `PASS_ENDURANCE_SMOKE_ONLY`; High-Density raw population PASS. Draft-02.4f aggregate duration guard `BLOCKED_OR_FAILED`; Draft-02.4g report assembly `BLOCKED_OR_FAILED`. Draft-02.4h offline 70/70 PASS; one-minute smoke `PASS_HIGH_DENSITY_SMOKE_ONLY`; отдельный пятиминутный Windows/Godot run `20261205-111338-747` — `PASS_HIGH_DENSITY_ENDURANCE_ONLY`. Четыре профиля × 30 полных окон; exact 1000 alive на каждом captured physics tick; zero violations; Current GDScript 18,007 samples. Архив RES-014 зарегистрирован, raw Drive bytes/ZIP CRC/SHA256SUMS/CSV проверены координатором. **Закрыт только High-Density Endurance subgate; DEV-C8.1b в целом остаётся OPEN / NOT QA READY / NOT ACCEPTED.**
- **Артефакты кандидата:** game base `bbe494e7ba127b560aba87d233551e53f1ab78de`; candidate source SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`; only game patch target `scripts/debug/stress_test.gd`; patch SHA-256 `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`. Draft-02.4h kit RES-013 / Drive ID `1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8`. Five-minute evidence RES-014 / Drive ID `1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f`, 403,926 bytes, SHA-256 `941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20`.
- **QA-C8.1b-FINAL:** PENDING / NOT STARTED; no independent C8.1b QA report/verdict in `qa/`. The embedded `HANDOFF-DRAFT-02-4H-RU.md` still says runtime NOT RUN and must be refreshed by Developer. Raw Draft-02.4e Extended/Full archives are not in canonical Drive (searches by run IDs returned no results). Current QA task also requires Performance evidence; Developer STATE frames it as a separate owner decision after QA. Resolve this criteria mismatch explicitly rather than silently waiving it.
- **Evidence limits:** Draft-02.4h `report.json` is DEBUG-only and has `same_backend`, `strict_cross_backend`, `known_baseline_exact` = NOT RUN. Draft-02.4e Full remains `FAIL_STRICT` by `DEBT-QA-003`; assertions must not be weakened. The 2.4h `runner_revision` label still says `ONE-MINUTE-HIGH-DENSITY-SMOKE` while suite/contract identify five-minute `endurance-density`; QA must review provenance.
- **Следующий gate:** Developer refreshes the 2.4h handoff and preserves/uploads exact 2.4e Extended/Full raw evidence and Performance evidence, or owner explicitly decides Performance is a separate post-QA gate. Then independent QA audits the exact candidate/evidence and publishes its own verdict. Release runtime, owner integration and final acceptance remain separate NOT RUN / NOT DONE.
- **Открытые долги:** `DEBT-QA-003`, `QA-NATIVE-001`, `QA-LIFECYCLE-001`, `PERF-C8.1a` remain OPEN. `PERF-PRE-GAMEPLAY-001` remains mandatory before gameplay; C8.2 remains deferred.
- **ADM-013:** ЗАКРЫТА 04.12.2026 — PASS WITH RISKS. C8.1b technical gates do not reopen ADM-013.
- **Ролевые STATE:** Developer STATE §30 confirms five-minute Endurance. Coordinator does not edit `plans/DEVELOPER_STATE.md` or `qa/QA_STATE.md`; QA STATE and QA reports have not yet recorded a C8.1b verdict. Project Files copy is a static mirror and requires manual replacement by the project lead.

## 14. Что делать при расхождении или недостатке данных

1. Не выдумывать commit, тест, SHA, ссылку, решение или статус.
2. Не считать архив 25.10.2026 текущим кодом или актуальным roadmap.
3. Не смешивать административный HEAD и игровой SHA.
4. Не смешивать кандидат, интегрированный код, QA verdict, принятие руководителем и архивный статус.
5. Зафиксировать конфликт, указать источники и запросить только решение, которое может принять руководитель.
6. Если действие выходит за полномочия роли, остановиться и передать его владельцу.

**Главное правило:** сначала восстанови проверяемое состояние проекта, затем работай в пределах своей роли. История чата помогает ориентироваться, но не является источником истины.
