# QA-C8.1b-RUNNER-AUDIT-001
## Независимый углублённый аудит Runner Draft-02.4h

**Дата:** 05.12.2026  
**Проект:** Beard ’n’ Horde  
**Роль:** независимый QA  
**Область:** внешний Runner, Python-валидаторы, анализ CSV, оркестрация, PowerShell-обвязка, тестовые GDScript-пробы и относящиеся к измерениям функции эталонного `stress_test.gd`.  
**Вердикт по надёжности Runner:** **FAIL — требуется устранение дефектов доказательной базы до использования в качестве единственного автоматического gate.**  
**Вердикт по ранее записанному RES-014:** прежний **PASS WITH RISKS** для пяти­минутного DEBUG High-Density Endurance сохраняется.  
**Полный QA-C8.1b-FINAL:** не закрывается этим аудитом; решение по полному объёму, Performance, исправлениям Runner и интеграции остаётся отдельным.

> Главное различие: работающий тест и корректный валидатор — разные вещи. Корректный архив может пройти проверку даже у недостаточно строгого валидатора. Настоящий отчёт обнаруживает конкретные способы получить ошибочный PASS или ложный отказ, но не обвиняет ранее полученные данные в фальсификации. В актуальных проверенных runtime-архивах подтверждены штатные результаты; обнаруженные контрпримеры создавались отдельно.

## 1. Идентификация, scope и методы

| Параметр | Значение |
|---|---|
| Вложенный ZIP | `C8.1b-Developer-Draft-02-4h-ONE-MINUTE-HIGH-DENSITY-SMOKE(1).zip` |
| Размер | 4 740 226 bytes |
| SHA-256 ZIP | `8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0` |
| Revision | `DRAFT-02.4h-ONE-MINUTE-HIGH-DENSITY-SMOKE` |
| Base game SHA | `bbe494e7ba127b560aba87d233551e53f1ab78de` |
| Base stress Git blob | `bb498b066460372f720a61d1509d71d62459d6b9` |
| Candidate stress Git blob | `ad5e90f99f0b12c32ca0416bacce043ce51e05c1` |
| Candidate source SHA-256 | `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72` |
| Patch SHA-256 | `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0` |
| Patch target | `scripts/debug/stress_test.gd` |
| Runner `tools/run_ab.py` SHA-256 | `41a46c11cf59029b4f30ecd641bca4e2c36b85acd946b61be70395d715bf933b` |
| Administrative main, checked during audit | `acaec3e3e04b9c9787942784a1ce0e898de061a1` (Developer STATE §32) |
| Audit environment | Linux sandbox, Python 3.13.5, git, stdlib; Windows/PowerShell/Godot execution NOT RUN |
| Runtime source | Recorded Windows 11 build 22631, Godot 4.6.3 stable Steam, DEBUG editor; owner-machine archives |

Прочитаны project entrypoint, project/role/QA rules, TASKS, RESOURCE_INDEX, DEV_LOG, CONTINUITY_PROTOCOL, Developer STATE §32 и QA STATE; исходный ZIP — основной объект проверки. Позднейший Developer STATE §32 уже содержит новые exact-current-candidate Extended/Full и runtime handoff, поэтому отсутствие старых архивов 2.4e не трактуется как отсутствие свежих проверок. В рамках аудита скачаны оба новых архива и проведена независимая проверка. Исторический ZIP не перепаковывался. Режимы Release, Performance и отдельный natural-spawner endurance для этого кандидата не запускаются и не сертифицируются данным отчётом.

### 1.1. Карта проверенного кода

| Файл | Строк | Ответственность / особенность |
|---|---:|---|
| `tools/run_ab.py` | 880 | CLI, preflight, Git snapshot, A/B, запуск Godot, отчёты, архивы |
| `tools/validate_extended.py` | 182 | Сценарии Ramp, Projectiles, Death, Low FPS, Long, инварианты |
| `tools/validate_stress.py` | 62 | Первичный Ramp validator |
| `tools/analyze_csv.py` | 292 | Summary + raw tick-frame sidecar, квантили и overhead |
| `tools/compare_ab.py` | 90 | Проверка структуры трассы, backend markers, строгое byte comparison |
| `tools/selftest.py` | 137 | Исторические traces и synthetic mutation tests |
| `tools/test_extended.py` | 217 | Синтетические проверки сценариев, density, duration |
| `tools/test_analysis.py` | 105 | Summary/sidecar и profiling overhead |
| `tools/test_interactive.py` | 103 | Статические текстовые assertions, не Godot runtime |
| `tools/test_runner_contract.py` | 447 | Suite contracts, long/density, mocked orchestration, package inventory |
| `probes/probe_interactive.gd` | 241 | Runtime assertions live-resize, settings, backend, arrows |
| `probes/probe_parity_diagnostic.gd` | 428 | Историческая gameplay trace probe |
| `reference/stress_test.gd` | 1770 | Инструментирование, нагрузка, CLI, окна, CSV, Interactive |
| `Run-C8.1b-Draft.ps1` | — | Windows entrypoint и аргументы Python |

Итого: 4 954 строки Python/GDScript, не считая PowerShell, patch, исторических trace-файлов и документации. Ссылки на строки ниже относятся к точному архиву, а не изменяющейся ветке main. Проверялись исходники и логика, а не только названия функций; охват GDScript ограничен тестовой инфраструктурой. Не заявляется полный аудит production Horde/ Shots/ C++: их исходники в приложенном Runner kit отсутствуют.

### 1.2. Как проводилась проверка

1. SHA-256 оригинального ZIP, ZIP CRC, совпадение полного инвентаря `SHA256SUMS.txt`, размеров и хешей 53 записей `manifest.json`.
2. Из эталонного `reference/stress_test.gd` выполнен обратный patch в отдельном временном каталоге, получен заявленный Git blob базы; повторное применение даёт byte-exact исходный эталон и заявленный Git blob кандидата. Это самостоятельная проверка обратимости патча, не новый checkout игры.
3. Все пять штатных Python test suite запущены без модификаций. Всего 70 тестов PASS.
4. 18 новых контрпримеров: synthetic CSV, altered summaries, raw sidecar, logs, traces и mock процессов. Исходные файлы Runner и evidence не изменялись. В нескольких тестах дополнительно проверены положительный baseline и ожидаемый отрицательный контроль. Один контрпример (R05) — расчётное воспроизведение расхождения Python/GDScript плюс фактический отказ Python-валидатора; runtime GDScript не запускался.
5. Повторная проверка реального RES-014 с более строгой дополнительной сверкой процентов raw tick frames; затем независимая readback-проверка новых Extended/Full на точном Draft-02.4h.

## 2. Положительные результаты

| Проверка | Итог |
|---|---|
| ZIP CRC (55 entries), SHA256SUMS | PASS; 54/54 |
| Manifest file inventory | PASS; 53/53 |
| Патч, reverse/apply, Git blob, эталон | PASS; exact |
| `selftest.py` | 12/12 |
| `test_extended.py` | 10/10 |
| `test_analysis.py` | 6/6 |
| `test_interactive.py` | 16/16 (статические guard tests) |
| `test_runner_contract.py` | 26/26 |
| Сумма | **70/70** |
| Дополнительные counterexample cases | **18/18 воспроизведены** (не «18 новых тестов PASS для Runner») |

Сильные стороны текущего кода: exact base и DLL identity checks; отдельные disposable base/candidate; строгий byte comparison без tolerance, сортировки или CRLF normalization; неизменённые historical traces; отдельная классификация smoke/endurance; раздельные physics ticks и tick frames; проверка min/max/avg живых, sample count и распределения ресурсов; negative tests для некорректного CLI/pool; раздельные actual/requested backend; чередование profiling on/off между повторами; отсутствие заявленного Performance PASS по одним timing metrics. Эти механизмы сохранять. Ни одно предлагаемое исправление не должно скрывать `DEBT-QA-003` или менять strict comparison.

## 3. Реестр воспроизведённых находок

ID локальны для отчёта, а не новые утверждённые TASKS. Приоритеты ниже — **предложение QA**: P1 — исправить прежде, чем доверять соответствующему gate; P2 — исправить до расширенного использования; P3 — улучшение/defence in depth. Severity отражает возможное влияние на доказательность, а не факт уже произошедшей игровой регрессии. Некоторые контрпримеры касаются только слоя защиты, а следующий слой может остановить полный запуск.

| ID | Приоритет | Место | Подтверждённое нарушение |
|---|---|---|---|
| R01 | P1 | `validate_extended.py:88–92, 127–145` | Смерть в exact-density cohort не отклоняется |
| R02 | P1 | `validate_extended.py:54–55, 122`; `run_ab.py:183–190, 254–265` | Лимит шагов берётся из самих проверяемых данных; можно расширить tolerance |
| R03 | P1 | `validate_extended.py:95–104` | 999 стрел при запросе 10 и 0 shots проходят проверку |
| R04 | P2 | `validate_extended.py:74–82`; `validate_stress.py:42–46` | Не проверяются взаимосвязи времени, FPS, game speed, wall limit |
| R05 | P1 | `reference/stress_test.gd:653–659, 826`; `validate_extended.py:118–123` | Runtime truncation и Python rounding расходятся для дробного хвоста |
| R06 | P1 | `analyze_csv.py:86–100, 144–155, 184–195` | Percent-over-budget не сверяется с raw samples |
| R07 | P2 | `analyze_csv.py:31–44, 122–135` | Summary с явным abort marker анализируется как завершённый |
| R08 | P2 | `analyze_csv.py:65–83` | Повторяющийся заголовок sidecar не отклоняется |
| R09 | P2 | `analyze_csv.py:138–143` | Summary-only допускает P50 > P95 > P99 |
| R10 | P1 | `analyze_csv.py:199–215` | Сравниваются разные CPU/Godot/build при совпадающем JSON config |
| R11 | P1 | `run_ab.py:417–427, 458–470` | Interactive log PASS не является строгим контрактом |
| R12 | P1 | `run_ab.py:473–489` | Benchmark log gate принимает rows=0 и marker actual=10000 как target 1000 |
| R13 | P2 | `run_ab.py:67, 374–379`; `compare_ab.py:43–46` | Ошибки с ANSI-префиксом или FATAL не распознаются |
| R14 | P1 | `run_ab.py:445–455` | NaN, infinity, negative profiling metrics допускаются |
| R15 | P2 | `compare_ab.py:9–11, 19–40, 67–75` | Структурная проверка принимает заведомо некорректные поля трассы |
| R16 | P2 | `run_ab.py:430–442` | Нулевое число исполненных тестов может быть отмечено PASS |
| R17 | P3 | `run_ab.py:175–209` | `int()` незаметно усекает нецелые summary counters |
| R18 | P2 | `analyze_csv.py:101–109` | Mixed/неизвестный backend не fail-closed |

**Распределение предложения QA:** P1 — 9, P2 — 8, P3 — 1. Список R01–R18 является самостоятельным набором воспроизводимых находок, не дублирует известную strict cross-backend parity задолженность.

## 4. Подробный разбор, причины, исправления и критерии ретеста

### R01 — не проверяется отсутствие смертей в бессмертной high-density когорте (P1)

**Место:** `validate_extended.py:88–92, 127–145`; producer: `reference/stress_test.gd:625–639, 727–741`.

**Причина:** общий validator требует `deaths == kills`. Нулевая смертность проверяется только для `ramp`, `projectiles`, `lowfps`. В `long` с `target_alive > 0` проверяется точная численность, direct counts, min/max/avg и hold, но не нулевое число смертей. Когорта создаётся заранее с IMMORTAL_HP, штатный спавнер остановлен, замена не предусмотрена.

**Воспроизведение R01:** взять штатный synthetic `density_fixture()`. Исходник PASS. В первой строке установить `deaths=1`, `kills=1`, остальные поля оставить без изменения. Фактически PASS. При `kills=0` и `deaths=1` — корректный отказ. Значит, проверка ловит несогласованность пары, но не противоречие самому сценарному контракту.

**Последствие:** потеря врага с ошибочным/подменённым счетчиком или незапланированная замена может остаться незамеченной в доказательной базе. Это не доказанная смерть в реальном RES-014: во всех четырёх его CSV сумма deaths = 0.

**Исправление:** exact-density сценарий должен отдельно требовать `deaths==0`, `kills==0`, отсутствие неразрешённых замен/добавлений и проверять per-window/cumulative population accounting. По согласованному контракту определить контроль post-prefill direct spawn counters. Включить негативную мутацию в test suite. Не применять запрет смертей к natural-spawner Long Fight.

**Ретест:** healthy fixture PASS → death/kill=1 FAIL → restored PASS; отдельно проверить намеренную потерю врага в изолированном runtime с ожидаемым HIGH_DENSITY_TARGET_FAIL и ненулевым exit. Нормальный пяти­минутный прогон не требуется повторять только ради уже проверенного исходного evidence, если изменился только offline validator; решение о новой runtime-проверке согласовать с QA.

### R02 — самоопределяемый лимит physics steps расширяет допуск (P1)

**Место:** `validate_extended.py:54–55, 122–126`, `run_ab.py:183–190, 254–265`. README фиксирует пример 60 TPS / 2 max steps, 600–601 ticks/10 s, 602 должен отклоняться.

**Причина:** `max_steps = cfg['project_max_steps']` поступает из CSV. Validator проверяет, что `steps==max_steps`, и использует `steps-1` как overshoot. `summarize_long_fight` и report builder повторяют ту же формулу. Ожидаемое значение не поступает из независимо зафиксированного конфигурационного контракта/базы. Согласованность одного источника с самим собой не является независимым доказательством.

**Воспроизведение R02:** в штатном пяти­минутном density fixture установить `cfg.project_max_steps=8`; в каждом из 30 окон `active_max_steps=8`, `window_ticks=607`, `alive_samples=607`, `game_s=10.117`. Валидатор PASS, `summarize_long_fight` PASS, `build_high_density_report` возвращает PASS_HIGH_DENSITY_ENDURANCE. Итог 18 210 ticks вместо 18 000 номинальных. Это не означает, что 8 шагов в принципе недопустимы в другом согласованном проекте; проблема в том, что Runner не проверяет ожидаемый cap именно данного запуска.

**Исправление:** извлекать разрешённый TPS/cap из pinned project.godot или approved suite contract до запуска; добавлять `expected_physics_tps`, `expected_project_max_steps`, `expected_active_max_steps` в spec и сравнивать с runtime. Для lowfps задать ожидаемые изменения отдельно. Сохранять observed и allowed bounds раздельно, не менять 600–601 для текущей базы.

**Ретест:** 600/601 PASS, 602 FAIL; `cfg=8` плюс согласованная мутация всех строк также FAIL при ожидаемом cap=2; отдельный тест на утверждённый новый cap с явно изменённым контрактом. Подтвердить, что реальные RES-014/Extended/Full проходят исправленный gate без ослабления допусков.

### R03 — ложный PASS при несовместимых счётчиках снарядов (P1)

**Место:** `validate_extended.py:95–104`.

**Причина:** проверяются локальные равенства `arrows_actual_end == arrows`, `shots_actual_end == projectiles`, сохранение `start+fired-retired=end`, samples, min/max. Нет обязательной связи `arrows_end <= arrows_requested`, `arrows_end <= shots_end` и некоторых связей между итоговым состоянием и sampled bounds. Формально согласованная, но физически невозможная комбинация проходит.

**Воспроизведение R03:** в Projectiles fixture на окне `arrows=10` поставить `arrows_actual_end=999`, `arrows=999`, `arrows_fired=999`, `arrows_spawn_attempts=999`, `arrows_retired=10`, `shots_actual_end=0`, `projectiles=0`. Сохранение числа стрел формально выполняется (start=10); остальные samples прежние. Получен PASS. При `retired=11` — FAIL. Это подтверждает пробел в наборе инвариантов, а не полное отсутствие проверки.

**Исправление:** для синтетических стрел — строгие целочисленные ограничения на start/end/sample bounds, фактическое end не выше target и не выше total shots, `retired <= start+fired`, все min/avg/max согласованы. Уточнить связь end state с последним physics-tick sample, если между закрытием окна и snapshot возможна допустимая deferred retirement. Не требовать равенства всех projectiles синтетическим стрелам: обычное оружие тоже стреляет.

**Ретест:** 0/10/30 healthy; overflow, end > shots, несогласованное conservation, неверные samples — FAIL; восстановление PASS. В актуальных двух Extended/Full архивах все фактические `arrows_actual_end <= arrows_requested` и `<= shots_actual_end` — PASS дополнительной проверки.

### R04 — метрики проверяются по знаку, но не по смыслу (P2)

**Место:** `validate_extended.py:74–82`; `validate_stress.py:42–46`; producer `reference/stress_test.gd:894–898`.

**Воспроизведение R04:** в Ramp fixture установить `fps=999999`, `game_speed=999999`, `wall_s=999` при spec `wall_limit_seconds=60`; validator PASS. При этом producer определяет `fps = frames/wall_s`, `game_speed = game_s/wall_s`. Значения положительны, но не согласуются с исходными счетчиками и заявленным ограничением.

**Исправление:** пересчитать derived metrics из базовых счётчиков с разумным tolerance для трёх десятичных знаков; проверить, что measured wall limit соблюдён с явно документированным allowance последнего кадра (и для lowfps — допустимая длительность, а не только нижняя граница). Проверять `steps_per_frame` при наличии. Не вводить жёсткий timing-based Performance PASS: здесь речь о целостности, а не скорости.

**Ретест:** healthy + реальные rounded values PASS; заведомые нарушения ratios/limits FAIL; тест граничного overshoot учитывает длительность последнего кадра, а не произвольное число секунд.

### R05 — неполное исправление дробного времени (P1)

**Место:** `reference/stress_test.gd:653–659` (разбиение окон), `:826` (`int(game_seconds * TPS)`), `validate_extended.py:118–123` (`round(extra*tps)`), `run_ab.py:152, 255`.

**Причина:** Draft-02.4h исправил truncation в Python validator, однако producer в `_measure()` по-прежнему отбрасывает дробную часть при вычислении целевого количества тиков. Значения duration и interval — float; последний отрезок получается вычитанием. `int` и `round` отличаются и при обычной двоичной погрешности, и при действительно нецелом количестве тиков.

**Воспроизведение R05:** Python-аналог вычисления для 5.01 min: `5.01*60 - 30*10 = 0.59999999999996589` s; `int(tail*60)=35`, `round(tail*60)=36`. Из штатного 5.01-min fixture сформирован последний row с 35 ticks, 35 samples, game_s=0.583; реальный Python validator отвергает его. Runtime может остановиться на 35 или получить дополнительный тик из-за кадра. Точное поведение Godot в конкретном Windows запуске **NOT RUN**; исходный конфликт алгоритмов подтверждён статически и расчётно, а не новым runtime.

**Исправление:** принять единый integer tick plan на весь suite, вычислять количество полных окон и остаток в целых тиках. Передавать producer integer target ticks, а не повторно независимо округляемые seconds. Либо ограничить CLI допустимыми длительностями, кратными одному тику, и явно округлять до общего номинала. Сохранить overshoot только на завершении целого кадра; в метаданных distinguish requested/nominal/observed seconds. Добавить тесты на очень маленький хвост, значения чуть ниже/выше целого числа окон и 5.01/5.02/5.17/7.31 min. Не лечить расхождение снижением минимального допустимого ticks.

**Ретест:** producer/validator одинаковый plan, 36/37 PASS и 35/38 FAIL при заданном контракте; отдельный короткий Windows probe для дробного последнего окна, затем 5.01-min при необходимости. Проверить 1, 5 и 30 min. Штатный пяти­минутный RES-014 не содержит дробного хвоста; дефект не опровергает его результат.

### R06 — raw sidecar не используется для проверки budget percentages (P1)

**Место:** `analyze_csv.py:86–100` сверяет mean/P50/P95/P99/max, `:144–155,184–195` принимает проценты из summary; `reference/stress_test.gd:1199–1210` использует пороги `1000/60`, `1000/30`.

**Воспроизведение R06:** штатный fixture из `test_analysis.write_pair` содержит только raw значения 1–5 ms. Изменить `tick_frames_over_budget_pct=100`, `tick_frames_over_33ms_pct=100` во всех строках, оставить raw values и квантили неизменными. Analyzer PASS, `global_percentiles_exact=True`; отчёт сообщает 100% slow tick frames при max raw=5 ms. Перцентили корректны, проценты нет.

**Исправление:** при sidecar пересчитать tick-frame budget percentages из raw в каждой строке и глобально; использовать те же точные пороги, учитывать округление sidecar на 6 знаков и summary на 3. Не подменять all-frame percentages tick-only sidecar: all-frame выборка отсутствует, поэтому для all-frame использовать отдельный raw источник или явно unverified summary. Ввести `raw_tick_budget_reconciled` и отдельную маркировку покрытия. При отсутствии raw sidecar сравнить хотя бы монотонность двух порогов.

**Ретест:** all raw <=5 ms + claimed 100% >33.33 FAIL; пороговые samples чуть ниже/равно/выше 1000/60; здоровая rounded summary PASS. Независимая сверка RES-014: максимальное расхождение между raw и summary 0.000500 процентного пункта, что соответствует округлению. Дефект не наблюдается в данном evidence.

### R07 — aborted CSV не отсеивается анализатором (P2)

**Место:** `analyze_csv.py:31–44, 122–135`. `_read_summary` собирает comment lines, но `analyze` не проверяет abort marker. В `validate_extended.py:56` он проверяется, однако Interactive вызывает `analyze()` без `validate_extended`.

**Воспроизведение R07:** добавить строку `# прервано: benchmark aborted` к полностью валидному summary. Analyzer по-прежнему возвращает результат с `global_percentiles_exact=True`. Для некоторых путей Runner предыдущий log/validator отсекает это, но самостоятельный анализатор и отдельный Interactive data path не fail-closed.

**Исправление:** различать complete, partial, aborted; по умолчанию abort → отказ. Если требуется анализ partial — отдельный явный флаг, маркировать результат, не использовать для PASS/overhead comparison. Отдельно проверять completion contract.

**Ретест:** abort before first row, abort after valid rows, truncated sidecar, healthy complete; только здоровый полный отчёт допустим для автоматического gate.

### R08 — повторный столбец raw sidecar (P2)

**Место:** `analyze_csv.py:65–83`.

**Воспроизведение R08:** к заголовку sidecar добавить второй `backend`, к каждой строке — `C++`. `csv.DictReader` затрёт первое значение одноимённого ключа; analyzer PASS. В отличие от `_read_summary` здесь нет проверки уникальности и полноты каждой строки.

**Исправление:** строгий уникальный schema header, `None not in record` и отсутствие missing values для каждой строки; определить политику дополнительных полей и schema version. Reject duplicate keys в embedded JSON, где это значимо. Сохранять порядок row_index/tick_frame_index (локальный индекс уже проверяется).

**Ретест:** duplicate `backend`, duplicate `tick_frame_ms`, extra unnamed cells, missing cells, malformed rows — FAIL; валидный sidecar PASS.

### R09 — summary-only принимает немонотонные квантили (P2)

**Место:** `analyze_csv.py:138–143`.

**Воспроизведение R09:** в summary fixture установить `P50=4`, `P95=2`, `P99=1`, `max=4`. `analyze(summary)` PASS. `analyze(summary, sidecar)` правильно отклоняет расхождение. `validate_extended.py:79–80` уже делает требуемую проверку.

**Исправление:** добавить P50 ≤ P95 ≤ P99 ≤ Max в `analyze` независимо от raw sidecar; единая функция metric validation вместо разрозненных проверок. Проверять `>33.33% <= >16.67%`, включая summary-only.

**Ретест:** нарушенный порядок и NaN/Inf FAIL в обоих режимах; здоровые quantiles и равенство на повторяющихся значениях PASS.

### R10 — ложная сопоставимость performance пары (P1)

**Место:** `analyze_csv.py:199–215`, особенно сравнение JSON config после исключения profiling/output paths. Runtime headers с Godot/build/OS/CPU/GPU/renderer/window из `reference/stress_test.gd:1369–1379` не входят в сравнение; результат не привязан к candidate SHA/engine hash/driver. В standalone CLI можно сравнивать архивы разных запусков.

**Воспроизведение R10:** в off summary добавить `# godot=4.6.3 | build=editor | cpu=A`, в on — `# godot=4.5 | build=release | cpu=B`; JSON config и raw sidecars — штатные matching fixture. `compare_overhead` возвращает `MEASURED_NOT_A_PASS_FAIL_THRESHOLD`, не отклоняя несопоставимость.

**Риск:** неправильная оценка overhead и оптимизаций; для встроенной Performance suite процессы запускаются одним Runner в одном окружении, поэтому это не доказанный дефект конкретной встроенной пары. Но самостоятельная CLI-функция предназначена для анализа evidence, и её контракт явно требует сопоставимости. В самих headers нет полного hash proof candidate/runtime — необходим manifest.

**Исправление:** передавать в compare обязательный typed run identity: base/candidate SHA, Godot executable SHA, engine build mode, DLL hashes, OS/CPU/GPU/renderer/driver/window/view/VSync, suite/workload, seed, backend; reject unknown/mismatch, за исключением строго перечисленных различий (profiling, artifact paths). Различия hardware и historical/current pool сравнивать только как несопоставимые диагностические данные. Сохранять отдельные per-step statistics, signed delta, повторяемость; не добавлять автоматический threshold без решения руководителя.

**Ретест:** exact identity pair PASS; CPU/Godot/renderer/build/SHA/pool/seed mismatches FAIL, missing identity BLOCKED; не переносить показатели 2.4c на 2.4h.

### R11 — Interactive PASS marker и данные не связаны (P1)

**Место:** `run_ab.py:417–427, 458–470`; producer `probes/probe_interactive.gd:180–197`.

**Причина:** поиск подстроки `PASS native=1`/`native=0` в объединённых логах не требует окончания токена, числа выполненных изменений, числа строк и ровно одного логического PASS. Никакой корреляции между marker rows и summary/sidecar; отдельный анализ не гарантирует, что это Interactive-сценарий с семью изменениями.

**Воспроизведение R11:** `PASS native=10 changes=0 rows=0` при ожидаемом native=True → PASS. Две взаимоисключающие строки `native=1` и `native=0` → PASS для native=True. Полностью отсутствующий marker правильно отклоняется. У реального Godot stdout и log могут дублировать одну и ту же строку — не путать это с двумя разными событиями.

**Исправление:** fullmatch canonical log `^C8\.1b INTERACTIVE_PROBE PASS native=([01]) changes=(\d+) rows=(\d+)$`; ровно один marker в authoritative Godot log, одинаковые копии stdout допустимы только при совпадении, contradictions и any fail marker отклонять. `changes==7` для текущего probe, `rows>0`, `rows==len(csv_rows)`, verify scenario=6, test_mode=interactive, active backend/seed, ordered revision sequence, `interactive_change_count`, sidecar count, отсутствие abort. Отдельно проверять snapshot каждой ревизии, чтобы начальная конфигурация не выдавалась за весь изменяемый эксперимент. Ставить `checks[label]=PASS` после проверки всех evidence.

**Ретест:** wrong native=10, duplicate contradictory markers, 0 changes/rows, wrong row count/revision, wrong scenario, incomplete CSV — FAIL. Два реальных свежих архива: каждый имеет один корректный marker native=0/1, changes=7, rows=10 и соответствующие 10 CSV-строк для каждого backend; дополнительная проверка пройдена.

### R12 — недостаточно строгий completion/ready gate (P1)

**Место:** `run_ab.py:473–489`, `:601–606`. `_benchmark_run` принимает любой `rows=\d+` и проверяет required markers как подстроки. В Extended на строках 810–812 уже есть правильное сравнение с количеством validated rows.

**Воспроизведение R12:** mock `run_process` возвращает exit=0 и строки `STRESS_RESULT status=PASS rows=0`, `HIGH_DENSITY_PREFILL target=1000 actual=10000`. При expected marker `...actual=1000` `_benchmark_run` успешно возвращает paths. CSV не создаётся в mock, поэтому последующий полный pipeline остановился бы; дефект подтверждён на уровне log gate, а не как воспроизведённый полный ложный PASS без файлов.

**Исправление:** выделить `validate_benchmark_log(result, expected_rows, expected_params)` с anchored tokens, one authoritative completion, fullmatch prefill/ready target и actual, exact warm_seconds, порядок marker events. Сверить markers с validated CSV после чтения. Отдельно проверять отсутствие conflicting completion/invalid markers.

**Ретест:** rows=0/wrong rows, actual=10000, duplicate/contradictory status, ready before prefill, incorrect warm duration — FAIL. Positive real evidence PASS.

### R13 — слишком узкий набор runtime error markers (P2)

**Место:** `run_ab.py:67, 374–379`, `compare_ab.py:43–46`, `run_ab.py:390–410` для ожидаемых отрицательных тестов.

**Воспроизведение R13:** в synthetic log передать `ESC[31mERROR: bad ESC[0m` и `FATAL: another` с exit 0. `clean` принимает оба. Обычная строка `ERROR: bad` отклоняется. Это тест парсера, не подтверждение того, что Godot на целевой машине именно так печатает ошибки; фактические crash/nonzero exit по-прежнему отсекаются.

**Исправление:** единая нормализация presentation-only ANSI для анализа логов (не изменять raw logs и byte comparison traces!), обрабатывать подтверждённые engine error formats, SCRIPT ERROR, parse/fatal/crash markers, явно классифицировать WARNING. Ожидаемые negative errors — строгий allowlist конкретного теста. Предусмотреть unknown severity и записи диагностики вместо молчаливого PASS. Не использовать широкую подстроку `error` на произвольном тексте.

**Ретест:** реальные типы ошибок Godot, ANSI-формат, error in stdout/stderr, ожидаемая negative ошибка без сторонней; сохранить исходные logs и SHA.

### R14 — недостоверные profiling samples считаются валидными (P1)

**Место:** `run_ab.py:445–455`. Проверяются только наличие header, наличие строк и хотя бы одного положительного числа у трёх столбцов, но нет `isfinite` и nonnegative для каждого образца. `inf > 0` истинно.

**Воспроизведение R14:** synthetic profiling CSV с valid header, одной строкой `1,2,3`, следующей `nan,-2,inf` для horde_total_ms/horde_act_ms/shots_physics_ms. `validate_profile_capture(..., native=True)` возвращает PASS.

**Исправление:** использовать строгий schema + expected profiling state, `isfinite(x) and x >=0` для каждого применимого поля; различать N/A (например, native-specific metric в GDScript) и 0. Проверять sample basis (`tick_frames`, `all_frames`) и denominators по схеме, ненулевое покрытие именно в ожидаемых окнах. Запретить mixed-mode header; отдельный тест на off режим без stale profiling values. Не считать каждую отдельную метрику обязано >0 в сцене, где операция неприменима.

**Ретест:** NaN, ±Inf, отрицательные, missing, duplicate header, all-zero применимая метрика — FAIL; законные N/A в неприменимом backend — PASS; затем dedicated Performance на согласованных условиях.

### R15 — строгий byte comparator корректен, грамматика trace недостаточна (P2)

**Место:** `compare_ab.py:9–11, 19–40, 67–75`.

**Воспроизведение R15:** взять реальную историческую mortal-native trace. В первой строке заменить координаты на `p=(NOT_A_VECTOR)`, в raw events первого шага — `[not valid event data]`. Модифицированная trace синтаксически принимается `validate_trace`; compare(mutant, mutant) → strict PASS. Compare(original, mutant) → strict FAIL. Существующий Full дополнительно проверяет A/D byte exact historical baseline, что защищает текущий gate от такой совместной мутации при неизменной базе. Не ослаблять это сравнение.

**Исправление:** уточнить trace schema: конечные числовые координаты, ожидаемая форма массивов событий/shot state, допустимые enum/tuple lengths, consistency empty hash/count где применимо; schema validation и byte-exact comparison остаются разными шагами. Валидация raw массивов должна учитывать реальный GDScript format, не предполагать произвольный JSON. Не менять frozen historical probe и baseline в рамках этого исправления без отдельного согласования.

**Ретест:** malformed equal traces должны отклоняться; исходные 6 baseline файлов PASS; любое байтовое различие остаётся strict FAIL, включая CRLF; текущий исторический cross-backend debt остаётся FAIL.

### R16 — PASS offline tests без проверки числа реально выполненных тестов (P2)

**Место:** `run_ab.py:430–442`.

**Воспроизведение R16:** mock `sp.run` выдаёт `returncode=0`, stdout пусто, stderr=`Ran 0 tests\nOK\n`. `run_offline_tests` возвращает 5 PASS statuses. Это слабость контрактного отчёта/исполнителя, не утверждение, что приложенные tests пусты: в текущем audit все 70 реально исполнены.

**Исправление:** runner сохраняет machine-readable counts: discovered/executed/failed/skipped/expected failures; ожидаемый минимальный/точный test manifest для конкретной ревизии, `executed>0` и соответствие expected. Обрабатывать timeout отдельно с сохранением partial stdout/stderr. Не полагаться на строку OK как единственное доказательство.

**Ретест:** zero tests, missing suite, unexpected skips, exit 0 with invalid test summary, timeout — BLOCKED/FAIL; 70/70 actual passed — PASS.

### R17 — нецелые summary counters усекаются (P3)

**Место:** `run_ab.py:175–209`. `int(profile[...])` преобразует данные в int, а не проверяет тип.

**Воспроизведение R17:** в `report_profiles` изменить `target_alive=1000.9`, `minimum_tick_alive=1000.9`, `rows_observed=30.9`, `target_violations=0.9`. Builder PASS, так как значения становятся 1000, 30 и 0. Реальный `validate_extended` производит integer counts, поэтому в текущем штатном pipeline вероятность ниже; это defence-in-depth на границе summary API и future external report rebuild.

**Исправление:** строгие типы int (не bool, не float), nonnegative bounds, exact fields, запрет нецелых counters; единая typed schema. Не округлять количество нарушений к нулю.

**Ретест:** .9 violations и 30.9 rows FAIL; genuine integer counters PASS.

### R18 — неизвестный/mixed active backend принимается анализатором (P2)

**Место:** `analyze_csv.py:101–109`.

**Воспроизведение R18:** в summary fixture заменить `active_native` на `[True, False]`, оставить raw sidecar `backend=C++`. Analyzer возвращает C++ без отказа. Проверка выполняется только для [True, True] или [False, False]; fallback branch отсутствует. `validate_extended` в benchmark-path mixed backend отвергает, но `analyze` как самостоятельный инструмент или Interactive путь может его принять.

**Исправление:** требовать известный supported backend schema и явное соответствие обоих компонентов; mixed режим, если он предусмотрен, должен иметь отдельную идентичность и правила, не выдаваться за чистый C++/GDScript. Для неподдерживаемого mixed — BLOCKED.

**Ретест:** `[True,False]`, `[False,True]`, отсутствующее/неизвестное поле, wrong sidecar label — FAIL/BLOCKED; чистые режимы PASS. Если mixed поддерживается официально, отдельные tests с точным backend tuple.

## 5. Дополнительные статические замечания и ограничения (S01–S09)

Ниже — отдельная категория: не все пункты воспроизведены на Windows, поэтому их не следует смешивать с 18 воспроизведёнными контрпримерами. Наличие строки исходника является подтверждением механизма, но не всегда подтверждением конкретного runtime последствия.

| ID | Приоритет (предл.) | Код и наблюдение | Действие / требуемое доказательство |
|---|---|---|---|
| S01 | P1 | `stress_test.gd:822–843,864–868,1013–1014,1401–1434`: между окнами `_span=null`; возможны непроверенные physics ticks при CSV/I/O и process-frame boundary. Density contract честно говорит inside each measurement window. | Не называть 100% hold непрерывным от начала до конца без отдельного доказательства. Если нужна непрерывность — независимый long-lived population monitor и глобальный tick index, учёт gaps и warmup; тест нарушения между окнами. |
| S02 | P2 | `run_ab.py:545–564` передаёт `warm_seconds=2` для natural Long; `stress_test.gd:640–652` делает `_warm` только при `target>0`. Natural режим начинает наблюдение сразу после start spawner. | Уточнить смысл warm в контракте natural, либо реально выполнить warmup, либо явно `warm_applicable=false`. Не менять natural workload незаметно. |
| S03 | P2 | `stress_test.gd:1662–1690` сначала проверяет `_benchmark_started or benchmark_mode`, а ниже пытается восстановить изменённый `benchmark_mode`. При live edit benchmark_mode=true внешняя ветка `_on_process_end:1050–1053` выставляет abort вместо reject/restore; проба меняет только backend/seed (`probe_interactive.gd:164–180`). | Проверить runtime хот-изменение benchmark/scenario/seed/backend; запретить смешивание режима, ожидаемо restore или явный invalid terminal status. Семантика должна быть согласована. |
| S04 | P2 | `stress_test.gd:1684` и `1591`: для interactive durations нет `is_finite`; CLI float parsing защищён, но Inspector/live paths нет. `1566–1571` alias check — сравнение строк, не canonical path. | Добавить finite и upper bounds при live edits; нормализовать пути Windows/user://, reject aliases и symlink/junction collisions. Проверить только в изоляции, без изменения реальных пользовательских файлов. |
| S05 | P2 | `run_ab.py:679–697` часть preflight/metadata выполняется до `try/finally`; `:430–438` TimeoutExpired может возникнуть до записи offline output. `:867–877` ошибка записи/архивации может затереть исходную ошибку. | Создавать minimal failure manifest с начала управляемого запуска; сохранять phase/exception/partial logs; atomically assemble ZIP, проверять hashes повторно; отдельно сообщать evidence unavailable. Fault injection: invalid repo, timeout, disk full, permission denied. |
| S06 | P2 | `Run-C8.1b-Draft.ps1:5–8,18–33`; `run_ab.py:354–370,655–675`: duration 5–30 min, timeout default 900 s на процесс. 30 min game time обычно уже превышает 900 s wall, особенно GDScript. | Preflight оценка нижнего bound per-profile timeout с warmup и slow simulation, безопасный адаптивный timeout или явный отказ. Не рекомендовать 30-min с default 900 s. PowerShell runtime NOT RUN. |
| S07 | P2 | `run_ab.py:21–26,326–351`: local imports до verify_kit; `dont_write_bytecode` запрещает запись, не чтение кеша. Inventory исключает `__pycache__`/`.pyc`, manifest содержательно не сверяется функцией verify_kit. | Текущий ZIP полностью сверён отдельно и не подозревается в подмене. Для future kit trust — внешне подтверждённый SHA до запуска, свежая чистая распаковка, bootstrap verifier до импорта, проверка manifest и контролируемое cache policy. Не выдавать self-check за подпись доверенного издателя. |
| S08 | P2 | `run_ab.py:664–678,686,744–746,848–849`: version prefix принят за Godot 4.6.3, mode report hardcoded DEBUG editor, source hash final check не доказывает неизменность runtime в промежутке и не изолирует `user://`. | Для воспроизводимости фиксировать expected exe hash/build/actual loaded DLL и renderer из runtime proof; отдельный isolated user data/cache; зафиксировать generated files policy. Не утверждать, что реальный чужой checkout изменялся — этого не проверяли. |
| S09 | P3 | `probe_parity_diagnostic.gd:102,109–135` запускает `Main.tscn` напрямую, а не изменённый stress script. Strict parity traces — хороший контроль неизменности gameplay, но не тест правильности нового измерителя. `test_runner_contract.py:336–386` mock-оркестрация и `test_interactive.py` text assertions не запускают Godot. | Маркировать scope; отдельный end-to-end benchmark lifecycle и controlled negative mutation измерителя, не считать 70/70 доказательством runtime. |

Дополнительно: имена `window_ticks_min/max` в summary означают allowed aggregate bounds, а не наблюдавшиеся min/max одного окна (`run_ab.py:251–260, 285–288`). Переименовать в `aggregate_ticks_min_allowed/max_allowed`, добавить `observed_window_ticks_min/max`, сохранить обратную совместимость через schema_version. `expected_samples_per_row=600` — номинал полного окна, не каждого дробного хвоста. Historical pool из шести ресурсов и Current pool из goblin не эквивалентны по workload. Сравнение их timing не доказывает ускорение. `frame_avg_ms` и raw P99 относятся к tick frames, а не ко всем displayed frames; 60 FPS нельзя выводить из одного среднего tick-frame времени.

## 6. Верификация реальных данных и влияние дефектов

### 6.1. RES-014, пять минут exact-density

Архив с SHA-256 `941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20`, 403 926 B, ZIP 64 entries, CRC PASS, 63/63 internal SHA. Patch в evidence совпадает с kit. Reference check byte exact. Процессы 8/8 exit 0 без timeout. Повторно прочитаны четыре summary CSV и четыре raw tick-frame sidecar. Четыре profile summaries и итоговый report пересобраны исходным кодом Runner.

| Profile | Rows | Physics ticks / samples | Deaths | Tick-frame samples | Максимальная ошибка бюджетного % (п.п.) |
|---|---:|---:|---:|---:|---:|
| Historical Native | 30 | 18 000 | 0 | 18 000 | 0.000333 |
| Historical GDScript | 30 | 18 000 | 0 | 9 000 | 0.000000 |
| Current Native | 30 | 18 000 | 0 | 18 000 | 0.000000 |
| Current GDScript | 30 | 18 007 | 0 | 9 682 | 0.000500 |

Все 120 измерительных окон подтверждают ровно 1 000 живых по captured tick samples, ноль target violations; 600–601 ticks, все row counts и ranges подтверждены. Raw percentages согласованы с округлением; R01/R02/R06 не проявились в этом evidence. `PASS_HIGH_DENSITY_ENDURANCE_ONLY`; `same_backend`, `strict_cross_backend`, `known_baseline_exact` = NOT_RUN в данном отдельном suite. Это не новое исполнение Godot и не доказывает непрерывность вне измерительных окон. RES-014 прежний scoped PASS WITH RISKS сохраняется.

### 6.2. Свежие Extended и Full того же кандидата

На момент проверки Developer STATE §32 (HEAD `acaec3e3...`) фиксирует current-candidate handoff и три новых архива. Из канонической Developer Handoffs папки получены raw bytes двух runtime ZIP, не только metadata. Проверены размер, SHA-256, CRC, точный инвентарь checksum list, `kit_sha256s` против приложенного комплекта, patch hash, byte-exact reference metadata, source inventory 255/255 с единственным изменением stress_test.gd, записанные DLL hashes. Независимый повторный download и проверка FINAL summary ZIP не выполнялись; этот файл не нужен для проверки raw результатов Extended/Full.

| Archive | Drive ID | Size | SHA-256 | Internal hashes |
|---|---|---:|---|---:|
| Extended `20261205-163827-409` | `1zMYVM16LG86cfTIRezcXzTuPX4zZt7GO` | 205 212 B | `f490d861ac1be7d05135259a499306d487cc5ec0760936d0f2e055f0f309045a` | 168/168 |
| Full `20261205-164414-288` | `1ZiUCe_-6BYQtjAdwf7-BinAv-2J3iBoL` | 9 532 071 B | `67eeef1c60913fbf1d53d5f5cfdee37f74612ec9998d648d2f929a061f9c0fec` | 252/252 |

| Проверка | Extended | Full |
|---|---|---|
| Process records | 31: 27 exit 0, 4 expected exit 2 | 49: 43 exit 0, 4 expected exit 2, 2 expected exit 1 |
| Timeout | 0 | 0 |
| Положительные CSV runs, независимо revalidate | 23 (94 measurement rows) | 23 (94 measurement rows) |
| Ожидаемые setup rejection | 4/4 | 4/4 |
| Lifecycle positive/negative/restored | NOT RUN | 6/6 (negative — ожидаемый отказ) |
| Interactive marker + actual CSV | Native 10 rows, GD 10 rows; 7 changes каждый | Native 10 rows, GD 10 rows; 7 changes каждый |
| Extra arrow invariant (end <= target, end <= total shots) | PASS | PASS |
| Runner report | PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY | FAIL_STRICT |

При Full отдельно прочитаны 12 raw trace files и пересчитаны SHA-256. Сопоставлены 4 role streams для каждого сценария с frozen baseline. Все recorded SHA и strict verdicts совпали с пересчитанными. A/D historical exact подтверждён. Получено:

| Scenario | AB | DC | AD | BC | Historical A/D | First diff line / zero-based byte offset (AD и BC) |
|---|---|---|---|---|---|---|
| Mixed | PASS | PASS | FAIL | FAIL | exact / exact | 286 / 87 688 |
| Pack | PASS | PASS | FAIL | FAIL | exact / exact | 1522 / 5 013 785 |
| Mortal | PASS | PASS | FAIL | FAIL | exact / exact | 298 / 111 811 |

Следствие: в этих трассах **нет новой same-backend regression**. Strict cross-backend остаётся FAIL по известному `DEBT-QA-003` (не отключался). Не путать новый Runner audit FAIL с новым gameplay FAIL. Эти два current-candidate архива — технически более релевантная альтернатива отсутствующим историческим raw 2.4e; формальное согласование замены критериев и их регистрация — за координатором/руководителем. Не требуется повторять те же самые Extended/Full только из-за ранее отсутствовавших исторических файлов, если они принимаются как замена. Однако выявленные validator gaps требуют targeted retest после исправления.

## 7. Что именно не покрыто штатными 70 тестами

- 12 strict selftests хорошо защищают byte equality и исторические traces; не проверяют семантическую grammar валидного, но одинаково повреждённого raw state (R15).
- 10 extended tests содержат циклы по разным сценариям и mutation cases, но упускают cross-field invariants R01–R04. Fractional duration fixture заранее генерирует округлённые ticks и поэтому не проверяет producer `_measure` (R05).
- 6 analysis tests защищают raw count, quantiles, seed/config; не сверяют budget ratios, abort, duplicate sidecar fields, machine/build identity (R06–R10, R18). Синтетические fixtures сами содержат проценты, не соответствующие raw tick frames: `test_analysis.py:23–32` указывает 25% >budget при значениях 1–5 ms. Необходимо исправить healthy fixtures вместе с валидаторами, не считать такое значение нормой.
- 16 interactive tests — текстовые assertions наличия функций, строк и последовательности в source, полезны как guard rails, но не тестируют исполнение и schema log/CSV (R11).
- 26 contract tests, включая high-density orchestration, подменяют `_benchmark_run`, `validate_extended` и `analyze` mock-объектами (`test_runner_contract.py:336–386`). Это хорошая проверка ключей/сборки отчёта, но не доказательство корректности связки subprocess → реальные файлы → validator → report. Не проверяют ошибочные runtime marker combinations R12, finite profile values R14, zero tests R16 и нецелые report counters R17.

### Рекомендованная тестовая стратегия

Ввести отдельные слои: (1) immutable fixtures и typed schemas; (2) positive → mutation → restored для каждого инварианта; (3) offline end-to-end с минимальным fake executable, генерирующим полные fixture logs/CSV/sidecars, без mock самих validators; (4) targeted Windows/Godot runtime. При fake executable явно маркировать synthetic и никогда не выдавать его результаты за Godot. Записать coverage по дефектам, включая negative failure codes и гарантированное сохранение failure evidence. Не ослаблять строгие parity assertions для красного исторического долга.

## 8. План исправлений (предложение QA, не утверждённый roadmap)

**Пакет A — доказательная целостность (P1, первым):** R01, R02, R03, R05, R06, R10, R11, R12, R14. R05 требует изменения producer `stress_test.gd`, поэтому согласовать отдельно от чисто внешнего Runner. (9 пунктов P1.) До его принятия не использовать текущие автоматические PASS как единственное основание для следующего среза оптимизации. Минимальный scope остальных исправлений — внешний Runner и тесты. Исправление R10 и R14 обязательно перед dedicated Performance.

**Пакет B — устойчивость (P2/P3):** R04, R07–R09, R13, R15–R18 и S05–S08. Улучшить журналирование, manifest schema и path/cache policy. Приоритет корректировки S01–S04 определить после решения, нужен ли непрерывный монитор, новые режимы и изменения interactive contract. Не смешивать с gameplay или C++.

**Выходные критерии следующей версии:**

- Прежние 70/70 сохраняются, все 18 обнаруженных контрпримеров перестают проходить как успешные там, где это ожидаемое отрицательное условие. R05 — согласованная integer tick plan и проверка producer, а не только изменение Python ожидания.
- Установлены exact source/patch/Runner SHA. Для изменений только Python повторная проверка текущих архивов новым validator должна быть возможна без перепаковки оригиналов; если producer изменится, новый candidate SHA и отдельный runtime evidence.
- Точные positive/negative/restored проверки и изолированные fault-injection tests; сохранение полного evidence при failure/timeout.
- Отдельный Windows short smoke после изменения producer/оркестрации; 5-minute density по необходимости согласованного gate. Дробный runtime tail тестировать специально. Восстановление baseline и strict matrices остаётся byte exact; не изменять исторические trace bytes.
- Performance — только с одобренными одинаковыми условиями, raw sidecars, проверкой complete profile capture, 1000/2000/3000 и повторами, без вывода о 60 FPS до согласованного threshold. Решающие измерения на ПК руководителя.
- Release/интеграция — отдельные решения и доказательства. C8.2 автоматически не запускать. DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a остаются отдельными задачами; PERF-PRE-GAMEPLAY-001 сохраняется.

## 9. Команды воспроизведения и комплект QA-артефактов

Воспроизведение выполнено в отдельной временной директории; исходные файлы не редактировались. Для повторной проверки распаковать исходный ZIP в свежую папку `kit`. Скрипт `qa_c81b_runner_repro.py` использует штатные test fixtures, мутации данных и mock subprocess; не требует Godot. При передаче пути `--evidence` ему нужна распакованная копия RES-014. `qa_c81b_verify_runtime_evidence.py` читает два оригинальных runtime ZIP, проверяет их в temporary directories, перепроверяет CSV/logs/traces. Вторая программа не запускает Windows-приложения и не меняет repo. Воспроизвести на Python 3.13.5:

```bash
python qa_c81b_runner_repro.py /path/to/kit --evidence /path/to/extracted-res014
python qa_c81b_verify_runtime_evidence.py /path/to/kit Extended.zip Full.zip
```

Дополнительный скрипт печатает `REPRODUCED` при обнаружении дефекта (а не при прохождении будущего исправленного gate). После исправлений его следует использовать как список негативных сценариев и преобразовать в regression assertions, ожидающие отклонения повреждённых данных. `NOT_REPRODUCED` необходимо исследовать: это может означать как исправление, так и неподходящий fixture. Полные console outputs приложены к отчёту. Локальные тесты и записи результатов не содержат исходных закрытых raw evidence, личных данных или production game files.

## 10. Заключение и передача координатору

**QA verdict: FAIL для надёжности Runner Draft-02.4h как единственного автоматического критерия качества.** Обнаружены 18 конкретных воспроизведённых контрпримеров, из которых 9 предложены как P1. R05 — расчётный/статический producer mismatch с реальным Python validator rejection, Windows runtime NOT RUN. Дополнительно 9 статических замечаний/ограничений. Это не означает, что уже полученные доказательства ложны: RES-014 подтверждён, Extended current-candidate независимо перепроверен, Full current-candidate подтверждён как `FAIL_STRICT` по известному долгу, AB/DC byte identical. Из архивов не следует Performance certification/Release proof.

Координатору: зарегистрировать отчёт, локальные ID и согласовать реальные приоритеты, не менять ранее подтверждённый scoped evidence verdict и не принимать milestone вместо руководителя. Уточнить статус Developer STATE §32 и зарегистрировать свежие exact 2.4h Extended/Full как предлагаемую замену старых 2.4e evidence; не считать старые документы более авторитетными, чем актуальный handoff. Решить с руководителем scope Runner hardening/targeted retest и обязательность Performance/Release/natural-spawner в текущем milestone. Разработчику — предложить отдельный Runner fix plan, не интегрировать игровой код и не расширять gameplay scope без согласования. После исправления QA повторит новые контрпримеры и проверит exact evidence. Никаких изменений игрового кода, исходного kit, Drive ownership/sharing, чужих STATE или `coordination/` в этом аудите не требуется.

**Статус работы QA по данному аудиту: исследование завершено, отчёт и воспроизводимые материалы подготовлены.** Полный C8.1b-FINAL и окончательная приёмка не объявляются завершёнными.
