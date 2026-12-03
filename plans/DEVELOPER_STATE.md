# DEVELOPER_STATE — рабочее состояние разработчика

**Дата CHECKPOINT:** 2026-12-03 (DRAFT-01 подготовлен; точное время не зафиксировано)  
**Роль / владелец:** программист и соавтор / разработчик  
**Разрешённый путь записи:** `plans/DEVELOPER_STATE.md` — только этот файл  
**Административный HEAD до STATE-коммита:** `8c6e68ed408a0865fa5c83091a8860bd8cf92ba1`  
**Игровой SHA / base C8.1b:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**C8.1b candidate SHA:** N/A — локальный DRAFT-01, не коммит. **Patch SHA-256:** `1f45dd8bacee027df56192b76712586b4bc4198928e62d54803e8e92c0f7dc1c`  
**Предыдущий STATE:** [снимок до CHECKPOINT](https://github.com/Vskurilov/goblin-survivors/blob/8c6e68ed408a0865fa5c83091a8860bd8cf92ba1/plans/DEVELOPER_STATE.md), blob `b06b3583ae49f7bb73d33fcdc6c29f7020f4fd44`. SHA нового коммита сообщается после readback.

> CHECKPOINT: DEC-013 зарегистрирован координатором в TASKS v2.4; вариант B в реализации. Подготовлен локальный C8.1b DRAFT-01: единственный tracked diff scripts/debug/stress_test.gd; внешний Debug runner, strict comparator и RAMP CSV validator. Python selftest 11/11, проверка apply/reverse 255/255. Godot parse/runtime, PowerShell и независимый QA — NOT RUN. DRAFT не готов к интеграции, полный объём ещё не реализован. PERF-PRE-GAMEPLAY-001 — обязательная контрольная точка после C8.1b и согласованных исправлений багов до gameplay. C8.2 автоматически не запускать.

## 1. Текущая позиция

- C8.1a: ACCEPTED — PASS WITH RISKS, DEC-010, `bbe494e7ba127b560aba87d233551e53f1ab78de`. QA-001/002 закрыты.
- QA-RELEASE-001: CLOSED / ACCEPTED 03.12.2026 — PASS WITH RISKS по QA-RELEASE-001-002. ARCHIVE PASS по ARC-QA-RELEASE-001-QA-001 и QA-RELEASE-001-003.
- DEV-C8.1b / P1: BOOTSTRAP завершён, вариант B и уточнения согласованы руководителем в чате. В работе по DEC-013: DRAFT-01 подготовлен, требуется runtime проверка и завершение полного согласованного покрытия. Интеграция только руководителем, QA-C8.1b-FINAL ждёт окончательный кандидат и точный SHA.
- DEC-001 исторически: C8.1a/b → gameplay → оптимизация по измерениям. Последующее уточнение руководителя в чате: C8.1b → исправление багов и контрольные замеры → ревизия плана предыдущего разработчика по углублённой оптимизации → отдельное решение руководителя о необходимых работах → gameplay. C8.2 остаётся условным, не разрешён к реализации без измерений и отдельного решения.
- Не начинать игровую реализацию/изменения сцен, DLL, Inspector/resources, архитектуры, интеграцию или QA-003 без отдельного согласования.

## 2. Активная задача и найденный scope

В [TASKS v2.3](../coordination/TASKS.md) и [DEV_LOG](../coordination/DEV_LOG.md) DEC-012 первоначально разрешала только подготовку. После BOOTSTRAP руководитель отдельно согласовал вариант B и последующие уточнения в чате; Координатор зарегистрировал DEC-013 в [TASKS v2.4](../coordination/TASKS.md) на HEAD 8c6e68ed408a0865fa5c83091a8860bd8cf92ba1.

В исходном локальном C8.1a-handoff.md v2 от 02.12.2026 (24 753 bytes, SHA-256 `e98a5508b0387120e1101fcf83a5b83e7c24aeffd008549baeabbaf2440e5fdc`) §2 прямо записано: «Полная инфраструктура стресс-сцены — следующий срез C8.1b». §6: «Контент Main (тестовый кап/здоровье/пул) не трогаем до C8.1b». Эти строки дают направление, но не утверждают конкретные значения Main или перечень изменений. По восстановленной истории 02.12 прежний proposal — адаптация probe_rows_trace.gd, probe_stress_trace.gd, compare_ab.py, Windows PowerShell, mixed horde и состояния. Прямое отдельное одобрение точного перечня не найдено; DEC-001 утверждает порядок, не детальный scope.

GitHub tree (не truncated), code search и commit search: отдельный C8.1b handoff не найден; plans/ содержит только этот STATE. Library/вложения и RES-001 проверены; отдельного утверждённого C8.1b не обнаружено. Drive search C8.1b — пусто; Handoffs содержит ARCHIVE-FIX-01, Patches пуст. Не выдавать отсутствие результатов поиска за доказательство отсутствия всех возможных источников.

**Согласованный вариант B:** восстановление и актуализация внешнего A/B harness плюс изолированная конфигурация debug stress-сцены, Windows runner с fail-closed проверками, строгий comparator. Historical — фиксированный исторический пул, Current — фактический Spawner.enemy_pool, Custom — произвольный тестовый пул через Inspector/CLI; число типов не ограничивать шестью. Фиксировать настроенный пул, веса/порядок и фактическое участие. Interactive — поддерживаемые изменения параметров в процессе эксперимента (не обещать горячую смену backend/seed без безопасной переинициализации); Benchmark — неизменяемый snapshot условий, вмешательство аннулирует сопоставимость. GDScript fallback сохраняется; его возможное сокращение требует отдельного решения. Полная матрица A/B для затронутых общих/нативных контрактов, объём будущих проверок пропорционален изменениям, без ослабления утверждённых assertions. Обычная Main.tscn, gameplay, C++/DLL и ресурсы не изменяются; вопрос изменения production Main отделён. Отдельные QA-NATIVE-001, QA-LIFECYCLE-001, DEBT-QA-003 и PERF-C8.1a не закрываются автоматически. Handoff proposal 0.1 и уточнения согласованы. Локальный DRAFT-01 подготовлен; окончательный handoff и QA-ready кандидат ещё не готовы.

## 3. Последняя завершённая контрольная точка

[Compare game → main](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...e6c1bd5f9e3894dc4aaf561d3deb60798393e222): 80 ahead / 0 behind на момент BOOTSTRAP (81 ahead на e9df575781aff59c24497f4f1f70a517993b210f), 22 изменённых пути только coordination/, qa/ и plans/DEVELOPER_STATE.md. Игровых файлов в diff нет.

C8.1a принят на `bbe494e7ba127b560aba87d233551e53f1ab78de`; [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md). Исторический патч SHA-256 `5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e`, база `e832a45983b37111b5a9b1c45a5c92f6fbca97cd`. Не применять заново на bbe494e. Публикация 10 файлов и обе DLL подтверждены QA; сцены не затронуты. Release runtime и архивный readback впоследствии закрыты отдельными задачами. Старые состояния Runner v1/v2/v3 — исторические, не текущие инструкции.

## 4. Архитектура и контракты

- Horde — строки/пул, массовые вычисления HordeCore C++, правила и поведение GDScript. ShotsCore и fallback сохранить. Не менять формулы, RNG, порядок событий/сигналов, ограничения целей, эффекты, поколение/retire, Inspector/resources.
- C8.1a: coincident separation детерминированная, конечная, антисимметричная; _inactive = _dead OR _removed (включая free); потеря доступности цели увеличивает target_revision один раз; is_same — идентичность строки до retire, не активность. QA-001/002 исправлены; контракт одного gem при смерти при наличии ресурса/менеджера и нуля при despawn; полный per-target/callback набор ещё не подтверждён.
- QA-003: accepted debt, strict cross-backend parity FAIL; не сортировать/фильтровать события или row IDs, не отключать assertions, не менять порядок retire/hit.
- Текущий stress_test.gd прочитан на bbe494e: _ready() instantiates Main, задаёт native_core Horde/Shots до add_child; _setup_game() overrides HP/camera; _set_crowd() читает Spawner.enemy_pool из Main; _run_long_fight() наследует спавнер, cap опционален. _write_header() содержит окружение, seed, core/profile; _apply_cmdline() имеет существующие параметры, неизвестный scenario превращается в suite; _finish() quit без явного ненулевого кода даже при _abort. Это статические наблюдения и кандидаты для согласованного test-only scope, не новые дефекты игрового кода.
- Main.tscn на bbe494e: один тип в enemy_pool, max_alive=3000, max_health=9999999999999.0. StressTest scene: scenario=1, camera_zoom=0.2. Не менять эти настройки до явного решения. Цель отдельной тестовой конфигурации — независимость измерений от экспериментальных настроек Main, не изменение баланса.
- Исторический compare_ab.py использует SKIP/CLOSE и печатает ошибки без ненулевого exit; его старые исключения не переносить автоматически в strict parity. Старый shell runner/Linux и старые пробы адаптировать, не запускать без проверки.

## 5. Техническая база и артефакты

| Артефакт | SHA / статус | Источник |
|---|---|---|
| Game base | `bbe494e7ba127b560aba87d233551e53f1ab78de` | [GitHub](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) |
| Debug DLL | SHA-256 `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e` | FINAL, ранее проверена QA |
| Release DLL | SHA-256 `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2` | QA-RELEASE-001-002, ранее проверена QA |
| RES-001 | 63 921 425 B, SHA-256 `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e` — локальные bytes пересчитаны | [Drive](https://drive.google.com/file/d/1Ti6WXBs8owaL-mYvWN7fS3FtFDO_IG3Z/view) / RESOURCE_INDEX; исторический, не актуальный код |
| C8.1a handoff v2 | 24 753 B, SHA-256 `e98a5508b0387120e1101fcf83a5b83e7c24aeffd008549baeabbaf2440e5fdc` — локально прочитан/хеширован | C8.1a-handoff.md в текущем контексте; отдельного Drive ID не найдено |
| Historical test sources | RES-001: plans/stage3_horde_architecture.md, stage3_native_core_handoff.md, stage3_step0_stress_test_handoff.md; work/stage3/c5/probes/probe_rows_trace.gd, probe_stress_trace.gd, work/stage3/c4/tools/compare_ab.py, sum_timing.py, work/stage3/c5/tools/final_verify.sh | прочитаны релевантные части |
| Release Evidence ZIP | 16 884 311 B SHA-256 `d5ce29a1c9ce33d32a24fa8e6dceddcc26c45ce8155648d39e433bd5a13e844` | [Drive](https://drive.google.com/file/d/1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv/view), canonical registration |
| Runner Kit v4 ARCHIVE-FIX-01 | 4 622 844 B SHA-256 `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f` — локальный SHA подтверждён, Drive folder listing подтверждает ID | [Drive](https://drive.google.com/file/d/1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5/view) |
| C8.1b DRAFT-01 | ZIP 4 707 398 B, SHA-256 `dd7b60ded3f07076c4e961b03d1848f7df61ef3ab9acc6e63c9100c0b58e2d82` | `C8.1b-Developer-Draft-01.zip`, в чате; локальный архив, 19 entries, CRC PASS, SHA256SUMS 18/18, manifest 17/17; не Drive и не новый commit |
| Reference patch / source | Patch SHA-256 `1f45dd8bacee027df56192b76712586b4bc4198928e62d54803e8e92c0f7dc1c`; reference stress_test.gd SHA-256 `050ee97f0a6e40641aa32c7394fb951a52a9f5ce9e5ce9f786bef64b5e28d0c9` | DRAFT-01: scripts/debug/stress_test.gd, +340/-11; единственный tracked diff. DLL не пересобирались, их байты проверены по base |
| Handoff | SHA-256 `2780927ea3194fe1ea41c1f3a28d6bd1329e8b803c3b4bd350a681a9b74fb3c0` | HANDOFF-DRAFT-RU.md внутри ZIP, описывает ограничения и запуск draft; не финальный handoff |

## 6. Проверки и измерения

При BOOTSTRAP: GitHub HEAD/diff/tree, источники и статический анализ stress_test.gd / Main.tscn / stress_test.tscn на bbe494e, поиск Library/Drive/history, SHA-256 локальных RES-001, handoff и ARCHIVE-FIX-01. Новых игровых тестов, сборок, измерений или мутаций нет (NOT RUN). DLL заново не пересчитывались; прежние хеши приведены по QA. Результаты архива QA не выдаются за новый runtime.

Исторические результаты на ПК руководителя (Windows, Godot 4.6.3; QA независимо проверила артефакты, не повторяла Windows runtime): [QA-RELEASE-001-002](../qa/reports/RELEASE/QA-RELEASE-001-002.md). Release lifecycle positive/negative, все шесть trace Mixed/Pack/Mortal × Native/GDScript; каждый Release trace побайтно совпал со своим историческим Debug baseline. Mixed Native импортирован из v3, остальные пять исполнены v4. Strict cross-backend FAIL — известный QA-003, не waived в comparator. Reporting defect Runner coverage 1/6 при совпадении шести trace раскрыт QA; архивная коррекция не меняла Runner. Нового QA verdict не выдавалось.

По FINAL: separation component +16,9% (+0,255 мс) при 3000; matched RAMP и raw baseline/scene hashes остаются отдельной задачей. Не делать вывод о приросте FPS C8.1b, не смешивать fixed-fps headless функциональные сравнения и GUI performance. Обычный arrows=0 не дефект; synthetic PROJECTILES отдельный режим.

**DRAFT-01 фактически выполнено:** точный source clone из прежнего evidence, HEAD bbe494e, blob исходного stress_test.gd bb498b066460372f720a61d1509d71d62459d6b9 сверены с GitHub. Git archive 255 файлов, apply/check, reference byte equality, reverse/check и reverse: 255/255 исходных файлов совпали. DLL SHA-256 обе совпали с base; production Main, сцены, игровые ресурсы/C++ и прочие tracked файлы не изменены. Python compile и 11 test methods PASS: шесть исторических traces сверены по baseline manifest (6/6), strict cross-backend FAIL линии 286/1522/298, мутации state/event order/missing step/extra/truncation/CRLF/backend/coverage/seed/CSV/pool/count/NaN выявлены, restored PASS. CSV и log fixtures синтетические; не новые игровые измерения. Godot parse/import, runtime, Remote Inspector, PowerShell, A/B новые прогоны, QA — NOT RUN. Внешний runner только Debug, без Release module proof. Benchmark snapshot проверяется на границах окон, не обещает выявлять промежуточную обратимую мутацию или in-memory edits ресурсов. Historical pool — фиксированные пути, не полный исторический GUI baseline. В Long Fight alive_by_type на границе окна не доказывает участие всех умерших внутри окна.

## 7. Открытые вопросы, дефекты и долг

| ID | Статус / факт | Следующее действие |
|---|---|---|
| DEV-C8.1b | DEC-013, вариант B; DRAFT-01 локально, NOT QA READY | Runtime/parse, проверка live controls, расширение probe_stress_trace/sum_timing и покрытия всех сценариев, финальный handoff |
| QA-C8.1b-FINAL | Ожидает handoff/candidate | Независимый QA на точном SHA |
| DEBT-QA-003 | OPEN, accepted debt, strict FAIL | Отдельное решение, не исправлять скрытно |
| QA-NATIVE-001 | OPEN, C++ mutation/rebuild NOT RUN | Отдельная задача |
| QA-LIFECYCLE-001 | OPEN, per-target/callback неполное покрытие | Отдельная задача |
| PERF-C8.1a | OPEN, RAMP 2000/3000 | Сопоставимые условия и raw CSV |
| DOC-001 | Частично выполнена | Координатор + разработчик, отдельное право записи |
| PERF-PRE-GAMEPLAY-001 | P1, запланирована; обязательная по DEC-013 | После принятия C8.1b и согласованных bugfix, ревизия старого плана, сопоставимые измерения, решение руководителя и необходимые согласованные работы до gameplay |
| DEV-C8.2 | Отложен | По результатам PERF-PRE-GAMEPLAY-001 либо дальнейших PERF-001; отдельное решение scope |

## 8. Зависимости и передача

Руководитель согласовал вариант B и уточнения профилей/режимов. Координатору — зарегистрировать это согласование и дополнительную контрольную точку до gameplay в TASKS/DEV_LOG (developer STATE не заменяет реестр). QA — независимый аудит кандидата на точном SHA; приёмка руководителем. Прежние отдельные задачи и их владельцы сохраняются, объём исправления багов не расширяется автоматически.

**Обязательная контрольная точка после C8.1b:** после внедрения и исправления багов, до начала gameplay, перечитать оригинальный план предыдущего разработчика (исторические планы RES-001 и последующие C8.1/C8.2 материалы), сверить с фактическим кодом и актуальными CSV. Сопоставимые RAMP 1000/2000/3000, representative mixed, synthetic projectile stress отдельно от обычной нагрузки, mass death и измерения при необходимости; фиксировать окружение, фактическое число врагов/снарядов, seed, сцену/ресурсы, profiling on/off, mean/P99/max, долю кадров >16,67 мс, скорость симуляции, разбивку _act/core/separation/Shots/render и пики смертей. Проверить исторические bottlenecks и запас под новые механики. Подготовить ранжированные варианты с ожидаемым эффектом (прогноз отдельно от фактов), рисками, контрактами и тестами; руководитель отдельно решает, какие оптимизации необходимы до gameplay. Не назначать новый DEC/ID самостоятельно, не считать старые измерения актуальными, не обещать стабильные 60 FPS по mean. Не начинать C8.2 и не удалять fallback автоматически.

## 9. Точный следующий шаг

**Действие:** сначала проверить DRAFT-01 в изолированных копиях через Godot 4.6.3 Editor и Windows runner; локальный основной checkout не менять. Начать с py -3 tools/selftest.py и import/parse/smoke; проверить RAMP Historical/Current/Custom, native/GD, invalid empty Custom и восстановление, кириллические пути, фактическое участие типов; отдельная ручная проверка Interactive (pool/camera/threat, без горячей смены seed/backend, живые враги сохраняются). Завершить адаптацию probe_stress_trace.gd и sum_timing.py, покрытия PROJECTILES/MASS_DEATH/LOW_FPS/LONG и полную проверку snapshot/overhead. DRAFT-01 не интегрировать до полного согласованного handoff и runtime доказательств. **Исполнитель:** разработчик; руководитель выполняет локальные Windows проверки, QA независима. Критерий финального среза — утверждённые DEC-013 требования и отдельный verdict/приёмка. После принятия C8.1b и согласованных bugfix — PERF-PRE-GAMEPLAY-001 (см. §8) до gameplay, C8.2 только отдельным решением.

## 10. Границы полномочий

Единственный путь записи plans/DEVELOPER_STATE.md. Не менять игровые файлы/DLL/сцены, другие документы, QA assertions, архитектуру, приоритеты, чужой STATE, не интегрировать/force-push. После одобрения готовить кандидат отдельно, интеграция руководителем. Регрессии не скрывать; тесты не ослаблять; не менять C8.2 без измерений.

## 11. Milestone archive checkpoint

Предыдущий milestone QA-RELEASE-001: `ARC-QA-RELEASE-001-QA-001` = ARCHIVE PASS по RESOURCE_INDEX / DEV_LOG / QA-RELEASE-001-003. Developer Runner Kit v4 ARCHIVE-FIX-01, Drive ID `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5`, Handoffs, 4 622 844 B, SHA-256 указан в §5; QA/coordinator raw readback: CRC 20/20, SHA256SUMS 19/19, root manifest 18/18, baseline 6/6, source 5/5. Original v4 `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ` сохранён; manifest rev02 [Drive](https://drive.google.com/file/d/1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK/view). Новых загрузок/перезаписей, изменений sharing/ownership/retention нет. DEV-C8.1b: milestone ещё не завершён; локальный DRAFT-01 ZIP/patch/handoff создан, архивирование итоговых уникальных артефактов — ARCHIVE PENDING. Новых Drive uploads нет.

## 12. Источники проверены

На `e6c1bd5f9e3894dc4aaf561d3deb60798393e222`: [PROJECT_RULES](../coordination/PROJECT_RULES.md), [ROLES](../coordination/ROLES.md), [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md), [TASKS v2.3](../coordination/TASKS.md) blob `d7694dc010ba5c89cf8402ab0006f21559d66f5c`, [DEV_LOG](../coordination/DEV_LOG.md), [COORDINATOR_STATE](../coordination/COORDINATOR_STATE.md), [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md) blob `50bbd4196c42f87b206ee3a72d9af927487f0e72`, [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md), [QA-C8.1AB-001](../qa/reports/C8.1/QA-C8.1AB-001.md), [QA-C8.1AB-002](../qa/reports/C8.1/QA-C8.1AB-002.md), [QA-RELEASE-001-002](../qa/reports/RELEASE/QA-RELEASE-001-002.md), [QA-RELEASE-001-003](../qa/reports/RELEASE/QA-RELEASE-001-003.md), STATE template. Точный код stress_test.gd, stress_test.tscn и Main.tscn на game SHA; RES-001 и C8.1a handoff в §5. 

**Недоступно/не подтверждено:** финальный handoff/QA-ready candidate C8.1b, точные будущие параметры оптимизаций; production Main остаётся неизменной, полный новый runtime/benchmark/mutation evidence (NOT RUN). Не объявлять весь проект проверенным или архивную приёмку новым тестом. Следующий BOOTSTRAP сверяет HEAD и game SHA отдельно.
