# QA-RELEASE-001-001 — Mixed Native Release trace

**Дата:** 2026-12-03  
**Роль:** независимый QA  
**Задача:** QA-RELEASE-001  
**Предыдущий отчёт:** QA-C8.1a-FINAL (приёмка C8.1a; не является Release runtime verdict).

- **Проверенный полный SHA игрового кода:** bbe494e7ba127b560aba87d233551e53f1ab78de.
- **Историческая база сравнения:** Mixed Native Debug trace из S3, member B-new-native.trace.txt; baseline manifest указывает историческую базу e832a45983b37111b5a9b1c45a5c92f6fbca97cd + C8.1a patch SHA-256 5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e.
- **Административный HEAD на момент проверки:** 4be960a22efc533b36ed9d9c3c326b3b253116da.
- **Release DLL:** 401 920 bytes; SHA-256 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2; Git blob b4a1fa88a4b4e19f35a062ed99338b22111ec1af at the published game commit.
- **GDExtension descriptor:** SHA-256 fd12f675c357494d35a89c6faf6ac647879ef42e93158675a61d923e735d1023.
- **Объём:** только сценарий Mixed Native Release — подтверждение Release DLL load, native backend activation, trace completeness и same-backend comparison с историческим Native Debug baseline.
- **Среда:** Windows x86_64; Godot Editor/export 4.6.3.stable.steam.7d41c59c4; exported runtime сообщает 4.6.3.stable.official.7d41c59c4; headless, fixed FPS 60, seed 7, 3 600 physics steps, viewport 640×360 / window 1280×720.
- **Итоговый verdict:** **PASS WITH RISKS** — только для Mixed Native Release trace. Общая задача QA-RELEASE-001 остаётся OPEN.

## 1. Резюме руководителю

Сценарий Mixed Native Release фактически завершился успешно. Process record показывает PID 15348, exit code 0, timeout=false. Runtime сообщил release=true, debug=false, editor=false. Фактически загружен один модуль libhorde_core.windows.template_release.x86_64.dll, Debug DLL не загружена; путь находится внутри ожидаемого Release export. SHA-256 загруженного модуля совпадает с опубликованной Release DLL.

Release trace восстановлен из пользовательского каталога Godot и проверен независимо. Он содержит 3 600 последовательных step rows (1…3600), а его байты полностью совпадают с историческим Mixed Native Debug baseline: одинаковые размер 2 271 789 bytes и SHA-256 30dbabd95e0d903c6cc99c6f12dc153fd7f776090852855a7c53f5ce0965d43a; прямое byte comparison также вернуло equality=true.

**Runner Kit v3 дал false negative при обнаружении trace.** Его report.json сохранил BLOCKED_OR_FAILED и пустой trace_records, потому что искал файл по пути с искажённой кодировкой кириллического имени Windows-профиля. При этом process record и Godot log показывают завершение прогона, TRACE DONE и корректный путь в Godot log; восстановленный trace существует и прошёл проверку целостности и baseline comparison. Это дефект обнаружения артефакта в runner, а не ошибка игрового прогона.

Вердикт ограничен одним сценарием. Он не подтверждает остальные пять Release traces, строгую Release Native/GDScript parity или завершение QA-RELEASE-001.

## 2. Методика и фактические проверки

Проверка выполнена как независимый разбор переданного evidence ZIP, его исходных файлов, process JSON, stdout/stderr, Godot logs, launcher/probe scripts и опубликованного GitHub DLL. QA не запускала Windows/Godot повторно в собственной среде; runtime execution подтверждается переданными process records и логами.

| ID | Метод / сценарий | Ожидаемое | Фактическое | Статус | Артефакт |
|---|---|---|---|---|---|
| REL-MIXED-01 | Godot Windows Release export | Export завершается без ошибки | export-release-trace: exit 0, timeout=false; экспортированный DLL присутствует | PASS | logs/export-release-trace.process.json; exported-release-trace.dll |
| REL-MIXED-02 | Фактическая загрузка GDExtension | Одна опубликованная Release DLL; Debug DLL отсутствует | release_count=1, debug_count=0; loaded path внутри release-trace export; loaded SHA-256 совпадает | PASS | logs/mixed-release-native1.process.json |
| REL-MIXED-03 | Release flags и native backend | Release runtime, обе native-класса доступны, активен Native Horde и Native Shots | release=true, debug=false, editor=false; HordeCore/ ShotsCore созданы; lifecycle_version=1; crowd=true, shots=true | PASS | logs/mixed-release-native1.stdout.log; qa_release/trace_launcher.gd; qa_release/probe_parity_diagnostic.gd |
| REL-MIXED-04 | Полнота trace | 3 600 последовательных шагов и итоговый marker | 3 600/3 600 step rows, 1…3600 без пропусков; 3 600 extra rows; TRACE DONE steps=3600 | PASS | traces/release-mixed-native1.trace.txt; mixed-release-native1.godot.log |
| REL-MIXED-05 | Coverage сценария | Mixed Horde, выстрелы, попадания, смерти и все типы врагов | fires=8150, enemy_fires=1808, hits=4222, deaths=164, kinds=6, player_death=-1 | PASS | mixed-release-native1.stdout.log |
| REL-MIXED-06 | Release Native против исторического Native Debug | Побайтное совпадение полного trace | SHA-256 совпадает; размер совпадает; byte comparison=true | PASS | Release и baseline trace |
| REL-MIXED-07 | Runner v3 artifact discovery | Runner находит trace по output path | report.json сообщает отсутствующий файл и trace_records=0, хотя процесс завершился с exit 0, trace восстановлен и валиден | FAIL — false negative harness | report.json; recovery/TRACE-RECOVERY-RECORD.md; process/Godot logs |

### Trace completeness — точная граница

Probe записывает на каждом из 3 600 шагов агрегированные поля и SHA-256 проекций player/enemies/shots/zones/behavior/events; на каждом шаге имеется строка extra. Raw events и raw shots arrays записаны для первых 160 шагов, как задано probe. Полный enemy dump отключён параметром dump=0. Это не пропуск: такой формат и настройки применены к историческому baseline, а Release trace совпадает с ним побайтно.

### Проверка Release DLL

- GitHub file: bin/libhorde_core.windows.template_release.x86_64.dll at bbe494e7ba127b560aba87d233551e53f1ab78de.
- GitHub blob SHA: b4a1fa88a4b4e19f35a062ed99338b22111ec1af.
- QA получила опубликованные bytes через GitHub contents API и независимо вычислила SHA-256: 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2.
- SHA-256 локального exported-release-trace.dll и exported-release-lifecycle.dll из ZIP тот же; оба файла по 401 920 bytes.
- process module proof сообщает тот же SHA для реально загруженного модуля; путь внутри ожидаемого Release export, release_count=1, debug_count=0.
- GDExtension descriptor содержит отдельные Windows debug/release mappings; его SHA-256 совпадает с source-manifest.

## 3. Измерения

N/A. Это correctness/trace comparison, не performance benchmark. Mean/P99/max не измерялись и из этого сценария не выводятся.

## 4. Дефекты и риски

| Локальный ID / известный ID | Серьёзность | Ожидание → факт | Воспроизведение / доказательство | Влияние / рекомендация |
|---|---|---|---|---|
| F-01 / Runner Kit v3 path detection | Medium | Runner должен обнаружить файл, созданный в user://; отчёт заявил, что файла нет | В report.json путь содержит mojibake в компоненте Windows user-profile; stdout также содержит искажённую строку, тогда как Godot log показывает корректный Unicode path. Восстановленный файл валиден | False negative автоматического harness. Использовать Unicode-safe path handling или ASCII output directory; runner должен проверять фактический file path и SHA, а не полагаться на декодированный stdout |
| R-01 / provenance recovery | Low | Восстановленный файл должен быть связан с конкретным процессом | Recovery record документирует копирование из Godot user data dir; process exit 0 + TRACE DONE подтверждают, что probe открыл, закрыл и завершил запись. QA не имеет доступа к исходной Windows filesystem metadata/copy log | Сохранить recovery record и hash. При следующих прогонах записывать абсолютный output path и trace SHA непосредственно в машинный process report |

**Root-cause qualification:** ложное отсутствие trace подтверждено. Симптом согласуется с проблемой кодировки пути: captured stdout содержит искажённое имя профиля, а Godot log — корректное. Исходный PowerShell/Runner v3 resolver в ZIP отсутствует, поэтому внутреннюю реализацию path parsing и точную строку, вызвавшую false negative, QA независимо не воспроизвела.

## 5. Доказательная база и ограничения

**Переданный пакет:** QA-RELEASE-001-evidence-recovered(1).zip; 6 037 371 bytes; SHA-256 9a18892b0b97a5cf9c11db3ea0139fc01e04954cdbf798c631782733c2db0372; ZIP CRC test PASS.

Ключевые материалы внутри пакета:

| Артефакт | SHA-256 / значение | Назначение |
|---|---|---|
| traces/release-mixed-native1.trace.txt | 30dbabd95e0d903c6cc99c6f12dc153fd7f776090852855a7c53f5ce0965d43a | Восстановленный Release trace; 2 271 789 bytes |
| baseline/mixed-native-debug.trace.txt | 30dbabd95e0d903c6cc99c6f12dc153fd7f776090852855a7c53f5ce0965d43a | Исторический Native Debug baseline; 2 271 789 bytes |
| baseline/manifest.json | SHA trace выше; источник S3 | Baseline provenance; member B-new-native.trace.txt |
| exported-release-trace.dll | 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2 | DLL из Release trace export |
| exported-release-lifecycle.dll | 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2 | DLL из отдельного lifecycle export |
| horde_core.gdextension | fd12f675c357494d35a89c6faf6ac647879ef42e93158675a61d923e735d1023 | Native extension mapping |
| report.json | status=BLOCKED_OR_FAILED; independent_qa_verdict=NOT ISSUED; trace_records=[] | Неизменённый исходный отчёт Runner v3 |
| recovery/RECOVERY-MANIFEST.json | recovered trace SHA и process proof | Запись восстановления |
| recovery/TRACE-RECOVERY-RECORD.md | описание кодировочной ошибки и восстановления | Chain-of-custody note |
| logs/mixed-release-native1.process.json | PID 15348; exit 0; timeout=false; release_count=1; debug_count=0 | Process/module proof |

Дополнительные проверки:
- ZIP CRC: PASS, повреждённых entries нет.
- project-restored-sha256.txt совпадает с SHA-256 project.original.godot: 2d3a733278db0cdc4292d3f4a0556a97baba0bb393c1b79a035e4d41c45d492b.
- git-diff-name-only-final.txt пуст; git-status-final.txt показывает только untracked QA harness files под qa_release/. Изменений tracked game source в evidence нет.
- Trace SHA из recovery manifest совпадает с фактическим SHA файла и baseline.
- S3 baseline archive SHA из baseline manifest: 9aae896a61b4181211a7e5c973e9227df087a5bfe7cf06c79997a85fe3ab0584.

Ограничения:
- QA не запускала Windows/Godot повторно; вердикт основан на независимой проверке переданных файлов и GitHub published binary.
- Recovery record предоставлен вместе с пакетом; исходная Windows filesystem metadata и copy command log не приложены.
- Содержимое Runner v3 PowerShell path resolver отсутствует, поэтому точная реализация ошибки не аудирована.
- Исторический baseline создан в контексте e832a45 + patch, а не отдельным новым Debug запуском на bbe494e. Сравнение подтверждает идентичность trace-артефактов, но не является доказательством побайтно воспроизводимой сборки.
- Архив QA-RELEASE-001 ещё не загружен в Google Drive / 02_QA: этот отчёт закрывает один сценарий, а не весь milestone. Архивирование полного набора выполняется после оставшихся проверок.

## 6. Заключение и передача

**Scoped verdict: PASS WITH RISKS — Mixed Native Release trace only.**

Обязательные критерии этого сценария выполнены:
1. опубликованная Release DLL подтверждена по GitHub bytes и SHA-256;
2. процесс загрузил именно Release DLL из ожидаемого export, без Debug DLL;
3. runtime подтвердил Release flags и активацию native Horde и Shots;
4. trace завершён и содержит все 3 600 последовательных шагов;
5. Release trace побайтно совпадает с историческим Native Debug baseline.

Остаточный риск — false negative Runner v3 при поиске файла по Unicode path; восстановление trace документировано, но исходный path resolver не был доступен для аудита.

**QA-RELEASE-001 остаётся OPEN.** Не проверены и не закрыты:
- Mixed GDScript Release;
- Dense Pack Native Release и Dense Pack GDScript Release;
- Mortal Native Release и Mortal GDScript Release;
- строгие Release Native/GDScript comparisons по всем трём сценариям.

Lifecycle positive/negative logs, присутствующие в ZIP, не являются предметом этого scoped verdict и здесь отдельно не принимаются. QA-003 остаётся историческим принятым техническим долгом; строгая cross-backend parity не ослаблялась и этим отчётом не объявляется PASS.

**Следующий шаг:** получить оставшиеся пять Release traces и полные comparison outputs на том же опубликованном игровом SHA; устранить или обойти Unicode path detection defect; затем выпустить новый отдельный QA-отчёт по полному QA-RELEASE-001. Финальную приёмку выполняет руководитель.

