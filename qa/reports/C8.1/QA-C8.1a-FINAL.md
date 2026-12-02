# QA-C8.1a-FINAL — финальная независимая проверка опубликованного C8.1a

02.12.2026 | QA-инженер | задачи [QA-C8.1a-FINAL](../../../coordination/TASKS.md) и [QA-DOC-C8.1a-FINAL](../../../coordination/TASKS.md) | предыдущий отчёт: [QA-C8.1AB-002](QA-C8.1AB-002.md).

- **Проверенный полный SHA кода:** `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- **Родитель опубликованного коммита:** `5fbc6f1d800a3d097665b421dc4107f904838bcd`.
- **Базовый SHA функционального кандидата в предыдущем QA:** `e832a45983b37111b5a9b1c45a5c92f6fbca97cd`; SHA-256 патча `C8.1a-lifecycle-separation.patch`: `5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e`.
- **HEAD / ветка на момент публикации этого отчёта:** `7f02f102bb9b7670c14a11034747755270c477b8`, `main`. Compare от игрового SHA до HEAD: 52 коммита вперёд, 0 назад; 14 изменённых путей — только `coordination/`, `plans/DEVELOPER_STATE.md` и `qa/QA_STATE.md`. Изменений игрового кода после C8.1a нет.
- **Локальные изменения:** в опубликованном коммите нет локального/постороннего diff. Патч не включён в репозиторий отдельным файлом; он использован как эталонный материал для сверки.
- **DLL:** Debug SHA-256 `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e`; Release SHA-256 `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`.
- **Объём:** исправление QA-001 (нулевое расстояние в separation); QA-002 (единая доступность/inactive, invalidation устаревших целей, lifecycle/retire); lifecycle regression test; сохранение native C++ и GDScript fallback. Сцены, баланс, спавн и инструменты профилирования в коммит не включены.
- **Критерии:** [QA_RULES](../../QA_RULES.md), [TEST_PLAN](../../TEST_PLAN.md), [REGRESSION](../../REGRESSION.md), C8.1a handoff v2 и решение руководителя о выделении исторического Shots parity расхождения в отдельный технический долг.
- **Среда прежних тестов:** Windows 10, Intel Core i5-9400F, NVIDIA RTX 4060, Godot 4.6.3.stable.steam.7d41c59c4, Mobile/D3D12, 1280×720 окно / 640×360 viewport, seed 7, 60 физических тиков/с. Производительность измерялась на ПК руководителя; это не многоплатформенная проверка.
- **Итоговый verdict: PASS WITH RISKS** для опубликованного функционального объёма C8.1a на SHA `bbe494e...`. Руководитель отдельно подтвердил окончательную приёмку и закрытие C8.1a 02.12.2026 (DEC-010 в `coordination/DEV_LOG.md)). Этот отчёт документирует переданное заключение; публикация отчёта сама по себе не запускает повторные тесты.

## 1. Резюме руководителю

Опубликованный коммит `bbe494e` находится в актуальной истории `main` и содержит согласованный набор из 10 файлов. После него в `main` добавлены 52 административных коммита; compare показывает изменения только в координационной документации и ролевых STATE-файлах. Игровые исходники, сцены и инструменты профилирования после C8.1a не менялись.

Сверка состава коммита, опубликованных бинарных файлов и ранее полученных тестовых материалов позволяет подтвердить, что исправления QA-001/QA-002 вошли в опубликованный срез. Предыдущие функциональные тесты и A/B трассы не выявили новых регрессий внутри native backend и внутри GDScript fallback. Четыре изолированные мутации GDScript/bridge были обнаружены тестами. Средние показатели производительности не показывают существенной общей деградации; локальное увеличение стоимости separation при 3000 врагах оставлено под наблюдением.

**Граница доказательств:** функциональные ZIP-артефакты относятся к локальному кандидату на базе `e832a45` с применённым патчем, а не к новому запуску чистой копии опубликованного `bbe494e`. Патч и состав опубликованного коммита сопоставлены, а Debug DLL имеет тот же SHA-256, что и в smoke-артефакте. Однако отдельный повторный запуск Godot на точном опубликованном SHA в финальном аудите не выполнялся. Release DLL опубликована и идентифицирована по SHA-256, но её runtime-загрузка и smoke не проверялись. Эти ограничения раскрыты и вынесены в отдельные задачи; они не скрываются под PASS.

Руководитель принял C8.1a с вердиктом QA PASS WITH RISKS. Приёмка относится только к C8.1a, не к C8.1b.

## 2. Методика и фактические проверки

| ID | Метод / сценарий / команда | Ожидаемое | Фактическое | Статус | Артефакт |
|---|---|---|---|---|---|
| GIT-001 | Проверка опубликованного SHA и commit diff | SHA доступен в main; только согласованные файлы | `bbe494e` доступен; ровно 10 файлов, перечислены ниже | PASS | GitHub commit |
| GIT-002 | Compare `bbe494e` → актуальный main | После среза нет игрового кода | 52 коммита вперёд, 0 назад; 14 изменённых путей только coordination/, plans/DEVELOPER_STATE.md, qa/QA_STATE.md | PASS | GitHub compare |
| GIT-003 | Сверка состава с C8.1a handoff/patch | Только согласованный lifecycle/separation объём | Состав и изменения соответствуют C8.1a; scenes/ и profiling tools не затронуты | PASS | Commit diff, handoff v2, patch |
| BIN-001 | Debug DLL: SHA-256 и статическая структура | Ожидаемый бинарник, x86-64 PE DLL | SHA-256 совпал; файл 435 200 байт; PE32+ x86-64, присутствует экспорт и lifecycle marker. Runtime-проверка ограничена предыдущим Debug smoke кандидата | PASS WITH RISKS | GitHub bin/, DEVELOPER_STATE |
| BIN-002 | Release DLL: SHA-256 и статическая структура | Ожидаемый Release бинарник | SHA-256 совпал; файл 401 920 байт; PE32+ x86-64. Отдельный Godot runtime/export smoke не выполнялся | PASS WITH RISKS | GitHub bin/, DEVELOPER_STATE |
| REG-001 | Smoke/import и lifecycle parity test | Импорт успешен, Native Core активен, целевой тест проходит | В переданном smoke ZIP: 2/2 PASS; native core path подтверждался тестом. Артефакт собран на базе e832a45 + patch, не на чистом bbe494e | PASS WITH RISKS | S1 |
| REG-002 | Воспроизведение старых QA-001/002 дефектов и исправленной версии | Старый код воспроизводит дефекты; новый устраняет их в обоих backend | В старом native и GDScript дефекты воспроизведены; исправленный кандидат прошёл целевые пробы обоими backend | PASS (предыдущий QA) | S2 |
| REG-003 | A/B traces: mixed / pack / mortal | Нет новых различий внутри каждого backend | A/B (old/new native) совпали во всех трёх сценариях; D/C (old/new GDScript) совпали во всех трёх | PASS (предыдущий QA) | S2–S4 |
| REG-004 | Четыре намеренные мутации | Каждая поломка обнаруживается; восстановленный код проходит | break-coincident, break-contact-mask, break-revision, break-retire-clear обнаружены; все restored проверки прошли. Мутации — GDScript/bridge, не C++ | PASS WITH RISKS | S2 |
| REG-005 | Строгая native/fallback parity | Полное совпадение всех событий и row IDs | Между backend сохраняется историческое расхождение retire/hit и row IDs; оно присутствует до и после C8.1a. Assertions оставлены активными | ACCEPTED DEBT / NOT PASS | S2–S4 |
| PERF-001 | RAMP 100–3000 врагов | Нет существенной общей деградации | Средние значения изменились от −3,8% до +2,1%; separation cost при 3000 вырос на 16,9% (+0,255 мс). Baseline raw CSV и scene diffs не были повторно доступны для полной сверки | PASS WITH RISKS | CSV-01, QA-C8.1AB-002 |
| PERF-002 | PROJECTILES 0/100/1000 arrows | Нагрузка создаётся, нет попаданий по трупам/dead shots/orphans | При 1000 arrows — 13 000 fired; corpse_hits=0, dead_shots=0, orphans=0. Среднее +1,5…+2,9% к baseline | PASS (предыдущий QA) | CSV-02, QA-C8.1AB-002 |
| PERF-003 | MASS_DEATH 100/500, native on/off и повторы | Корректный lifecycle и стабильные повторные замеры | Два повторных native-on прогона по 500 смертей: mean 3,950/3,946 мс; deaths=kills, xp_lost=0, corpse_hits=0, dead_shots=0, orphans=0. Первоначальный пик не повторился | PASS WITH RISKS | CSV-03–CSV-06 |
| REG-006 | Release runtime, clean import/smoke на точном bbe494e | Опубликованная Release DLL загружается и проходит lifecycle smoke | В финальном аудите Godot не запускался; Release runtime не проверен. Старый smoke относится к локальному candidate worktree | NOT RUN | Отдельная задача QA-RELEASE-001 |
| REG-007 | C++ mutation/rebuild | Native source mutation обнаруживается после пересборки | Намеренные поломки с пересборкой C++ не проводились | NOT RUN | QA-NATIVE-001 |
| REG-008 | Per-target gem/drop и callback/reentrancy | Один gem на настоящую смерть при наличии ресурса, ноль на despawn; безопасные callbacks | Полный per-target набор и callback/reentrancy assertions не подтверждены | NOT RUN | QA-LIFECYCLE-001 |

### 2.1 Состав опубликованного коммита

Коммит `bbe494e` содержит ровно 10 файлов:

1. `bin/libhorde_core.windows.template_debug.x86_64.dll`
2. `bin/libhorde_core.windows.template_release.x86_64.dll`
3. `native/src/horde_core.cpp`
4. `native/src/horde_core.h`
5. `scripts/debug/lifecycle_parity_test.gd`
6. `scripts/debug/lifecycle_parity_test.gd.uid`
7. `scripts/horde.gd`
8. `scripts/resource_classes/weapon/aoe_zone.gd`
9. `scripts/resource_classes/weapon/projectile_weapon_data.gd`
10. `scripts/shots.gd`

В коммите нет игровых сцен, stress test сцен или инструментов профилирования. Последующие 52 коммита main не добавили изменений игрового кода.

### 2.2 A/B и функциональные сценарии

Предыдущий QA проверял три трассы:

- Mixed Horde — 3600 шагов.
- Dense Pack — 1200 шагов.
- Player Death — 355 шагов, смерть игрока на шаге 235.

Сравнения:
- A/B — старый и новый native C++;
- D/C — старый и новый GDScript fallback;
- B/C — новый native против нового fallback.

A/B и D/C совпали во всех трёх сценариях. B/C не совпали; аналогичное семейство расхождений уже присутствовало в A/D до C8.1a. Поэтому это не новая межверсионная регрессия C8.1a, но строгая cross-backend parity не достигнута.

Четыре негативные мутации были внесены в GDScript/bridge: нулевое направление separation, маска контакта, target_revision и очистка EffectTable при retire. Все были обнаружены с целевой диагностикой и exit 1; после восстановления проверки завершились exit 0. Прямой C++ mutation/rebuild этим не покрывается.

## 3. Измерения

Все значения — миллисекунды. Средние baseline/candidate приведены из ранее проверенных материалов QA-C8.1AB-002; candidate CSV были прочитаны в предыдущем аудите. В финальном аудите baseline raw CSV не перечитывались повторно, поэтому performance вывод остаётся условным.

### RAMP — native C++, profiling on

| Врагов | Baseline mean | Candidate mean | Изменение | Candidate P99 / max |
|---:|---:|---:|---:|---:|
| 100 | 2,033 | 1,972 | −3,0% | 2,802 / 3,424 |
| 500 | 3,926 | 3,777 | −3,8% | 6,729 / 9,350 |
| 1000 | 6,062 | 5,996 | −1,1% | 12,035 / 14,589 |
| 2000 | 10,269 | 10,437 | +1,6% | 22,594 / 31,060 |
| 3000 | 14,668 | 14,983 | +2,1% | 32,703 / 39,180 |

Separation component:
- 1000 врагов: 0,356 → 0,385 мс (+8,1%);
- 2000: 0,859 → 0,974 мс (+13,4%);
- 3000: 1,512 → 1,767 мс (+16,9%, +0,255 мс).

При 3000 врагах candidate mean 14,983 мс, P99 32,703 мс, max 39,180 мс. Среднее укладывается в бюджет 60 FPS, отдельные тяжёлые кадры превышают его. Повтор RAMP 2000/3000 остаётся открытой задачей.

### PROJECTILES — native C++, profiling on

| Arrows requested | Baseline mean | Candidate mean | Изменение | Candidate P99 / max |
|---:|---:|---:|---:|---:|
| 0 | 5,800 | 5,970 | +2,9% | 12,114 / 23,442 |
| 100 | 5,960 | 6,132 | +2,9% | 12,187 / 17,798 |
| 1000 | 6,373 | 6,470 | +1,5% | 33,612 / 34,874 |

При 1000 arrows зарегистрировано 13 000 попыток/выстрелов; на завершении окна 0 активных тестовых стрел. corpse_hits=0, dead_shots=0, orphans=0. Синтетическая нагрузка 1000 arrows увеличила mean примерно на 8,4% относительно нулевой нагрузки в candidate прогоне.

### MASS_DEATH — native on/off

Два повторных candidate прогона с 500 смертями:
- mean 3,950 и 3,946 мс;
- P99 6,927 и 6,626 мс;
- max 11,319 и 11,666 мс;
- deaths совпали с kills;
- xp_lost=0, corpse_hits=0, dead_shots=0, orphans=0.

Сообщённый baseline mean — 3,830 мс; рост повторных candidate mean составляет около 3,1%. Первоначальный max 18,712 мс в двух повторах не воспроизвёлся.

### Ограничения сопоставимости

- Производительность измерялась на одном ПК руководителя: Windows 10, Intel Core i5-9400F, NVIDIA RTX 4060, Godot 4.6.3, Mobile/D3D12.
- Candidate CSV имели profiling=true; profiling-off контроль не предоставлен.
- Baseline raw CSV и полные diff/hash GUI-сцен в финальном аудите повторно не проверялись.
- Эти результаты не являются многоплатформенным performance certification.

## 4. Дефекты и риски

| ID | Серьёзность | Ожидание → факт | Доказательство | Влияние / рекомендация |
|---|---|---|---|---|
| QA-001 | High, CLOSED | Совпавшие тела должны получать конечный ненулевой антисимметричный push → исправлено | Опубликованный source diff и предыдущие native/GD functional tests | Закрыт на bbe494e; повторно открывать только при новом воспроизведении |
| QA-002 | High, CLOSED | Удалённая/умершая цель недоступна сразу, stale target invalidated → исправлено | _inactive, target_revision, generation/retire и предыдущие lifecycle tests | Закрыт на bbe494e; повторно открывать только при новом воспроизведении |
| DEBT-QA-003 | Medium, accepted technical debt | Полная native/fallback event и row-ID parity → историческое расхождение сохраняется | A/D расходились до C8.1a; B/C повторяет то же семейство различий | Не включать в C8.1a; strict parity assertions оставить активными и красными; отдельный handoff |
| QA-RELEASE-001 | Medium | Release DLL должна загружаться в Godot и пройти smoke → runtime не проверен | SHA/PE статическая проверка; нет Release runtime log | Отдельный функциональный запуск Release DLL на точном bbe494e |
| QA-NATIVE-001 | Medium | Тесты должны обнаруживать C++-регрессию после пересборки → не проверено | Четыре мутации были GDScript/bridge only | Добавить C++ source mutation/rebuild test в изолированной задаче |
| PERF-C8.1a | Medium | Сопоставимая производительность → separation +16,9% при 3000 | Candidate RAMP и сообщённые baseline mean; baseline raw/scene hashes не перечитаны | Повторить RAMP 2000/3000 с одинаковыми сценами и полным набором mean/P99/max |
| QA-LIFECYCLE-001 | Medium | Один gem на настоящую смерть, ноль на despawn; безопасные callbacks → полный набор assertions отсутствует | Stress counters подтверждают deaths=kills и xp_lost=0, но не per-target gem/reentrancy | Добавить per-target и callback/reentrancy assertions по handoff |
| C8.1b | Вне области | Отдельная независимая приёмка → не выполнялась | Нет handoff/кандидата/QA verdict в этом аудите | Не распространять C8.1a acceptance на C8.1b |

## 5. Доказательная база и ограничения

### 5.1 Опубликованный GitHub код

- Игровой коммит: [bbe494e7ba127b560aba87d233551e53f1ab78de](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de).
- Проверенный административный HEAD при публикации отчёта: `7f02f102bb9b7670c14a11034747755270c477b8`.
- Compare: 52 commits ahead, 0 behind; изменённые после игрового коммита пути — только coordination/, plans/DEVELOPER_STATE.md и qa/QA_STATE.md.
- Список 10 файлов коммита приведён в разделе 2.1.

### 5.2 DLL

| Бинарник | Размер | SHA-256 | Git blob SHA |
|---|---:|---|---|
| Debug | 435 200 байт | `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e` | `4dd52e3fcd57a09eb513d83686cbb7737b810174` |
| Release | 401 920 байт | `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2` | `b4a1fa88a4b4e19f35a062ed99338b22111ec1af` |

SHA-256 совпадают с ожидаемыми значениями, указанными в финальной проверке и developer state. Статическая проверка подтверждала PE32+ x86-64 и наличие ожидаемого entry point/lifecycle marker. Хеш подтверждает идентичность бинарного файла, но сам по себе не доказывает воспроизводимость сборки из исходников. Debug использовался в прежнем smoke артефакте с тем же SHA; Release runtime не проверялся.

### 5.3 ZIP evidence из QA-C8.1AB-002

| ID | Артефакт | SHA-256 | Содержание |
|---|---|---|---|
| S1 | `results-20261202-182129-152313-smoke(2).zip` | `7cdc8672d082f44920a99bb7a1bd85dd5fbac439f00afcf2b07fa5beb69d34d2` | 7 entries; 2/2 smoke checks |
| S2 | `results-20261202-182412-326015-audit(2).zip` | `825cbe9a36fa826134f83c354f161f6150e01e646cebe0ff115b84e4e505d355` | 58 entries; 19/20 checks, один известный cross-backend parity mismatch |
| S3 | `results-20261202-182830-934220-parity-diagnostic(2).zip` | `9aae896a61b4181211a7e5c973e9227df087a5bfe7cf06c79997a85fe3ab0584` | 23 entries; 6 диагностических запусков |
| S4 | `results-20261202-183421-314576-parity-remaining(2).zip` | `92cf153ae6bf5eba042b3988b83efbbeeebbd7f5ea9bbb070f3fdd5f7fe7a618` | 39 entries; 10 запусков pack/mortal |

Все четыре ZIP ранее прошли CRC check. Их report.json указывает базу e832a45, patch SHA и Debug DLL SHA. S1 smoke выполнялся в локальном patched worktree; это не доказательство свежего запуска на чистом опубликованном bbe494e.

### 5.4 Candidate CSV из предыдущего QA

| Артефакт | SHA-256 |
|---|---|
| `ramp_2026-12-02_18-43-33.csv` | `9202fd1d95256b659dbe464496f94706bf4c2fa0a9c6d6d8437ead8b9c278574` |
| `projectiles_2026-12-02_18-48-19.csv` | `18963543714308e4041754249c34e30a8bfe7f48af5024841caf25711e56c47b` |
| `death_2026-12-02_18-50-49.csv` | `14f455dd11f663abf67101222502b0c9c14bf037587114023a0e769e0dfff369` |
| `death_2026-12-02_18-51-22.csv` | `5012a4546cf24360443dcdbbb41254811f10c9e16b985965c8da247c5786143b` |
| `death_2026-12-02_18-57-14.csv` | `9514a8b48e059551d3b4b8a8375d4b405a9323caa6248fb07c5c02fabd6977c3` |
| `death_2026-12-02_18-57-48.csv` | `a32df18db7c8d8f8212ccab6feced734df0fe50176107c5f5cad9a697a6b24fd` |

Baseline raw CSV и точные GUI scene diffs в финальном аудите не были повторно доступны для независимого чтения. Числа baseline в разделе 3 сохранены как результаты предыдущего QA, а не представлены как новые вычисления.

### 5.5 Не выполнено в финальном аудите

- Новый импорт и запуск Godot на чистой копии точного `bbe494e`.
- Повторный запуск lifecycle_parity_test на опубликованном SHA.
- Release DLL runtime load и Release smoke.
- C++ mutation/rebuild.
- Повтор RAMP 2000/3000 на подтверждённо одинаковых сценах с baseline raw CSV.
- Полный per-target gem/despawn и callback/reentrancy набор.
- Полная побайтовая воспроизводимость Debug/Release DLL из опубликованных исходников.

Эти ограничения зарегистрированы отдельными задачами и не выдаются за выполненные проверки.

## 6. Заключение и передача

**Итоговый QA verdict: PASS WITH RISKS.**

QA рекомендует окончательную приёмку функционального объёма C8.1a. Руководитель 02.12.2026 явно принял и закрыл C8.1a с этим verdict (DEC-010, `coordination/DEV_LOG.md`; актуальный статус отражён в `coordination/TASKS.md`).

Основания:
1. Проверенный игровой SHA находится в актуальной истории main; состав коммита — ровно 10 согласованных файлов.
2. После игрового коммита нет изменений игрового кода.
3. Исправления QA-001 и QA-002 включены в опубликованный исходный код и подтверждены предыдущими функциональными/регрессионными испытаниями.
4. Debug и Release DLL опубликованы; SHA-256 обеих совпадают с ожидаемыми.
5. Предыдущие A/B, stress и negative mutation результаты не показывают новой регрессии в пределах проверенных сценариев.
6. Исторический cross-backend Shots divergence явно оставлен отдельным долгом; строгие parity assertions остаются активными и красными.

**Оставшиеся задачи, не отменяющие приёмку C8.1a:**
- `DEBT-QA-003` — исторический порядок retire/hit и row IDs; отдельный handoff, strict parity не отключать.
- `QA-RELEASE-001` — отдельный запуск опубликованной Release DLL в Godot.
- `QA-NATIVE-001` — C++ mutation/rebuild.
- `PERF-C8.1a` — повтор RAMP 2000/3000 и полная сверка baseline/scene conditions.
- `QA-LIFECYCLE-001` — per-target gem/drop и callback/reentrancy assertions.

C8.1b настоящим отчётом не оценивается и не принимается; для него нужны отдельные handoff, кандидат, тесты и QA verdict.

**Решение руководителя:** C8.1a принят и закрыт 02.12.2026. QA-001/002 закрыты; QA-003 остаётся открытым принятым техническим долгом. Отдельные остаточные проверки продолжаются по своим задачам.

В рамках публикации настоящего документа изменяются только `qa/reports/C8.1/QA-C8.1a-FINAL.md` и `qa/README.md`. Игровой код, `coordination/`, `plans/` и документы других ролей не изменяются.
