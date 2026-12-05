# QA-C8.1b-EVIDENCE-002 — повторная независимая проверка RES-014 и корректировка среды

**Дата:** 05.12.2026  
**Роль:** независимый QA  
**Задача:** DEV-C8.1b / QA-C8.1b-EVIDENCE-002  
**Предыдущий отчёт:** [QA-C8.1b-EVIDENCE-001](QA-C8.1b-EVIDENCE-001.md)  
**Область:** повторная проверка пяти­минутного Draft-02.4h High-Density Endurance evidence RES-014; уточнение происхождения и ограничений  
**Verdict:** **PASS WITH RISKS** — только для evidence-check RES-014

- **Game/base SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de
- **Candidate source SHA-256:** 1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72
- **Patch SHA-256:** 67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0
- **Candidate target:** scripts/debug/stress_test.gd only; candidate remains unintegrated
- **Administrative main HEAD at review start:** 6de5875dd8983fe1747aada9657849ed86882aac
- **Runtime environment recorded in evidence:** Windows 11 build 22631; Godot 4.6.3.stable.steam.7d41c59c4; DEBUG editor executable; Intel Core i5-9400F; NVIDIA GeForce RTX 4060; Mobile renderer / D3D12; seed 7; physics TPS 60
- **QA audit execution:** offline Python suites were rerun in the QA audit environment; Godot runtime was not rerun by QA. Runtime conclusions below are an independent inspection of the archived CSV, JSON, process records and Godot logs.

## 1. Резюме

Повторная независимая проверка подтверждает целостность RES-014 и успешный пятиминутный High-Density Endurance в пределах его заявленного DEBUG-сценария. ZIP SHA-256 совпал с RESOURCE_INDEX; ZIP CRC и все внутренние SHA256SUMS прошли. Source inventory содержит 255 Base и 255 Candidate путей; единственное различие — scripts/debug/stress_test.gd. Byte-exact reference check PASS.

Все четыре профиля содержат по 30 завершённых окон. На каждом записанном physics tick наблюдается ровно 1000 живых врагов; нарушений целевой популяции нет. Четыре runtime-процесса завершились с exit code 0 без timeout; все пять offline Python suites повторно прошли, суммарно 70/70.

**Итоговый QA verdict для RES-014: PASS WITH RISKS.** Этот verdict не является полным QA-C8.1b-FINAL, Release/performance certification или принятием milestone. Полный QA остаётся PARTIAL / PENDING / BLOCKED до разрешения оставшихся требований, перечисленных в разделах 4 и 6.

## 2. Методика и фактические проверки

| Проверка | Ожидаемое | Фактическое | Статус |
|---|---|---|---|
| Raw Drive readback RES-014 | Размер и SHA соответствуют RESOURCE_INDEX | 403,926 bytes; SHA-256 941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20 | PASS |
| ZIP integrity | Все записи читаются | 64 entries; ZIP CRC без ошибок | PASS |
| Internal SHA256SUMS | Все payload hashes совпадают | 63/63 PASS | PASS |
| Source inventory | Base/Candidate состав и изменённые пути однозначны | 255 Base / 255 Candidate; единственное различие — scripts/debug/stress_test.gd | PASS |
| Candidate reference | Byte-exact восстановление ожидаемого кандидата | PASS_BYTE_EXACT; source SHA-256 совпадает с 1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72 | PASS |
| Patch identity | Patch hash совпадает с зарегистрированным | 67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0 | PASS |
| Base/candidate import и parse | 4 процесса завершаются без timeout | 4/4 process records: exit code 0, timeout=false | PASS |
| High-Density runtime | 4 профиля завершаются без timeout и runtime errors | 4/4 process records: exit code 0, timeout=false; каждый Godot log содержит C8.1b STRESS_RESULT status=PASS rows=30; runtime error markers не обнаружены | PASS |
| Offline selftest.py | Все тесты набора проходят | 12/12; независимо повторено QA | PASS |
| Offline test_extended.py | Все тесты набора проходят | 10/10; независимо повторено QA | PASS |
| Offline test_analysis.py | Все тесты набора проходят | 6/6; независимо повторено QA | PASS |
| Offline test_interactive.py | Все тесты набора проходят | 16/16; независимо повторено QA | PASS |
| Offline test_runner_contract.py | Все тесты набора проходят | 26/26; независимо повторено QA | PASS |
| Общий offline результат | Все suites проходят | 70/70 PASS в QA audit environment | PASS |

### 2.1. Пятиминутный High-Density Endurance

Архив содержит четыре CSV и четыре frame sidecar. CSV независимо прочитаны; проверены все строки и поля популяции.

| Профиль | Полные окна | Physics ticks / alive samples | Alive min/max/avg | Нарушения | Hold |
|---|---:|---:|---:|---:|---:|
| Historical Native | 30 | 18,000 | 1000 / 1000 / 1000 | 0 | 100% |
| Historical GDScript | 30 | 18,000 | 1000 / 1000 / 1000 | 0 | 100% |
| Current Native | 30 | 18,000 | 1000 / 1000 / 1000 | 0 | 100% |
| Current GDScript | 30 | 18,007 | 1000 / 1000 / 1000 | 0 | 100% |

- В каждой строке window_complete=1, config_changed=0, physics_tps=60, alive_target=1000, alive_samples=window_ticks.
- В каждом окне допустимо 600–601 physics ticks. Current GDScript имеет 23 окна по 600 и 7 окон по 601 tick; суммарные 18,007 samples допустимы и совпадают с CSV/analysis/report.
- report.json: top-level status PASS_HIGH_DENSITY_ENDURANCE_ONLY; high_density_endurance.status PASS_HIGH_DENSITY_ENDURANCE; classification ENDURANCE; duration 5.0 minutes; 30 rows/profile; exact-target-every-physics-tick.
- same_backend, strict_cross_backend и known_baseline_exact имеют статус NOT_RUN.
- Сценарий использует direct test spawn immortal population; normal spawner остановлен на измерении. Это фиксированная плотность, а не natural-spawner endurance.

### 2.2. Уточнение окружения и происхождения

Предыдущий отчёт QA-C8.1b-EVIDENCE-001 указывал Windows 10. Это описание уточняется настоящим отчётом: metadata.json указывает Windows-11-10.0.22631-SP0, CSV runtime headers — Windows 10.0.22631, а Developer STATE §30 и coordinator runtime record называют Windows 11 build 22631. Корректная запись окружения — **Windows 11, build 22631**. CPU/GPU подтверждаются CSV headers: Intel Core i5-9400F и NVIDIA GeForce RTX 4060.

В metadata.json и report.json поле runner_revision всё ещё содержит DRAFT-02.4h-ONE-MINUTE-HIGH-DENSITY-SMOKE. При этом suite и suite_contract явно указывают endurance-density, 300 секунд, 30 окон на профиль и classification ENDURANCE; CSV/analysis/report согласуются с пятью минутами. Это stale revision label, а не расхождение фактической длительности. Риск происхождения/документации сохраняется до исправления Developer handoff/manifest.

## 3. Performance и сопоставимость

RES-014 — DEBUG High-Density Endurance, не отдельный Performance verdict. Его метрики не устанавливают PASS/FAIL performance threshold и не подтверждают Release.

Дополнительно проверен доступный Performance archive RES-009 / Draft-02.4c:
- Drive ID 1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq; 234,209 bytes; SHA-256 6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503.
- report.json указывает runner DRAFT-02.4c-INTERACTIVE-CONTEXT-SEED-FIX и status MEASURED_NOT_A_PERFORMANCE_VERDICT.
- Его candidate source SHA-256 — eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048, тогда как текущий Draft-02.4h candidate SHA — 1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72.
- Следовательно, этот старый Performance archive нельзя переносить на текущий кандидат или считать его Performance certification.

## 4. Дефекты, риски и непроверенные зоны

| ID / зона | Статус | Влияние и действие |
|---|---|---|
| Stale Draft-02.4h handoff | OPEN | Внутренний HANDOFF-DRAFT-02-4H-RU.md по-прежнему говорит Windows/Godot runtime NOT RUN. Он не отражает RES-014 и Developer STATE §§30–31. Developer должен обновить handoff и manifest; QA не редактирует Developer-owned kit/STATE. |
| Draft-02.4h runner_revision label | OPEN, non-blocking для RES-014 | Label говорит one-minute smoke, suite/contract/CSV/report подтверждают five-minute endurance. Исправить документацию в следующей Developer revision; не переписывать исторический архив. |
| Draft-02.4e Extended/Full raw evidence | NOT AVAILABLE in canonical Drive | В Handoffs есть Draft-02.4e Runner Kit, но его DRAFT-02-4E-VERIFICATION.txt говорит Extended/Full/Endurance/Performance runtime NOT RUN. Ожидаемые raw run archives 20261204-211448-237 и 20261204-212142-064 не найдены в каноническом Handoffs listing. Старые Draft-02.4c archives не заменяют их: candidate source SHA отличается. |
| Draft-02.4e Full / DEBT-QA-003 | FAIL_STRICT, accepted debt remains OPEN | Не ослаблять strict assertions и не перекрашивать FAIL в PASS. Координатор/руководитель сохраняют этот долг отдельно. |
| Performance | NOT CERTIFIED for current candidate | RES-009/Draft-02.4c относится к другому candidate SHA и сам имеет MEASURED_NOT_A_PERFORMANCE_VERDICT. TASKS требует Performance evidence либо явного решения руководителя считать его отдельным gate. QA не снимает это требование самостоятельно. |
| same_backend / strict_cross_backend / known_baseline_exact | NOT RUN in RES-014 | Эти поля в report.json не являются PASS. Для полного QA нужны соответствующие точные доказательства и согласованный scope. |
| Release runtime | NOT RUN | RES-014 использует DEBUG editor executable; Release proof отсутствует. |
| Natural-spawner endurance | NOT RUN by RES-014 | Direct-spawn immortal population со stopped spawner не подтверждает natural-spawner behavior. |
| Integration / owner acceptance | NOT DONE | Candidate остаётся внешним и не интегрирован. Окончательное решение принадлежит руководителю. |

## 5. Доказательная база и ограничения

- **RES-014:** C8.1b-draft02-evidence(20261205-084302).zip; Drive ID 1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f; 403,926 bytes; SHA-256 941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20. [Drive file](https://drive.google.com/file/d/1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f/view).
- **RES-013:** Draft-02.4h Developer Runner Kit; Drive ID 1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8; 4,740,226 bytes; SHA-256 8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0. [Drive file](https://drive.google.com/file/d/1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8/view). Raw kit ZIP CRC PASS; internal SHA256SUMS 54/54; manifest inventory 53/53. Its embedded handoff/manifest are stale as described above.
- **RES-009 Performance:** Draft-02.4c archive described in section 3; not transferable to current candidate.
- QA independently fetched raw RES-014 bytes, checked SHA/ZIP CRC/internal sums, parsed all four CSVs and process/log/report files, checked source inventory/reference metadata and reran 70 offline Python tests. QA did **not** rerun Godot or PowerShell and did not rebuild the candidate.
- The original Windows runtime execution belongs to the Developer evidence archive; QA's role here is independent evidence audit, not a claim of having rerun the same Windows workload.

## 6. Заключение и передача

**Verdict: PASS WITH RISKS — CLOSED for QA-C8.1b-EVIDENCE-002 / RES-014 only.**

Пятиминутный DEBUG High-Density Endurance evidence подтверждён независимой проверкой. Исправлена фактическая запись окружения: Windows 11 build 22631, а не Windows 10. Ранее опубликованный QA-C8.1b-EVIDENCE-001 сохраняется как исторический отчёт; настоящий follow-up уточняет его окружение и расширяет независимую проверку.

**Полный QA-C8.1b-FINAL остаётся PARTIAL / PENDING / BLOCKED; DEV-C8.1b остаётся OPEN.** Не выполнены/не представлены все критерии полного аудита: точные raw Extended/Full Draft-02.4e archives, соответствующие strict/backend и positive-negative-restored доказательства, а также решение руководителя по Performance gate. Release, natural-spawner endurance, integration и owner acceptance также не подтверждены.

**Передача координатору:**
1. Зарегистрировать QA-C8.1b-EVIDENCE-002 в TASKS.md, RESOURCE_INDEX.md и DEV_LOG.md; обновить PROJECT_ENTRYPOINT.md.
2. Обновить RES-015/QA-C8.1b-EVIDENCE-001 environment note: корректное окружение — Windows 11 build 22631; ссылаться на этот follow-up как на исправление.
3. Оставить QA-C8.1b-FINAL и DEV-C8.1b открытыми до получения недостающих материалов или явного решения руководителя об изменении критериев.
4. Передать Developer задачу обновить собственный Draft-02.4h handoff/manifest и сохранить точные Draft-02.4e Extended/Full raw archives, если они доступны.

QA не изменял игровой код, coordination/, Developer STATE, Drive sharing/ownership/retention или чужие артефакты. Окончательная приёмка/интеграция остаётся за руководителем.
