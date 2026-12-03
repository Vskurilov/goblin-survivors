# DEVELOPER_STATE — рабочее состояние разработчика

**Дата CHECKPOINT:** 2026-12-03 (Draft-02.4 подготовлен; точное время checkpoint не зафиксировано)  
**Роль / владелец:** программист и соавтор / разработчик  
**Разрешённый путь записи:** `plans/DEVELOPER_STATE.md` — только этот файл  
**Административный HEAD до STATE-коммита:** `a79bf8549d40d350b98570e87b555fbf5b80fec1`  
**Игровой SHA / base C8.1b:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**C8.1b candidate SHA:** N/A — локальный DRAFT-02.4, не коммит. **Patch SHA-256:** `50bf0a6e0c48716b1f3ee5646efa6c30e6a1b1b686a2da39a9106048061046e3`  
**Candidate blob `scripts/debug/stress_test.gd`:** `47014fd59263ef763c310bf367f5edf9cd635b6b`. **File SHA-256:** `7ab04d65364331abd949463868b17584616d5145b38ad893de4172ae0fea181f`.  
**Предыдущий STATE:** [снимок до CHECKPOINT](https://github.com/Vskurilov/goblin-survivors/blob/a79bf8549d40d350b98570e87b555fbf5b80fec1/plans/DEVELOPER_STATE.md), blob `10ac844c9cf8d2586705b3cbf349e0ee3ffd405a`. SHA нового STATE-коммита сообщается после readback.

> CHECKPOINT: руководитель согласовал Draft-02. Подготовлен полный локальный Runner Kit DRAFT-02.4 (02.1 extended stress, 02.2 Interactive, 02.3 CSV analytics/overhead, 02.4 unified Runner/full regression/endurance). ZIP 4,660,180 B, SHA-256 `d73ed5a8ec521cf806a66acdcfd621f7575e06459570cb4ea86abc5122de30c5`, 27 entries, CRC PASS, SHA256SUMS 26/26, manifest 25/25. Python offline tests 32/32 PASS; patch apply/reverse and exact restoration PASS. Windows PowerShell/Godot runtime NOT RUN. Единственный игровой patch target — `scripts/debug/stress_test.gd`; нет интеграции, игрового коммита, изменения DLL/C++/Main. Пакет находится в текущем чате, не в Drive. Требуется сначала Windows Mode extended, затем performance/endurance/full и независимый QA. QA-003 остаётся строгим FAIL. PERF-PRE-GAMEPLAY-001 сохраняется; C8.2 автоматически не запускать.

## 1. Текущая позиция

- C8.1a: ACCEPTED — PASS WITH RISKS, DEC-010, `bbe494e7ba127b560aba87d233551e53f1ab78de`. QA-001/002 закрыты.
- QA-RELEASE-001: CLOSED / ACCEPTED 03.12.2026 — PASS WITH RISKS по QA-RELEASE-001-002. ARC-QA-RELEASE-001-QA-001 — ARCHIVE PASS.
- DEV-C8.1b / P1: BOOTSTRAP завершён, вариант B и Draft-02 согласованы руководителем. Draft-02.1 прошёл локальные offline checks и ранее подготовленное SETUP-FIX-02 — Windows Debug smoke на ПК руководителя; Draft-02.4 — новый полный локальный кандидат, runtime NOT RUN. Интеграция только руководителем; независимый QA C8.1b ещё не начинался.
- DEC-001 с уточнением DEC-013: C8.1b → исправление багов отдельными согласованными срезами → обязательная ревизия исторического плана углублённой оптимизации и измерения PERF-PRE-GAMEPLAY-001 → отдельное решение руководителя о необходимых работах до gameplay → только затем разработка геймплея. C8.2 остаётся условным.
- Не начинать игровую реализацию/изменения сцен, DLL, Inspector/resources, архитектуры, интеграцию или QA-003 без отдельного согласования.

## 2. Активная задача и согласованный scope

В [TASKS v2.4](../coordination/TASKS.md) зарегистрирован DEV-C8.1b по DEC-013. Вариант B согласован: восстановить/актуализировать внешний A/B harness и отдельную debug stress-конфигурацию, не менять production Main, gameplay, C++, DLL и игровые ресурсы. Historical — фиксированный пул, Current — фактический Spawner pool, Custom — произвольный пул без ограничения шестью типами. Фиксировать конфигурацию и фактическое участие. Benchmark — immutable snapshot; live changes в нём запрещены. GDScript fallback сохраняется. Strict parity и QA assertions не ослабляются.

**Согласованный Draft-02 включает четыре внутренних этапа:**
- **02.1 Extended Stress:** RAMP, PROJECTILES, MASS_DEATH, LOW_FPS, LONG_FIGHT; валидаторы состава/окон/счётчиков.
- **02.2 Interactive:** изменение целевого числа врагов/стрел, пула, штатного спавнера/cap, threat, камеры, здоровья и profiling в Remote Inspector. Изменения применяются между sample windows. Уменьшение использует Horde.remove, без смерти/kill/XP/gem. Backend/seed/scenario требуют нового запуска.
- **02.3 Analytics/overhead:** CSV analyzer, raw tick-frame sidecar, точные глобальные P50/P95/P99/max, weighted mean, game speed, доли кадров >16.67/>33.33 ms. Парные profiling OFF/ON измерения, не pass/fail threshold.
- **02.4 Runner/regression/endurance:** режимы extended/full/performance/endurance/all; full сохраняет strict comparator; LONG_FIGHT 5–30 минут.

Draft-02.4 — локальный кандидат, не означает завершение C8.1b. Его scope и детали зафиксированы в `HANDOFF-DRAFT-02-4-RU.md` внутри ZIP. Не реконструировать дальнейший scope по догадкам; дополнительные изменения согласовывать.

## 3. Последняя завершённая контрольная точка

Административный HEAD до текущего STATE — `a79bf8549d40d350b98570e87b555fbf5b80fec1`; игровой SHA остаётся `bbe494e7ba127b560aba87d233551e53f1ab78de`. Ветка main после C8.1a содержит административные записи; игровой код в этом checkpoint не публиковался.

Предыдущее Windows evidence SETUP-FIX-02 подтверждало Godot 4.6.3 Editor Debug: import/parse, lifecycle positive/negative/restored, 12 trace runs, RAMP smoke и extended stress smoke на малой нагрузке. Same-backend PASS; strict cross-backend FAIL на известном QA-003; 12 трасс совпали с шестью историческими baseline. Это историческое доказательство Draft-02.1/SETUP-FIX-02, не runtime доказательство нового Draft-02.4.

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
| Base stress blob | `bb498b066460372f720a61d1509d71d62459d6b9` | точный файл на game base |
| Candidate stress blob | `47014fd59263ef763c310bf367f5edf9cd635b6b` | Draft-02.4 reference |
| Draft-02.4 patch | 44,236 B; SHA-256 `50bf0a6e0c48716b1f3ee5646efa6c30e6a1b1b686a2da39a9106048061046e3` | ZIP, полный patch от bbe494e |
| Candidate stress_test.gd | 74,802 B; SHA-256 `7ab04d65364331abd949463868b17584616d5145b38ad893de4172ae0fea181f` | ZIP/reference/stress_test.gd |
| Draft-02.4 ZIP | 4,660,180 B; SHA-256 `d73ed5a8ec521cf806a66acdcfd621f7575e06459570cb4ea86abc5122de30c5`; 27 entries, CRC PASS, SHA256SUMS 26/26, manifest 25/25 | [локальный комплект в чате](sandbox:/mnt/data/C8.1b-Developer-Draft-02-4.zip), Drive upload отсутствует |
| Handoff | `HANDOFF-DRAFT-02-4-RU.md` | внутри ZIP |
| Debug DLL | SHA-256 `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e` | C8.1a FINAL / ранее QA-проверена |
| Release DLL | SHA-256 `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2` | QA-RELEASE-001-002 / ранее QA-проверена |
| RES-001 | 63,921,425 B; SHA-256 `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e` | [Drive](https://drive.google.com/file/d/1Ti6WXBs8owaL-mYvWN7fS3FtFDO_IG3Z/view), исторический |
| C8.1a handoff v2 | 24,753 B; SHA-256 `e98a5508b0387120e1101fcf83a5b83e7c24aeffd008549baeabbaf2440e5fdc` | локально прочитан/хеширован |
| QA-RELEASE-001 evidence | SHA-256 `d5ce29a1c9ce33d32a24fa8e6dceddcc26c45ce8155648d39e433bd5a13e844` | [Drive](https://drive.google.com/file/d/1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv/view) |
| Runner Kit v4 ARCHIVE-FIX-01 | 4,622,844 B; SHA-256 `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f` | [Drive](https://drive.google.com/file/d/1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5/view), ARCHIVE PASS |
| DRAFT-01 / RUNNER-FIX-01 / SETUP-FIX-02 / DRAFT-02.1 | исторические локальные ревизии и evidence | сохраняются; DRAFT-02.4 заменяет их как текущий кандидат, старые файлы не удалять/не перезаписывать |

**Состав Draft-02.4:** PowerShell Runner; Python run_ab/validators/analyzer/selftests; Interactive runtime probe; historical parity probe и шесть baseline traces. Полный patch содержит единственный diff path `scripts/debug/stress_test.gd`. `Main.tscn`, `stress_test.tscn`, `project.godot`, `horde.gd`, `shots.gd`, C++ source, Debug/Release DLL, resources, historical probes/baselines не являются patch targets.

## 6. Проверки и измерения

**Draft-02.4 локальные проверки (Linux, Python 3.13):**
- `selftest.py` 12/12; `test_extended.py` 6/6; `test_analysis.py` 6/6; `test_interactive.py` 8/8. Всего 32/32 offline Python tests PASS.
- `python -m py_compile tools/*.py`, `run_ab.py --help`, `verify_kit()`: PASS; 26 контрольных записей.
- `analyze_csv.py` compatibility smoke на предыдущем Draft-02.1 CSV: PASS; без raw sidecar анализатор не заявляет точные глобальные percentiles.
- `validate_profile_capture` на ранее полученном Native Profile CSV: PASS.
- Точный base blob `bb498b...`; patch apply/check и byte comparison candidate reference — PASS; reverse/check и actual reverse восстановили исходный base blob — PASS; `git diff --check` — PASS. Patch path list — только `scripts/debug/stress_test.gd`.
- ZIP CRC PASS; SHA256SUMS 26/26; manifest inventory 25/25.
- Это статические/offline проверки, не Godot runtime.

**Не выполнено для Draft-02.4:** Windows PowerShell execution, Godot import/parse/runtime, Interactive Native/GDScript probe, extended smoke повторно, performance overhead runs, LONG_FIGHT endurance, full trace regression, Release runtime, independent QA. Не объявлять новый пакет PASS до этих проверок.

**Ранее выполнено на Windows (только Draft-02.1/SETUP-FIX-02):** Godot 4.6.3 Editor Debug, import/parse, lifecycle positive/negative/restored, 12 trace runs, пять RAMP profiles и extended smoke на 12/24 врагах. Strict cross-backend FAIL на QA-003; same-backend PASS; historical traces exact. Это не доказывает новые интерактивные изменения, производительность 1000–3000 врагов, overhead или endurance. 

**Режимы нового Runner:**
- `extended`: предыдущие extended smoke + Interactive runtime probe Native/GDScript; ожидаемый статус `PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY`.
- `performance`: RAMP 1000/2000/3000, profiling OFF/ON, Native/GDScript, 3 повтора; результат измерительный, без PASS/FAIL threshold.
- `endurance`: LONG_FIGHT 5–30 минут, Historical/Current × Native/GDScript, окна 10 секунд.
- `full`: lifecycle + A/B/D/C strict trace regression + extended/Interactive. QA-003 остаётся FAIL; не подавлять и не считать общим PASS.
- `all`: все наборы в одном evidence bundle; может завершиться exit 1 из-за strict QA-003.

Результаты Draft-02.1: separation +16,9% (+0,255 мс) при 3000 — историческое сравнение C8.1a, не новая метрика Draft-02.4. Не делать вывод о приросте FPS. Обычный arrows=0 не дефект; synthetic PROJECTILES — отдельный сценарий.

## 7. Открытые вопросы, дефекты и долг

| ID | Статус / факт | Следующее действие |
|---|---|---|
| DEV-C8.1b | P1; Draft-02.4 подготовлен, runtime NOT RUN, NOT QA READY | Windows extended → performance/endurance/full → QA handoff |
| QA-C8.1b-FINAL | Ожидает точного кандидата и evidence | Независимый аудит по точному SHA |
| DEBT-QA-003 | OPEN, accepted debt, strict FAIL | Отдельное решение, не исправлять скрытно |
| QA-NATIVE-001 | OPEN, C++ mutation/rebuild NOT RUN | Отдельная задача |
| QA-LIFECYCLE-001 | OPEN, per-target/callback неполное покрытие | Отдельная задача |
| PERF-C8.1a | OPEN, RAMP 2000/3000 и matched raw data | Сопоставимые условия и raw CSV |
| DOC-001 | Частично выполнена | Координатор + разработчик, отдельные полномочия |
| PERF-PRE-GAMEPLAY-001 | P1, обязательна по DEC-013 | После C8.1b и согласованных bugfix; ревизия старого плана, сопоставимые измерения, решение руководителя и необходимые работы до gameplay |
| DEV-C8.2 | Отложен | Только по результатам измерений и отдельному решению руководителя |

## 8. Зависимости и передача

Руководитель согласовал Draft-02. Координатору — поддерживать TASKS/DEV_LOG/RESOURCE_INDEX и регистрировать milestone. Руководителю — выполнить локальный Windows runtime, передать evidence. Разработчику — анализировать только фактически полученные логи/CSV, не выдавать статический анализ за runtime. QA — независимо проверить точный кандидат/SHA и сохранить собственный verdict. Финальная приёмка за руководителем.

**Обязательная контрольная точка после C8.1b:** после внедрения и исправления багов, до gameplay, перечитать оригинальный план предыдущего разработчика (RES-001 и последующие C8.1/C8.2 материалы), сверить с фактическим кодом и актуальными CSV. Сопоставимые RAMP 1000/2000/3000, representative mixed, synthetic projectile stress отдельно от обычной нагрузки, mass death и измерения при необходимости; фиксировать окружение, фактическое число врагов/снарядов, seed, scene/resources, profiling on/off, mean/P99/max, долю кадров >16.67 мс, скорость симуляции, разбивку _act/core/separation/Shots/render и пики смертей. Проверить исторические bottlenecks и запас под новые механики. Подготовить ранжированные варианты с ожидаемым эффектом (прогноз отдельно от фактов), рисками, контрактами и тестами; руководитель отдельно решает, какие оптимизации необходимы до gameplay. Не назначать новый DEC/ID самостоятельно, не считать старые измерения актуальными, не обещать стабильные 60 FPS по mean. Не начинать C8.2 и не удалять fallback автоматически.

## 9. Точный следующий шаг

**Первое действие руководителя:** распаковать `C8.1b-Developer-Draft-02-4.zip` в `E:\godot\C8.1b-Developer-Draft-02-4`, затем выполнить в PowerShell:

```powershell
cd E:\godot\C8.1b-Developer-Draft-02-4
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\Run-C8.1b-Draft.ps1 `
  -Repository 'C:\Users\Виталий\Documents\goblin-survivors-main-(2)' `
  -GodotExe 'E:\SteamLibrary\steamapps\common\Godot Engine\godot.windows.opt.tools.64.exe' `
  -Mode extended
```

Ожидаемая папка: `E:\godot\QA-Results\C8.1b\<timestamp>`; архив: `C8.1b-draft02-evidence.zip`. Передать его разработчику. Если extended PASS, выполнить отдельно `performance`, `endurance` (5 минут default) и `full`; для одного общего набора можно использовать `-Mode all` (десятки минут). `full/all` могут вернуть exit 1 из-за неизменённого strict QA-003 — проверить report и остальные матрицы, не отключать assertions. При ошибке сохранить evidence и не повторять без анализа.

До runtime и независимого QA не интегрировать патч в main. После принятия C8.1b и bugfix — PERF-PRE-GAMEPLAY-001, затем отдельное решение по оптимизациям.

## 10. Границы полномочий

Единственный путь записи — `plans/DEVELOPER_STATE.md`. Не менять игровые файлы/DLL/сцены, другие документы, QA assertions, архитектуру, приоритеты, чужой STATE; не интегрировать/force-push. После одобрения готовить кандидат отдельно, интеграция руководителем. Регрессии не скрывать; тесты не ослаблять; C8.2 без измерений не начинать.

## 11. Milestone archive checkpoint

Предыдущий milestone QA-RELEASE-001: `ARC-QA-RELEASE-001-QA-001` = ARCHIVE PASS по RESOURCE_INDEX / DEV_LOG / QA-RELEASE-001-003. Developer Runner Kit v4 ARCHIVE-FIX-01, Drive ID `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5`, Handoffs, 4,622,844 B, SHA-256 `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f`; независимый readback PASS. Original v4 `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ` сохранён; manifest rev02 [Drive](https://drive.google.com/file/d/1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK/view). Новых загрузок/перезаписей, изменений sharing/ownership/retention нет.

DEV-C8.1b milestone ещё не завершён; DRAFT-02.4 ZIP/patch/handoff и evidence должны быть сохранены по DEC-011 после завершения/принятия milestone в `03_DEVELOPMENT/Handoffs` согласно протоколу. Текущий ZIP находится в чате, не Drive. Archive status: **PENDING**. Не загружать/перезаписывать файлы и не менять sharing без соответствующего шага и проверки координатора.

## 12. Источники проверены

На административном HEAD `a79bf8549d40d350b98570e87b555fbf5b80fec1`: [PROJECT_RULES](../coordination/PROJECT_RULES.md), [ROLES](../coordination/ROLES.md), [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md), [TASKS v2.4](../coordination/TASKS.md), [DEV_LOG](../coordination/DEV_LOG.md), [COORDINATOR_STATE](../coordination/COORDINATOR_STATE.md), [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md), [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md), [QA-C8.1AB-001](../qa/reports/C8.1/QA-C8.1AB-001.md), [QA-C8.1AB-002](../qa/reports/C8.1/QA-C8.1AB-002.md), [QA-RELEASE-001-002](../qa/reports/RELEASE/QA-RELEASE-001-002.md), [QA-RELEASE-001-003](../qa/reports/RELEASE/QA-RELEASE-001-003.md), STATE template. Точный code base `bbe494e`, stress_test.gd / stress_test.tscn / Main.tscn; RES-001 и C8.1a handoff — §5. Draft-02.4 source/patch/handoff проверены локально.

**Недоступно/не подтверждено:** Windows runtime Draft-02.4, PowerShell execution, Release runtime, независимый QA C8.1b, final handoff/accepted game SHA, performance results, LONG_FIGHT evidence и archive pass для DEV-C8.1b. Не объявлять весь проект проверенным или архивную приёмку новым тестом. Следующий BOOTSTRAP сверяет administrative HEAD и game SHA отдельно.
