# QA-RELEASE-001-002 — Финальная независимая проверка Release DLL / Runner v4

**Дата:** 2026-12-03  
**Роль:** независимый QA  
**Задача:** QA-RELEASE-001  
**Предыдущий отчёт:** [QA-RELEASE-001-001 — Mixed Native Release](QA-RELEASE-001-001.md)  
**Проверенный игровой SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**Административный HEAD на момент аудита:** `d2fa98505a82de2dc237b9f7f11a7ef4c3a68db2`  
**Итоговый verdict:** **PASS WITH RISKS**

## 1. Резюме руководителю

Опубликованная Windows x86_64 Release DLL подлинна относительно файла в GitHub на проверенном игровом SHA и подтверждена как фактически загруженный модуль во всех шести Release trace-процессах, а также в двух Release lifecycle-процессах. В каждом проверенном процессе обнаружен ровно один Release-модуль, Debug-модуль не обнаружен, загруженный путь находится внутри соответствующего Release export, а SHA-256 совпадает с опубликованной DLL.

Все шесть Release traces имеют полную последовательность шагов и побайтно совпадают со своими историческими Debug-эталонами того же backend. Same-backend Release/Debug comparisons: **6/6 PASS**. Release lifecycle positive и negative sensitivity прошли по ожидаемому контракту.

Строгая Native/GDScript parity остаётся **FAIL во всех трёх сценариях**. Первые различия совпадают с историческими сигнатурами QA-003; Release traces при этом побайтно равны соответствующим same-backend Debug traces. Нового Release-специфичного расхождения не обнаружено. QA-003 не маскируется и остаётся принятым отдельным техническим долгом.

Обнаружен дефект диагностического поля Runner v4 `trace_coverage_matches_historical_count`: в `report.json` указано 1/6, хотя все шесть строк `TRACE DONE` совпадают с историческими summary после удаления завершающего `CR`, а все шесть trace-файлов независимо прошли byte comparison и проверку последовательности шагов. Причина — сравнение строки, захваченной regex, без нормализации `CRLF`.

**Вердикт QA-RELEASE-001: PASS WITH RISKS.** Он относится только к проверке Release DLL/runtime на указанном SHA и в указанной среде. Строгая cross-backend parity не получила PASS.

## 2. Область и методика

Проверено:

1. Точный GitHub SHA и отсутствие последующих изменений игрового кода.
2. Опубликованные Release/Debug DLL, `.gdextension` и экспортированные Release DLL.
3. ZIP integrity, SHA-256, Runner Kit `SHA256SUMS.txt`.
4. Все шесть Release traces, соответствующие исторические Debug traces и их полные байты.
5. Process/module proofs, runtime flags, выбор Native/GDScript backend, stdout/stderr и Godot logs.
6. Release lifecycle positive и negative sensitivity.
7. Исходный код PowerShell Runner v4 и его классификацию результатов.

Это независимый аудит переданных первичных файлов и кода Runner. QA **не выполняла повторный запуск Windows/Godot** в собственной среде. Process/module proofs являются предоставленными runtime-доказательствами; QA сверила их с исходником Runner, SHA опубликованной DLL и остальными артефактами.

## 3. GitHub и бинарные файлы

### 3.1. GitHub

- Проверенный игровой commit: `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- Текущий `main` на момент аудита: `d2fa98505a82de2dc237b9f7f11a7ef4c3a68db2`.
- Compare: 74 коммита вперёд / 0 назад; 20 изменённых путей только в `coordination/`, `plans/DEVELOPER_STATE.md` и `qa/`.
- Игровых файлов в diff после проверенного игрового SHA нет.

[Проверенный игровой commit](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) · [Текущий административный HEAD](https://github.com/Vskurilov/goblin-survivors/commit/d2fa98505a82de2dc237b9f7f11a7ef4c3a68db2)

### 3.2. DLL provenance

| Артефакт | Размер | SHA-256 | Git blob / результат |
|---|---:|---|---|
| Опубликованная Release DLL | 401 920 bytes | `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2` | `b4a1fa88a4b4e19f35a062ed99338b22111ec1af`; PASS |
| Опубликованная Debug DLL | 435 200 bytes | `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e` | `4dd52e3fcd57a09eb513d83686cbb7737b810174`; reference only |
| `horde_core.gdextension` | 432 bytes | `fd12f675c357494d35a89c6faf6ac647879ef42e93158675a61d923e735d1023` | совпадает с `metadata.json` |

GitHub Release DLL была получена по точному commit и независимо захеширована. Её размер и SHA совпадают с `source-manifest.json`, обеими экспортированными копиями (`exported-release-lifecycle.dll`, `exported-release-trace.dll`) и `loaded_sha256` в process proofs.

В каждом из шести trace-процессов:
- `release_count = 1`;
- `debug_count = 0`;
- `inside_expected_export = true`;
- `hash_matches_published = true`;
- `loaded_sha256 = 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`;
- `exit_code = 0`, `timeout = false`.

Для `native=1` probe подтвердил `crowd=true shots=true`; для `native=0` — `crowd=false shots=false`. В GDScript-вариантах Release GDExtension остаётся загруженной как часть export, но probe подтвердил отключённый Native backend и активный fallback. Сам факт загрузки DLL не принят за доказательство выбора Native backend.

## 4. Шесть Release traces и same-backend comparisons

QA самостоятельно вычислила SHA-256 файлов, выполнила побайтовое сравнение каждой Release trace с соответствующим Debug baseline, а также проверила непрерывность нумерации шагов и число `extra` rows.

| Сценарий | Backend | Шаги | Размер | SHA-256 | Release = Debug |
|---|---|---:|---:|---|---|
| Mixed | Native | 3 600 | 2 271 789 | `30dbabd95e0d903c6cc99c6f12dc153fd7f776090852855a7c53f5ce0965d43a` | PASS |
| Mixed | GDScript | 3 600 | 2 271 781 | `23edabb1752f783121119330966d3698ce722e72eec42a564b2e4e8f20b51f66` | PASS |
| Dense Pack | Native | 1 200 | 5 237 867 | `07e085469d128b2bbfb71ba1eacf013d472f3bff10f64b6862969e9874258d99` | PASS |
| Dense Pack | GDScript | 1 200 | 5 237 867 | `28c23360ccf53116728a39ffc2075dd69d40a28ee8de7c333195f3df711599fd` | PASS |
| Mortal | Native | 355 | 608 600 | `9a900bdc8921f546eb5bb6fa90756e233a8de0bf0a80ef81cd22dca3675d8188` | PASS |
| Mortal | GDScript | 355 | 608 603 | `39286ef174c34b3a9a7403e7929ec3dd3a5681d78ee6cb291702ca7a79333ab6` | PASS |

Проверка последовательности:
- Mixed: `1…3600`, 3 600 main rows и 3 600 extra rows для обоих backend.
- Dense Pack: `1…1200`, 1 200 main rows и 1 200 extra rows для обоих backend.
- Mortal: `1…355`, 355 main rows и 355 extra rows для обоих backend.

Контрольные summary совпадают с историческими:
- Mixed: `steps=3600 fires=8150 enemy_fires=1808 hits=4222 deaths=164 kinds=6 player_death=-1`.
- Dense Pack: `steps=1200 fires=7676 enemy_fires=476 hits=1741 deaths=1400 kinds=6 player_death=-1`.
- Mortal: `steps=355 fires=358 enemy_fires=37 hits=42 deaths=1 kinds=2 player_death=235`.

**Same-backend эквивалентность: 6/6 PASS.** Все шесть сравнений выполнены по полным байтам, а не только по summary.

### 4.1. Provenance Mixed Native Release

Mixed Native Release trace (`30dbabd9…0965d43a`) был не повторно запущен Runner v4, а импортирован v4 из восстановленного v3 evidence archive. Это явно отражено в `output_mode=recovered_verified_artifact`. Runner v4 проверил архивный SHA-256 `9a18892b0b97a5cf9c11db3ea0139fc01e04954cdbf798c631782733c2db0372`, recovery manifest, process exit 0, Release module proof, DLL SHA, trace SHA, 3 600 последовательных шагов и совпадение с историческим Native Debug baseline. Вложенный ZIP имеет 61 entry и проходит CRC test. Это валидное доказательство Mixed Native, но не новый v4 runtime запуск этого одного процесса.

Остальные пять trace-процессов выполнены в запуске Runner v4.

## 5. Strict cross-backend parity — FAIL, известный QA-003

Во всех трёх сценариях полное сравнение Native Release ↔ GDScript Release возвращает `strict_identical=false`. Результат не фильтровался и не объявлялся PASS.

| Сценарий | Первая строгая разница | Статус |
|---|---:|---|
| Mixed | строка 286 | FAIL — известная сигнатура QA-003 |
| Dense Pack | строка 1522 | FAIL — известная сигнатура QA-003 |
| Mortal | строка 298 | FAIL — известная сигнатура QA-003 |

Первые различия совпадают с историческими Debug Native ↔ Debug GDScript baseline. Во всех трёх сценариях диагностическая projection совпадает, но это не заменяет strict parity. Полные Release traces каждого backend побайтно равны своим соответствующим Debug baseline; следовательно, Release cross-backend различия воспроизводят исторический baseline, а не создают новую Release-специфичную divergence.

QA-003 остаётся **принятым техническим долгом со статусом OPEN**. Строгие assertions должны оставаться включёнными и красными до отдельного решения и исправления.

## 6. Release lifecycle и negative sensitivity

| Проверка | Результат | Доказательство |
|---|---|---|
| Debug control lifecycle | PASS | exit 0; `C8.1a PASS` |
| Release lifecycle positive | PASS | exit 0; Release flags; HordeCore/ ShotsCore; `lifecycle_version=1`; итоговый `C8.1a PASS` |
| Release lifecycle negative | PASS как negative test | ожидаемый exit 1; ровно три предусмотренных assertion errors; неожиданных ошибок нет |
| Release DLL load в обоих Release lifecycle-процессах | PASS | один Release module, ноль Debug, ожидаемый SHA и export path |

Negative test запущен с `break=1`. Исходник `lifecycle_parity_test.gd` документирует, что этот параметр внедряет старый zero-push output в GDScript test branch. Получены ровно три ожидаемые ошибки:
1. `coincident pair opposite nonzero push`;
2. `exact GD/C++ vector parity at sample 0`;
3. `exact GD/C++ vector parity at sample 1`.

`SCRIPT ERROR` / `Parse Error` не обнаружены. Это подтверждает чувствительность указанных Release assertions к данной намеренной GDScript/bridge поломке.

Ограничение: это **не** C++ source mutation/rebuild. QA-NATIVE-001 остаётся отдельной открытой задачей. Полный per-target gem/drop и callback/reentrancy suite также не входит в этот тест; QA-LIFECYCLE-001 остаётся открытой.

## 7. Замечания к Runner v4

### R-01 — CRLF в `trace_coverage_matches_historical_count`

**Серьёзность:** Medium, дефект QA harness/reporting; не дефект игрового кода.

Runner v4 использует regex:

`(?m)^C8\.1a TRACE DONE .+$`

и затем сравнивает `$done.Value` с summary без завершающего `CR`. Для пяти stdout с Windows `CRLF` regex захватывает завершающий `\r`; точное сравнение возвращает false. Для восстановленного Mixed Native summary v4 записывает строку вручную без `\r`, поэтому поле показывает 1/6.

QA проверила все шесть summary:
- без нормализации: 1/6 exact string matches;
- после удаления только завершающего `CR`: 6/6;
- независимые trace SHA/byte comparisons: 6/6;
- последовательность шагов: 6/6.

Из-за этого report.json получает `RUN_COMPLETE_RELEASE_VS_DEBUG_DIFFERENCE_REVIEW_REQUIRED`, хотя `same_backend_release_vs_debug_differences=0`. После исправления нормализации ожидаемый runner status должен отражать известный strict QA-003 FAIL, а не same-backend/coverage discrepancy.

**Рекомендация:** использовать regex `(?m)^C8\.1a TRACE DONE [^\r\n]+` либо удалять только завершающий `[char]13` перед сравнением. Добавить тесты для CRLF и LF. Отдельно проверять step rows в trace, не выводить их полноту только из stdout summary.

### R-02 — классификация известной strict divergence ограничена первой разницей

**Серьёзность:** Low, ограничение классификатора.

Runner сравнивает полные trace-файлы для `strict_identical`, но `first_difference_matches_known_QA003_FAMILY` проверяет только первую разницу и диагностическую projection, которая намеренно не включает `shstate`/`ev`. Это не меняет `strict_identical=false` и не скрывает сам FAIL, однако не доказывает, что все последующие несовпадения принадлежат только известной сигнатуре.

В данном запуске QA независимо подтвердила, что обе Release traces каждого backend побайтно равны своим историческим Debug traces. Поэтому полная cross-backend разница воспроизводит историческую пару. Для будущей версии Runner рекомендуется сравнивать полный набор различающихся строк/событий с baseline, а не только первую разницу.

### R-03 — устаревший статус в Runner Kit manifest

**Серьёзность:** Low, документационная несогласованность.

В `manifest.json` и `PREPARATION-NOTES.md` Runner Kit v4 сохранился статус `V4_PREPARED_STATICALLY_NOT_RUNTIME_TESTED`. Это описание подготовленного пакета до данного Windows запуска; переданный evidence ZIP уже содержит фактический runtime результат v4. Следующую версию Runner Kit следует снабдить обновлённым manifest/changelog или ссылкой на runtime evidence.

## 8. Доказательная база и целостность архивов

- Evidence ZIP: 16 884 311 bytes; SHA-256 `d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844`; 94 entries; ZIP CRC PASS.
- Runner Kit v4 ZIP: 4 619 575 bytes; SHA-256 `8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec`; 18 entries; ZIP CRC PASS.
- Внутренний `SHA256SUMS.txt`: 18/18 PASS.
- `project.original.godot` SHA-256 совпадает с `project-restored-sha256.txt`: `2d3a733278db0cdc4292d3f4a0556a97baba0bb393c1b79a035e4d41c45d492b`.
- `git-diff-name-only-final.txt` пуст; `git-status-final.txt` содержит только untracked QA harness files в `qa_release/`. Tracked game files не изменены.
- Все Godot logs без ошибок/предупреждений, кроме трёх ожидаемых `ERROR` строк negative sensitivity.
- Evidence и Runner Kit сохранены в Google Drive:
  - [Evidence ZIP](https://drive.google.com/file/d/1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv/view?usp=drivesdk), file ID `1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv`, SHA-256 `d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844`.
  - [Runner Kit v4 ZIP](https://drive.google.com/file/d/15axVmUp2KhcApCLjPOGIiAmTVatECwAQ/view?usp=drivesdk), file ID `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ`, SHA-256 `8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec`.
  - [Archive manifest](https://docs.google.com/document/d/1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq/edit?usp=drivesdk), file ID `1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq`, SHA-256 `ded2b8674e68f7d40e9d3e9c1318edd6b1742bcf064ce560cd642f6b378e22b3`.
- Archive package: `ARC-QA-RELEASE-001-QA-001`; QA role status READY; coordinator validation PENDING. Metadata, parent, size, MIME, Drive SHA-256 and connected-account fetch were verified. No sharing/ownership/retention changes.

## 9. Оставшиеся риски и границы

- QA-003 strict cross-backend parity: FAIL, accepted technical debt, OPEN.
- QA-NATIVE-001 C++ mutation/rebuild: NOT RUN; separate task.
- QA-LIFECYCLE-001 per-target gem/drop and callback/reentrancy: NOT RUN; separate task.
- PERF-C8.1a RAMP 2000/3000: not part of this Release audit.
- Reproducible rebuild/bitwise build provenance: not established by this test; the published DLL and loaded module bytes are verified.
- QA did not independently rerun Windows/Godot; this is an independent evidence and Runner source audit.
- Mixed Native Native1 was validated from the recovered v3 run; the other five traces were generated in the v4 run.
- Runner v4 has the non-blocking CRLF coverage-count defect and the noted first-difference classifier limitation.

## 10. Итоговый вердикт

**PASS WITH RISKS — QA-RELEASE-001.**

Обязательные Release-критерии выполнены на `bbe494e7ba127b560aba87d233551e53f1ab78de`:
1. опубликованная Release DLL подтверждена по GitHub bytes и SHA-256;
2. фактическая загрузка Release DLL подтверждена во всех шести trace-процессах и двух Release lifecycle-процессах; Debug DLL не загружалась;
3. все шесть Release traces полны и побайтно совпадают с соответствующими историческими Debug baseline;
4. same-backend Release/Debug comparisons — 6/6 PASS;
5. Release lifecycle positive и negative sensitivity прошли по ожидаемому контракту.

**Не является PASS:** strict Native/GDScript parity — FAIL во всех трёх сценариях, известный QA-003. Он не исключён и не замаскирован; остаётся отдельным принятым техническим долгом.

Runner coverage count 1/6 — подтверждённый дефект отчётности Runner v4, не игровая регрессия. После исправления CRLF-нормализации и обновления Runner package metadata требуется новая версия harness, но повторять игровые Release traces без изменения кода не требуется.

QA-RELEASE-001 завершена с verdict PASS WITH RISKS. Архивная часть имеет статус **ARCHIVE PENDING** до независимого readback и регистрации координатором. QA-003, QA-NATIVE-001, QA-LIFECYCLE-001 и PERF-C8.1a остаются отдельными задачами.