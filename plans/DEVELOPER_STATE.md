# DEVELOPER_STATE — рабочее состояние разработчика

**Дата CHECKPOINT:** 2026-12-04 (Draft-02.4 Windows extended evidence reviewed; Draft-02.4a TYPEFIX prepared; runtime retest pending)  
**Роль / владелец:** программист и соавтор / разработчик  
**Разрешённый путь записи:** `plans/DEVELOPER_STATE.md` — только этот файл  
**Административный HEAD до STATE-коммита:** `3665992fe811fc7cafee1133f214ee0ec1e32210`  
**Игровой SHA / base C8.1b:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**C8.1b candidate SHA:** N/A — local Draft-02.4a TYPEFIX, not a commit. **Patch SHA-256:** `50bf0a6e0c48716b1f3ee5646efa6c30e6a1b1b686a2da39a9106048061046e3`  
**Candidate blob scripts/debug/stress_test.gd:** `47014fd59263ef763c310bf367f5edf9cd635b6b`. **File SHA-256:** `7ab04d65364331abd949463868b17584616d5145b38ad893de4172ae0fea181f`. **Corrected probe SHA-256:** `cafbf28aed8f7582f029ebc6fcf7bc49b39ec558f62b0cf844c8d141d6b01595`  
**Candidate blob `scripts/debug/stress_test.gd`:** `47014fd59263ef763c310bf367f5edf9cd635b6b`. **File SHA-256:** `7ab04d65364331abd949463868b17584616d5145b38ad893de4172ae0fea181f`.  
**Предыдущий STATE:** [снимок до CHECKPOINT](https://github.com/Vskurilov/goblin-survivors/blob/3665992fe811fc7cafee1133f214ee0ec1e32210/plans/DEVELOPER_STATE.md), blob `4c24b3c7cd959ed0fb23b06caf3b545bd698f78b`. SHA нового STATE-коммита сообщается после readback.

> CHECKPOINT: руководитель передал Windows evidence первого extended запуска Draft-02.4. Base/candidate import и parse PASS; все 29 обычных extended stress process завершились ожидаемо; отрицательные setup cases дали ожидаемые exit 2; restored baseline PASS. Runner завершился BLOCKED_OR_FAILED на Interactive Native probe: Godot 4.6.3 не смог вывести типы трёх локальных переменных. Interactive GDScript не достигнут; performance/endurance/full/Release/QA не запускались. Evidence ZIP 175,101 B, SHA-256 f00eff4d384f970afb05a330497d390eb2ed9dff3f7049f78352fc4b91804fb5, CRC PASS, SHA256SUMS 154/154. Подготовлена корректирующая локальная ревизия Draft-02.4a TYPEFIX: три явных int type hints/casts, дополнительный regression guard, 33/33 offline tests; ZIP 4,739,347 B, SHA-256 fbf37b7458c2317475c4b45a81946c0cb3f667af91e6bcb928c1abeb1facc38b, 28 entries, CRC PASS, SHA256SUMS 27/27, manifest 26/26. Godot runtime исправленной ревизии NOT RUN. Игровой patch не менялся, интеграции нет. Не QA READY. QA-003 остаётся строгим FAIL. PERF-PRE-GAMEPLAY-001 сохраняется; C8.2 автоматически не запускать.
## 1. Текущая позиция

- C8.1a: ACCEPTED — PASS WITH RISKS, DEC-010, `bbe494e7ba127b560aba87d233551e53f1ab78de`. QA-001/002 закрыты.
- QA-RELEASE-001: CLOSED / ACCEPTED 03.12.2026 — PASS WITH RISKS по QA-RELEASE-001-002. ARC-QA-RELEASE-001-QA-001 — ARCHIVE PASS.
- DEV-C8.1b / P1: BOOTSTRAP завершён, вариант B и Draft-02 согласованы руководителем. Draft-02.1 прошёл локальные offline checks и SETUP-FIX-02 Windows Debug smoke. Draft-02.4 прошёл base/candidate import/parse и extended stress smoke, но заблокирован parse error в Interactive Native probe. Draft-02.4a TYPEFIX подготовлен, runtime retest ожидается. Интеграция только руководителем; независимый QA C8.1b ещё не начинался.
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
| Corrected Interactive probe | SHA-256 `cafbf28aed8f7582f029ebc6fcf7bc49b39ec558f62b0cf844c8d141d6b01595` | Draft-02.4a TYPEFIX; runtime retest NOT RUN |
| Draft-02.4 patch | 44,236 B; SHA-256 `50bf0a6e0c48716b1f3ee5646efa6c30e6a1b1b686a2da39a9106048061046e3` | ZIP, полный patch от bbe494e |
| Candidate stress_test.gd | 74,802 B; SHA-256 `7ab04d65364331abd949463868b17584616d5145b38ad893de4172ae0fea181f` | ZIP/reference/stress_test.gd |
| Draft-02.4 ZIP | 4,660,180 B; SHA-256 `d73ed5a8ec521cf806a66acdcfd621f7575e06459570cb4ea86abc5122de30c5`; 27 entries, CRC PASS, SHA256SUMS 26/26, manifest 25/25 | [локальный комплект в чате](sandbox:/mnt/data/C8.1b-Developer-Draft-02-4.zip), Drive upload отсутствует |
| Draft-02.4 Windows evidence | 175,101 B; SHA-256 `f00eff4d384f970afb05a330497d390eb2ed9dff3f7049f78352fc4b91804fb5`; 155 entries, CRC PASS, SHA256SUMS 154/154 | evidence от руководителя, runtime result BLOCKED_OR_FAILED |
| Draft-02.4a TYPEFIX ZIP | 4,739,347 B; SHA-256 `fbf37b7458c2317475c4b45a81946c0cb3f667af91e6bcb928c1abeb1facc38b`; 28 entries, CRC PASS, SHA256SUMS 27/27, manifest 26/26 | [локальный комплект в чате](sandbox:/mnt/data/C8.1b-Developer-Draft-02-4a-TYPEFIX.zip), Drive upload отсутствует |
| Handoff / changelog | `HANDOFF-DRAFT-02-4A-RU.md`, `DRAFT-02-4A-CHANGELOG-RU.md` | внутри 02.4a ZIP |
| Handoff | `HANDOFF-DRAFT-02-4-RU.md` | внутри ZIP |
| Debug DLL | SHA-256 `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e` | C8.1a FINAL / ранее QA-проверена |
| Release DLL | SHA-256 `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2` | QA-RELEASE-001-002 / ранее QA-проверена |
| RES-001 | 63,921,425 B; SHA-256 `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e` | [Drive](https://drive.google.com/file/d/1Ti6WXBs8owaL-mYvWN7fS3FtFDO_IG3Z/view), исторический |
| C8.1a handoff v2 | 24,753 B; SHA-256 `e98a5508b0387120e1101fcf83a5b83e7c24aeffd008549baeabbaf2440e5fdc` | локально прочитан/хеширован |
| QA-RELEASE-001 evidence | SHA-256 `d5ce29a1c9ce33d32a24fa8e6dceddcc26c45ce8155648d39e433bd5a13e844` | [Drive](https://drive.google.com/file/d/1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv/view) |
| Runner Kit v4 ARCHIVE-FIX-01 | 4,622,844 B; SHA-256 `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f` | [Drive](https://drive.google.com/file/d/1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5/view), ARCHIVE PASS |
| DRAFT-01 / RUNNER-FIX-01 / SETUP-FIX-02 / DRAFT-02.1 | исторические локальные ревизии и evidence | сохраняются; DRAFT-02.4 заменяет их как текущий кандидат, старые файлы не удалять/не перезаписывать |

**Состав Draft-02.4a:** PowerShell Runner; Python run_ab/validators/analyzer/selftests; Interactive runtime probe с явной типизацией; historical parity probe и шесть baseline traces. Changes since 02.4 affect only Runner Kit, not the game patch. Полный patch содержит единственный diff path `scripts/debug/stress_test.gd`. `Main.tscn`, `stress_test.tscn`, `project.godot`, `horde.gd`, `shots.gd`, C++ source, Debug/Release DLL, resources, historical probes/baselines не являются patch targets.

## 6. Проверки и измерения

**Draft-02.4 Windows extended runtime (2026-12-04, ПК руководителя):**
- Godot 4.6.3.stable.steam.7d41c59c4, Windows 11 build 22631, Intel i5-9400F, 6 cores, NVIDIA RTX 4060, D3D12 Mobile renderer, Debug Editor executable. Release proof отсутствует.
- Base import/parse PASS; Candidate import/parse PASS.
- Все 29 обычных stress process завершились без timeout. RAMP, PROJECTILES, MASS_DEATH, LOW_FPS, LONG_FIGHT PASS; restored baseline PASS.
- Отрицательные случаи invalid pool, unknown CLI arg, death count > crowd, overload < initial crowd — ожидаемый чистый exit 2 / EXPECTED_FAIL_CLEAN.
- 21 CSV, 74 data rows, 126 columns each; CSV structurally parsed; SHA256SUMS 154/154; ZIP CRC PASS.
- Source inventory: 255 base / 255 candidate files; единственное отличие — scripts/debug/stress_test.gd. Candidate blob and SHA match manifest/reference. DLL, C++, scenes and resources unchanged in base/candidate snapshot.
- Extended smoke намеренно малый: RAMP 12/24; PROJECTILES 24 с 0/10/30 synthetic arrows; MASS_DEATH 24 с 10/20 deaths; LOW_FPS 12 с delay 0/20 ms и 1 s windows; LONG_FIGHT 24, 30 s суммарно (3 × 10 s). Это не performance 1000–3000 и не endurance 5–30 минут.
- Interactive Native FAIL на parse трёх локальных переменных в qa_c81b/probe_interactive.gd: kills_before (line 56), gems_before (line 59), revision_before (line 149), тип не выводится. Runner корректно остановился с BLOCKED_OR_FAILED; Interactive GDScript не запускался.
- performance, endurance, full, Release runtime и independent QA NOT RUN. QA-003 не тестировался в этом запуске и остаётся OPEN / accepted debt / strict cross-backend FAIL.

**Checkout warning из report.json:** source checkout HEAD = game base bbe494e, но working tree отмечен как dirty: M scenes/Main.tscn, M scenes/debug/stress_test.tscn, ?? C8.1-profiling.patch. Runner создаёт base/candidate из Git archive и применяет patch только к candidate; эти uncommitted changes не входят в 255-file candidate inventory. Evidence не фиксирует, существовали ли они до запуска; не очищать/reset/revert автоматически, сохранить пользовательские изменения.

**Draft-02.4a TYPEFIX local checks (Linux, Python 3.13):**
- selftest.py 12/12; test_extended.py 6/6; test_analysis.py 6/6; test_interactive.py 9/9. Всего 33/33 offline Python tests PASS.
- python -m py_compile tools/*.py, run_ab.py --help PASS.
- Исправлены три объявления в probe явными int(...) casts; добавлен regression test, фиксирующий явную типизацию.
- ZIP 28 entries, CRC PASS, SHA256SUMS 27/27, manifest 26/26.
- Game patch SHA, base/candidate game SHA и единственный patch target не изменены.
- Это статические/offline проверки, не Godot runtime.

**Не выполнено для Draft-02.4a:** Windows PowerShell, Godot import/parse/runtime (Interactive Native/GDScript), повторный extended smoke, performance overhead, LONG_FIGHT endurance, full trace regression, Release runtime, independent QA. Не объявлять новый пакет PASS до этих проверок.

**Режимы Runner:**
- extended: extended stress + Interactive Native/GDScript runtime; ожидаемый статус PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY.
- performance: RAMP 1000/2000/3000, profiling OFF/ON, Native/GDScript, 3 повтора; измерение без PASS/FAIL threshold.
- endurance: LONG_FIGHT 5–30 минут, Historical/Current × Native/GDScript, окна 10 секунд.
- full: lifecycle + A/B/D/C strict trace regression + extended/Interactive. QA-003 остаётся FAIL; не подавлять.
- all: все наборы; может завершиться exit 1 из-за строгого QA-003.

Результаты Draft-02.1: separation +16,9% (+0,255 мс) при 3000 — историческое сравнение C8.1a, не новая метрика. Не делать вывод о приросте FPS. Обычный arrows=0 не дефект; synthetic PROJECTILES — отдельный сценарий.

## 7. Открытые вопросы, дефекты и долг

| ID | Статус / факт | Следующее действие |
|---|---|---|
| DEV-C8.1b | P1; Draft-02.4 extended blocked on Interactive probe parse; Draft-02.4a TYPEFIX prepared, runtime retest pending, NOT QA READY | Windows extended retest → performance/endurance/full → QA handoff |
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

**Первое действие руководителя:** распаковать новый C8.1b-Developer-Draft-02-4a-TYPEFIX.zip в отдельную папку E:\godot\C8.1b-Developer-Draft-02-4a-TYPEFIX. Не распаковывать поверх старой ревизии. Затем выполнить в PowerShell:

```powershell
cd E:\godot\C8.1b-Developer-Draft-02-4a-TYPEFIX
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\Run-C8.1b-Draft.ps1 `
  -Repository 'C:\Users\Виталий\Documents\goblin-survivors-main-(2)' `
  -GodotExe 'E:\SteamLibrary\steamapps\common\Godot Engine\godot.windows.opt.tools.64.exe' `
  -Mode extended
```

Ожидаемая папка: E:\godot\QA-Results\C8.1b\<timestamp>; архив: C8.1b-draft02-evidence.zip. Передать его разработчику. Сначала проверить, что в report runner_revision = DRAFT-02.4a-INTERACTIVE-TYPEFIX, оба Interactive backend завершились PASS, есть оба CSV/sidecar, и итоговый статус — PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY. Если extended PASS, выполнять отдельно performance, endurance (5 минут default) и full; не запускать длинные режимы до исправленного Interactive smoke. full/all могут вернуть exit 1 из-за неизменённого strict QA-003 — проверить report и остальные матрицы, не отключать assertions. При ошибке сохранить evidence и не повторять без анализа.

До runtime и независимого QA не интегрировать патч в main. После принятия C8.1b и bugfix — PERF-PRE-GAMEPLAY-001, затем отдельное решение по оптимизациям.

## 10. Границы полномочий

Единственный путь записи — `plans/DEVELOPER_STATE.md`. Не менять игровые файлы/DLL/сцены, другие документы, QA assertions, архитектуру, приоритеты, чужой STATE; не интегрировать/force-push. После одобрения готовить кандидат отдельно, интеграция руководителем. Регрессии не скрывать; тесты не ослаблять; C8.2 без измерений не начинать.

## 11. Milestone archive checkpoint

Предыдущий milestone QA-RELEASE-001: `ARC-QA-RELEASE-001-QA-001` = ARCHIVE PASS по RESOURCE_INDEX / DEV_LOG / QA-RELEASE-001-003. Developer Runner Kit v4 ARCHIVE-FIX-01, Drive ID `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5`, Handoffs, 4,622,844 B, SHA-256 `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f`; независимый readback PASS. Original v4 `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ` сохранён; manifest rev02 [Drive](https://drive.google.com/file/d/1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK/view). Новых загрузок/перезаписей, изменений sharing/ownership/retention нет.

DEV-C8.1b milestone ещё не завершён; Draft-02.4 kit/Windows evidence и Draft-02.4a TYPEFIX ZIP/patch/handoff, а также будущие runtime evidence должны быть сохранены по DEC-011 после завершения/принятия milestone в `03_DEVELOPMENT/Handoffs` согласно протоколу. Текущий ZIP находится в чате, не Drive. Archive status: **PENDING**. Не загружать/перезаписывать файлы и не менять sharing без соответствующего шага и проверки координатора.

## 12. Источники проверены

На административном HEAD `a79bf8549d40d350b98570e87b555fbf5b80fec1`: [PROJECT_RULES](../coordination/PROJECT_RULES.md), [ROLES](../coordination/ROLES.md), [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md), [TASKS v2.4](../coordination/TASKS.md), [DEV_LOG](../coordination/DEV_LOG.md), [COORDINATOR_STATE](../coordination/COORDINATOR_STATE.md), [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md), [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md), [QA-C8.1AB-001](../qa/reports/C8.1/QA-C8.1AB-001.md), [QA-C8.1AB-002](../qa/reports/C8.1/QA-C8.1AB-002.md), [QA-RELEASE-001-002](../qa/reports/RELEASE/QA-RELEASE-001-002.md), [QA-RELEASE-001-003](../qa/reports/RELEASE/QA-RELEASE-001-003.md), STATE template. Точный code base `bbe494e`, stress_test.gd / stress_test.tscn / Main.tscn; RES-001 и C8.1a handoff — §5. Draft-02.4 source/patch/handoff проверены локально.

**Недоступно/не подтверждено:** Windows runtime Draft-02.4, PowerShell execution, Release runtime, независимый QA C8.1b, final handoff/accepted game SHA, performance results, LONG_FIGHT evidence и archive pass для DEV-C8.1b. Не объявлять весь проект проверенным или архивную приёмку новым тестом. Следующий BOOTSTRAP сверяет administrative HEAD и game SHA отдельно.
