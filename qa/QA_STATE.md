# QA_STATE — рабочее состояние QA

**Статус:** CHECKPOINT QA-RELEASE-001-002 — итоговый QA verdict PASS WITH RISKS; archive READY, coordinator validation PENDING.  
**Дата checkpoint:** 2026-12-03T19:30:00+03:00  
**Роль:** независимый QA  
**Владелец:** QA-инженер  
**Последний проверенный административный HEAD до STATE-коммита:** d2fa98505a82de2dc237b9f7f11a7ef4c3a68db2  
**Последний QA-проверенный и текущий игровой SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de  
**Blob QA_STATE до обновления:** d3921aa592a40726c7c1dbb74bda92b49e801efd

> Навигационный снимок, не новый QA-отчёт и не новый verdict. SHA этого STATE-коммита и результат readback передаются координатору после публикации.

## 1. Текущая позиция

- **Активная QA-задача:** QA-RELEASE-001 завершена со стороны QA; итоговый verdict PASS WITH RISKS опубликован в [QA-RELEASE-001-002](reports/RELEASE/QA-RELEASE-001-002.md). Координатору передана регистрация результата и архива. QA-003 остаётся отдельным принятым техническим долгом со строгим статусом FAIL.
- **Последняя завершённая игровая контрольная точка:** C8.1a принят руководителем 02.12.2026 с PASS WITH RISKS на игровом SHA bbe494e7ba127b560aba87d233551e53f1ab78de (DEC-010). QA-001/002 закрыты; QA-003 остаётся OPEN.
- **Последний опубликованный QA-отчёт:** [QA-RELEASE-001-002 — финальная проверка Release DLL / Runner v4](reports/RELEASE/QA-RELEASE-001-002.md), 03.12.2026; verdict PASS WITH RISKS.
- **Release DLL:** опубликованный файл на bbe494e получен из GitHub и независимо захеширован; 401 920 bytes, SHA-256 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2. Все 6 trace-процессов и 2 Release lifecycle-процесса подтверждают загрузку одного Release-модуля, ноль Debug-модулей и ожидаемый SHA.
- **Release traces:** 6/6 полных последовательных трассировок; каждая побайтно совпадает с соответствующим историческим Debug baseline. Same-backend Release/Debug: 6/6 PASS.
- **Strict parity:** Native/GDScript остаётся FAIL во всех трёх сценариях, первая разница соответствует известной QA-003 семье; Release traces каждого backend равны своим историческим Debug traces, новых Release-специфичных divergence не найдено.
- **Lifecycle:** Release positive PASS; negative sensitivity PASS как ожидаемый negative test (три заданных assertion failures, exit 1); это не C++ mutation/rebuild.
- **Runner v4:** обнаружен R-01 CRLF defect: trace_coverage_matches_historical_count=1/6, после удаления только завершающего CR — 6/6. Также отмечены ограничение first-difference classifier и устаревший pre-run статус в kit manifest. Подробности — в отчёте.
- **Git:** compare игрового SHA → проверенный HEAD d2fa98505a82de2dc237b9f7f11a7ef4c3a68db2: 74 коммита вперёд / 0 назад; 20 изменённых путей только coordination/, plans/DEVELOPER_STATE.md и qa/. Игровых файлов в diff нет.
- **Архив QA-RELEASE-001:** пакет ARC-QA-RELEASE-001-QA-001; QA role READY, coordinator validation PENDING. В Drive загружены evidence ZIP (16 884 311 bytes), Runner Kit v4 ZIP (4 619 575 bytes) и manifest; SHA-256 всех трёх подтверждены Drive metadata. Подробности — §12.
- **Архив C8.1a:** ARC-C8.1A-QA-001 остаётся PARTIAL до решения по недоступным baseline CSV/kit и coordinator validation; это отдельный пакет и не меняет QA-RELEASE-001 verdict.

## 2. Область последней проверки

Доказательства ниже перенесены из QA-C8.1a-FINAL и [QA-C8.1AB-002](reports/C8.1/QA-C8.1AB-002.md), а не получены повторным исполнением в ADM-011.

- **Опубликованный SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`; родитель `5fbc6f1d800a3d097665b421dc4107f904838bcd`.
- **База прежнего функционального кандидата:** `e832a45983b37111b5a9b1c45a5c92f6fbca97cd`; C8.1a-lifecycle-separation.patch SHA-256 `5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e`.
- **Debug DLL:** SHA-256 `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e`; **Release DLL:** SHA-256 `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`. Финальный отчёт подтверждает оба хеша и статическую PE32+ x86-64 проверку; совпадение Debug с прежним smoke. Это не доказательство воспроизводимой сборки или Release runtime. В ADM-011 байты не хешировались.
- **Среда прежних тестов:** Windows 10, i5-9400F, RTX 4060, Godot 4.6.3.stable.steam.7d41c59c4, Mobile/D3D12, окно 1280×720 / viewport 640×360, seed 7, 60 физических тиков/с. Performance — ПК руководителя, profiling=true.
- **Объём:** согласованные 10 файлов (6 исходных, lifecycle test и uid, 2 DLL); QA-001 separation при совпадении тел, QA-002 inactive/target invalidation/lifecycle, сохранение native и fallback. Сцены, баланс, спавн и profiling tools вне среза.
- **Исключено:** C8.1b; свежий Godot smoke на чистом опубликованном SHA, Release runtime/export, C++ mutation/rebuild, повтор RAMP 2000/3000, полный gem/drop и callback/reentrancy, profiling-off, старая DLL, воспроизводимость DLL.

## 3. Последний QA-результат

| Проверка / сценарий | Статус по FINAL | Доказательство | Ограничение |
|---|---|---|---|
| Git / scope / DLL | PASS; DLL PASS WITH RISKS | FINAL GIT-001—003, BIN-001—002: 10 файлов, сверка handoff/patch и хешей | Статическая проверка; Release runtime не выполнен |
| Smoke / import | PASS WITH RISKS | S1: 2/2; native core path | Локальный e832a45 + patch, не новый запуск на bbe494e |
| QA-001/002 и A/B traces | PASS (предыдущий QA) | S2–S4: старые дефекты воспроизведены и исправлены; A/B и D/C совпали в mixed/pack/mortal | Прежний локальный кандидат |
| Negative mutations | PASS WITH RISKS | S2: четыре GDScript/bridge мутации обнаружены, restored PASS | C++ mutation/rebuild NOT RUN |
| Strict cross-backend parity | ACCEPTED DEBT / NOT PASS | S2–S4: исторический A/D и B/C mismatch retire/hit и row IDs | Assertions активны; тест красный |
| RAMP | PASS WITH RISKS | FINAL §3, CSV-01: mean −3,8…+2,1%; separation +16,9% (+0,255 мс) при 3000 | Baseline raw CSV и scene diffs не перечитаны; повтор открыт |
| PROJECTILES | PASS (предыдущий QA) | CSV-02: 13 000 fired, corpse_hits/dead_shots/orphans=0 | profiling=true; синтетическая нагрузка, обычные arrows=0 не дефект |
| MASS_DEATH | PASS WITH RISKS | CSV-03–06: повторы native-on 3,950/3,946 мс, deaths=kills, xp_lost=0 | Baseline raw не перечитан; не доказывает per-target gem |
| Release runtime / C++ mutation / полный lifecycle | NOT RUN | FINAL REG-006—008 | Отдельные открытые задачи |

**Verdict:** PASS WITH RISKS (QA-C8.1a-FINAL).  
**Область verdict:** только функциональный объём C8.1a на `bbe494e7ba127b560aba87d233551e53f1ab78de`, с указанными границами доказательств.  
**Решение руководителя:** принято и закрыто 02.12.2026, DEC-010 в [DEV_LOG](../coordination/DEV_LOG.md). Не означает принятия C8.1b или полного runtime/performance certification.

## 4. Дефекты и риски

| ID из TASKS | Статус | Серьёзность | Проверенный факт по FINAL | Следующая проверка |
|---|---|---|---|---|
| QA-001 | CLOSED | High | Исправление нулевого separation включено в опубликованный код; прежние functional tests | Переоткрывать только при новом воспроизведении |
| QA-002 | CLOSED | High | Недоступность удалённых целей и invalidation исправлены; прежние lifecycle tests | Переоткрывать только при новом воспроизведении |
| QA-003 / DEBT-QA-003 | OPEN, принятый технический долг | Medium | Исторический retire/hit и row IDs mismatch между native/fallback | Отдельный handoff/срез и решение; strict parity не отключать и не ослаблять |
| QA-RELEASE-001 | OPEN | Medium | Release DLL идентифицирована, runtime NOT RUN | Godot load + smoke/lifecycle на точном bbe494e |
| QA-NATIVE-001 | OPEN | Medium | Четыре GDScript/bridge mutations не заменяют C++ coverage | Изолированная C++ mutation/rebuild, ожидаемый FAIL и restored PASS |
| PERF-C8.1a | OPEN | Medium | При 3000 mean 14,983 мс, P99 32,703, max 39,180; separation +16,9% | RAMP 2000/3000 на идентичных сценах; baseline raw, mean/P99/max/separation |
| QA-LIFECYCLE-001 | OPEN | Medium | Per-target gem/drop и callback/reentrancy не подтверждены полностью | Один gem на настоящую смерть при наличии ресурса, ноль на despawn; callback/reentrancy assertions |
| DEV-C8.1b / QA-C8.1b-FINAL | Не оценён, не принят; QA не начиналась | Вне области | Отдельного verdict нет | Handoff, candidate/patch, diff, binaries, tests; независимый verdict и решение руководителя |

## 5. Открытые проверки и ограничения среды

- Финальный аудит не повторял clean import/Godot smoke или lifecycle_parity_test на опубликованном SHA; прежние ZIP S1–S4, traces и CSV относятся к локальному кандидату. Нельзя считать их свежим прогоном main.
- NOT RUN: Release runtime/export, C++ source mutation/rebuild, полный per-target gem/despawn и callback/reentrancy, profiling-off, старая DLL и побайтовая воспроизводимость сборки.
- Для PERF-C8.1a нужны baseline raw CSV, baseline P99/max и точные scene diff/hash; повтор RAMP 2000/3000 на ПК руководителя. Данные прежнего отчёта не являются новыми измерениями или многоплатформенной сертификацией.
- В ADM-011 использован GitHub для чтения документов и compare. Windows/Godot runtime и среда нативной пересборки не проверялись и не использовались; игровых тестов, сборок, замеров, мутаций и повторного хеширования не выполнялось.
- Handoff v2, эталонный patch, исходные ZIP/CSV/traces, DLL bytes и Drive RES-001/RES-005 не переоткрывались в этом административном checkpoint. Их повторная доступность не установлена. Сведения о прошлых проверках — из отчётов, не из повторного чтения байтов. Каноническая навигация: [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md).
- **Archive checkpoint 2026-12-03:** QA повторно открыла raw bytes шести candidate CSV и ZIP evidence S1–S4 только для архивирования, без повторного запуска тестов. Загружено 10 файлов в 02_QA; source SHA-256 совпал с SHA-256 raw download из Drive и с Drive metadata; CRC всех четырёх ZIP PASS. Отдельных видео/скриншотов в доступном C8.1a QA evidence inventory не найдено. Baseline CSV и kit/runner sources остались недоступны как raw bytes; пакет PARTIAL, см. §10.
- Отсутствие доказательств не означает PASS. Strict parity остаётся активной и красной.

## 6. Зависимости

| Ожидается от | Что именно | Для какой проверки | Условие старта |
|---|---|---|---|
| Координатор | Readback этого STATE-коммита, сверка STATE разработчика и статусов реестра | ADM-011 | Оба ролевых checkpoint опубликованы, каждый только в своём пути |
| Разработчик + руководитель | Доступная Windows/Godot среда, опубликованная Release DLL, точный SHA, smoke/lifecycle сценарии и логи | QA-RELEASE-001 | Согласованный отдельный запуск, не в ADM-011 |
| Разработчик + QA | Изолированная native mutation/rebuild и целевые assertions | QA-NATIVE-001, QA-LIFECYCLE-001 | Отдельные согласованные проверки и восстановление исходников |
| Руководитель + разработчик | Идентичные сцены, baseline raw CSV, хеши/diff и повторные измерения | PERF-C8.1a | Сопоставимые условия на ПК руководителя |
| Разработчик + QA; руководитель | Отдельный handoff, candidate/patch, diff, DLL, тестовые артефакты и критерии | QA-C8.1b-FINAL / DEBT-QA-003 | Отдельные согласованные задачи; не переносить verdict C8.1a |

## 7. Точный следующий шаг QA

**Действие:** передать координатору опубликованный QA-RELEASE-001-002 и manifest ARC-QA-RELEASE-001-QA-001 для независимого readback и регистрации в RESOURCE_INDEX/TASKS/DEV_LOG. QA-RELEASE-001 завершена со стороны QA; координатор обновляет организационный статус.

**Проверяемый SHA:** игровой bbe494e7ba127b560aba87d233551e53f1ab78de; административный HEAD до этого STATE-коммита d2fa98505a82de2dc237b9f7f11a7ef4c3a68db2. Release DLL SHA-256 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2.

**Входные материалы:** шесть Release traces, шесть Debug baselines, process/module proofs, lifecycle positive/negative logs, Runner Kit v4 и его report.json. Все первичные материалы сохранены в ARC-QA-RELEASE-001-QA-001.

**Ожидаемый артефакт:** coordinator readback/registration и обновление archive status в RESOURCE_INDEX/TASKS/DEV_LOG. QA не редактирует coordination/.

**Следующие отдельные QA-направления:** QA-003 остаётся строгим FAIL/accepted debt; QA-NATIVE-001 (C++ mutation/rebuild), QA-LIFECYCLE-001 (per-target gem/drop и callbacks/reentrancy) и PERF-C8.1a (повтор RAMP 2000/3000) не входят в QA-RELEASE-001 и не закрыты этим verdict. Повторный запуск Release traces без изменения игрового кода не требуется.

**Runner follow-up:** разработчику рекомендуется исправить CRLF normalization, расширить проверку полной diff signature и обновить manifest/preparation notes в следующем Runner Kit version. QA повторно проверит новый Runner, если он будет передан; текущий игровой Release verdict не зависит от этого диагностического поля.

**Архивирование:** роль QA READY; пакет ARCHIVE PENDING до coordinator readback/registration. Не объявлять архив fully archived до регистрации координатором.

## 8. Границы полномочий

- В этом checkpoint разрешено изменить только `qa/reports/RELEASE/QA-RELEASE-001-002.md`, `qa/README.md` и `qa/QA_STATE.md`. QA не изменяет TASKS, DEV_LOG, coordination/, plans/, игровой код, STATE других ролей и настройки репозитория.
- QA рекомендует verdict; только руководитель окончательно принимает срез. Предыдущие заключения не переписывать; новая проверка — новый отчёт.
- Не выдавать чтение отчётов, статическую проверку и чужие тесты за собственный запуск. Не ослаблять parity assertions.
- ADM-010 закрыта; её исторические CT-доказательства хранятся в Git и DEV_LOG. Не повторять CT без отдельной задачи.
- При следующем BOOTSTRAP перечитать актуальный main, TASKS, DEV_LOG, собственный STATE, профильный QA-отчёт и RESOURCE_INDEX; не считать записанный здесь HEAD актуальным без проверки.

## 9. Источники, проверенные при checkpoint

| Источник | Что проверено | Blob SHA / ссылка |
|---|---|---|
| [TASKS.md](../coordination/TASKS.md) | v1.7, статусы и зависимости | `1cd38ef102f65739f2a18573a0db63768f51320e` |
| [DEV_LOG.md](../coordination/DEV_LOG.md) | DEC-010, закрытие ADM-010 и публикация FINAL | `fc11498d7d5c8586f318f13e1b606ca562b8135c` |
| [COORDINATOR_STATE](../coordination/COORDINATOR_STATE.md) | Последний checkpoint, ADM-011 и ограничения | `674087029060272d3be6668518689fad3ad178da` |
| [QA-C8.1a-FINAL](reports/C8.1/QA-C8.1a-FINAL.md) | Verdict, область, доказательства и NOT RUN | `8f9bb0e3d4405c05f039b8246e136da09f617bb7` |
| [QA-C8.1AB-002](reports/C8.1/QA-C8.1AB-002.md) | Исторический кандидат и прежние QA-материалы | `c1de5c2e4ff7d9aa964b0198c348fc355f71dad1` |
| [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md), [QA template](../coordination/templates/QA_STATE_TEMPLATE.md) | CHECKPOINT и структура STATE | `f2cc5c37fdd2f38d55a8015edcac4a343d5885e2`; `6cf4890b367f187b9743eacc05ef5311cb6f59aa` |
| [PROJECT_RULES](../coordination/PROJECT_RULES.md), [ROLES](../coordination/ROLES.md), [QA_RULES](QA_RULES.md) | Полномочия и доказательность | Ссылки на документы в проверенном HEAD |
| [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md), [TEST_PLAN](TEST_PLAN.md), [REGRESSION](REGRESSION.md) | Навигация и методика | Ссылки на документы в проверенном HEAD |
| MILESTONE_ARCHIVE_PROTOCOL.md | DEC-011, порядок загрузки, SHA-256, manifest, coordinator readback и статусы | `4250c4a7ba0160333816e6f9ceb10c955f3d2570` |
| MILESTONE_ARCHIVE_MANIFEST_TEMPLATE.md | Обязательные поля manifest | `2b1ed0b6ff071977cc02b2d6e86913bd1532c98a` |
| CONTINUITY_PROTOCOL.md | CHECKPOINT и milestone archive обязанности QA | `45f11d545a1f76ad20882f9cf0cb445e1563fbe8` |
| RESOURCE_INDEX.md | Канонические 02_QA folders и RES-005 | `3815ac530b2ce514ed8f4f14f50856ac6cfff0f1` |
| TASKS.md / DEV_LOG.md | Текущие задачи и решения DEC-011/ADM-012 | `a12985f3fa560a847f25ea04bc8ceb352aa9dcc5`; `b496c90d05e8f4388e695aed58629b0d6c5af704` |
| QA_STATE до обновления | Исторические статусы и ADM-011 checkpoint | `00fc485ca7c033b1fb14ca7c041625f3195fdf9a` |
| DEVELOPER_STATE.md at checked HEAD | QA-RELEASE-001 procedure, expected Release DLL SHA and remaining scenarios | `e389e01d91c5115346bb353bcf237d33295623b8` |
| QA_RULES.md / REPORT_TEMPLATE.md | Scoped verdict and publication requirements | `20db90f6d8b74fcb95c45a60728186b1cd6818d2`; `f3f9b54fede69e334ca48a77bef2f2da5e350f3a` |
| Recovered Mixed Native v3 evidence ZIP | 6,037,371 bytes; SHA-256 `9a18892b0b97a5cf9c11db3ea0139fc01e04954cdbf798c631782733c2db0372`; ZIP CRC PASS | Nested in Runner v4 evidence ZIP; reused for Mixed Native1 with recovery validation |
| QA-RELEASE-001 Runner v4 evidence ZIP | 16,884,311 bytes; SHA-256 `d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844`; 94 entries; CRC PASS | Drive ID `1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv` |
| QA-RELEASE-001 Runner Kit v4 ZIP | 4,619,575 bytes; SHA-256 `8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec`; 18 entries; CRC PASS; SHA256SUMS 18/18 | Drive ID `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ` |
| ARC-QA-RELEASE-001-QA-001 manifest | 7,763 bytes; SHA-256 `ded2b8674e68f7d40e9d3e9c1318edd6b1742bcf064ce560cd642f6b378e22b3` | Drive ID `1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq` |
| Published Release DLL at bbe494e | 401,920 bytes; SHA-256 `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`; Git blob `b4a1fa88a4b4e19f35a062ed99338b22111ec1af` | GitHub binary contents independently decoded and hashed |
| Runner v4 PowerShell source | SHA-256 `d75af47e19d381b3fb6dc76e27c160e0715f2b56cd9c9751e8951200efa4312a` | Runner Kit v4 SHA256SUMS; internal checksum PASS |
| [Git compare](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1) | 56 ahead / 0 behind, 16 административных путей | `dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1` |

**Не переоткрыты:** оригинальные handoff/patch, DLL bytes, ZIP, raw CSV, traces и сцены; Drive не проверялся. Повторных игровых тестов и измерений нет. Доказательства прежних QA сохранены в опубликованном FINAL и историческом STATE, а не дублированы целиком здесь.

## 10. Milestone archive — DEC-011 / ARC-C8.1A-QA-001

**Milestone:** C8.1a — Lifecycle & Separation Fix.  
**Package ID:** ARC-C8.1A-QA-001.  
**Role archive status:** **PARTIAL**.  
**Coordinator validation:** **PENDING**.  
**Manifest:** [ARC-C8.1A-QA-001__MANIFEST.md](https://docs.google.com/document/d/1DmCXNSeO4373RtLHdDSSSUSulVuFAzRG/edit?usp=drivesdk&ouid=115819884184443148935&rtpof=true&sd=true); Drive file ID 1DmCXNSeO4373RtLHdDSSSUSulVuFAzRG; SHA-256 d20043633ba083ba43b33ea90ff47de34241528880a6be6fdb1a7f619269069d.

- **Destination:** [02_QA](https://drive.google.com/drive/folders/1dp7_1X-TpykjF9f2PAHd7HxV4C89XLcL); CSV/C8.1a, Logs/C8.1a, Traces/C8.1a, Reports/C8.1a. One RAMP CSV is in the existing CSV parent folder because it was uploaded before CSV/C8.1a was created; its parent was not changed.
- **Uploaded evidence:** 6 CSV + 4 ZIP, 10 files, 12,135,478 bytes. Manifest contains every filename, MIME, byte size, source SHA-256, Drive ID/URL and uploaded SHA-256.
- **Integrity:** metadata/parent/size/MIME readback PASS for all 10; raw Drive download and local SHA-256 PASS for all 10; source and uploaded bytes match exactly; ZIP CRC PASS for S1–S4; link access through connected account PASS. No sharing/ownership/retention changes.
- **Deduplication:** exact-name Drive search and pre-upload folder listings found no existing copies. Duplicate (2)/(3) ZIP attachments had identical SHA-256; only one copy per unique hash uploaded. Candidate CSV unsuffixed Library records were not byte-verified, so no identity claim is made for those copies.
- **Missing evidence / reason for PARTIAL:** six baseline CSVs are Library metadata only and raw-byte materialization failed with the exact error: “This Project file does not have an authorized raw-byte materialization path.” C8.1a-kit.zip and run_parity_diagnostic.py / run_parity_remaining.py have the same limitation. Their Library IDs, names and sizes are in the manifest; no SHA was invented and none were uploaded. No standalone videos/screenshots were present in the accessible QA evidence set.
- **Evidence boundary:** archived test files are from the local candidate based on e832a45983b37111b5a9b1c45a5c92f6fbca97cd plus patch SHA 5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e; milestone acceptance remains on published bbe494e7ba127b560aba87d233551e53f1ab78de. Archive checkpoint did not run Godot, rebuild native code, repeat measurements or change QA verdict.
- **Coordinator action:** read back manifest and files, register package in RESOURCE_INDEX and record PARTIAL in TASKS/DEV_LOG. QA cannot mark coordinator validation PASS. Package is not fully archived until this validation and the missing evidence is resolved or the limitation is explicitly accepted by the leader.

## 11. QA-RELEASE-001 — scoped checkpoint: Mixed Native Release

**Отчёт:** [QA-RELEASE-001-001](reports/RELEASE/QA-RELEASE-001-001.md).  
**Scoped verdict:** **PASS WITH RISKS** — только Mixed Native Release trace.  
**Общая задача:** QA-RELEASE-001 **OPEN**.  
**Игровой SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de.  
**Административный HEAD до checkpoint:** 4be960a22efc533b36ed9d9c3c326b3b253116da.

- Опубликованная Release DLL получена из GitHub на точном bbe494e; её independently computed SHA-256 совпал с DLL внутри ZIP и loaded_sha256 process proof. Загружен ровно один Release module, Debug module отсутствует.
- Runtime flags: release=true, debug=false, editor=false; HordeCore/ ShotsCore instantiation PASS; lifecycle_version=1; Native Horde и Native Shots активны.
- Процесс Mixed Native завершился exit 0 без timeout. Main.tscn loaded, шесть обязательных узлов найдены. Итог: 3 600 шагов, 8 150 fires, 1 808 enemy_fires, 4 222 hits, 164 deaths, 6 kinds.
- Trace: 2 271 789 bytes; SHA-256 30dbabd95e0d903c6cc99c6f12dc153fd7f776090852855a7c53f5ce0965d43a; 3 600 последовательных step rows и 3 600 extra rows. Raw events/shots arrays сохранены для первых 160 шагов по схеме probe; dump=0 отключает подробный enemy dump.
- Исторический Mixed Native Debug baseline имеет тот же размер и SHA; прямое сравнение байтов вернуло equality=true. Baseline provenance: S3 / B-new-native.trace.txt, историческая база e832a45 + patch, не новый Debug run на bbe494e.
- Runner v3 report.json оставлен неизменённым и сообщает BLOCKED_OR_FAILED/trace_records=0. Это false negative: captured stdout содержит mojibake path, Godot log — корректный Unicode path; trace восстановлен, валиден и совпадает с baseline. Исходный Runner v3 resolver не приложен, поэтому точная реализация кодировочного дефекта не воспроизведена.
- Проверка выполнена как независимый анализ evidence ZIP; QA не запускала Windows/Godot повторно. ZIP: 6 037 371 bytes, SHA-256 9a18892b0b97a5cf9c11db3ea0139fc01e04954cdbf798c631782733c2db0372, CRC PASS.
- **NOT RUN:** Mixed GDScript Release; Dense Pack Native/GDScript Release; Mortal Native/GDScript Release; строгие Release Native/GDScript comparisons. Эти проверки не закрыты данным отчётом.
- QA-003 остаётся принятым историческим техническим долгом; строгая cross-backend parity не ослаблялась и этим сценарием не подтверждается.
- QA-RELEASE-001 evidence ZIP пока не архивирован в Drive / 02_QA; архивирование полного набора остаётся pending до завершения остальных сценариев.

## 12. QA-RELEASE-001 — финальный checkpoint Runner v4

**Отчёт:** [QA-RELEASE-001-002](reports/RELEASE/QA-RELEASE-001-002.md).  
**Verdict:** **PASS WITH RISKS** — QA-RELEASE-001 завершена со стороны QA.  
**Игровой SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de.  
**Административный HEAD до checkpoint:** d2fa98505a82de2dc237b9f7f11a7ef4c3a68db2.

- Опубликованная Release DLL: 401 920 bytes, SHA-256 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2; Git blob b4a1fa88a4b4e19f35a062ed99338b22111ec1af. Debug DLL: 435 200 bytes, SHA-256 983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e. .gdextension SHA-256 fd12f675c357494d35a89c6faf6ac647879ef42e93158675a61d923e735d1023.
- Process/module proofs: 6/6 Release trace processes and 2/2 Release lifecycle processes observed exactly one Release DLL, zero Debug DLL, expected export path and published Release SHA. All six trace processes exit 0 without timeout.
- Six Release traces: Mixed Native/GDScript 3600 steps; Dense Pack Native/GDScript 1200 steps; Mortal Native/GDScript 355 steps. All step indices sequential; all six byte-identical to their respective historical same-backend Debug baselines. Same-backend comparisons 6/6 PASS.
- Provenance caveat: Mixed Native1 was imported by Runner v4 from validated recovered v3 archive (nested ZIP SHA 9a18892b0b97a5cf9c11db3ea0139fc01e04954cdbf798c631782733c2db0372), not rerun by v4. The other five traces were generated by v4.
- Strict Native/GDScript parity: FAIL in Mixed (first diff line 286), Dense Pack (1522), Mortal (298). First-difference signatures match historical QA-003; same-backend Release traces equal baseline, so no new Release-specific divergence. QA-003 remains OPEN/accepted debt; strict parity is not PASS.
- Release lifecycle positive: PASS. Negative sensitivity: expected exit 1 and exactly three intended assertion errors under break=1; no Parse Error/SCRIPT ERROR. This tests the intended GDScript zero-push mutation only, not a C++ source mutation/rebuild.
- Runner R-01: regex capture of TRACE DONE retains terminal CR from CRLF; exact summary comparison returns 1/6. QA normalized only terminal CR and got 6/6; raw trace comparisons and step continuity also 6/6. This is a Runner reporting defect, not game failure. R-02 first-difference classifier is not exhaustive; R-03 Runner Kit manifest/preparation status is stale (V4_PREPARED_STATICALLY_NOT_RUNTIME_TESTED).
- Evidence ZIP: 16,884,311 bytes, SHA-256 d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844, 94 entries CRC PASS. Runner Kit v4 ZIP: 4,619,575 bytes, SHA-256 8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec, 18 entries CRC PASS; internal SHA256SUMS 18/18 PASS.
- Archive package ARC-QA-RELEASE-001-QA-001: QA role status READY; coordinator validation PENDING. Evidence ZIP: [Drive](https://drive.google.com/file/d/1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv/view?usp=drivesdk), ID 1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv. Runner Kit: [Drive](https://drive.google.com/file/d/15axVmUp2KhcApCLjPOGIiAmTVatECwAQ/view?usp=drivesdk), ID 15axVmUp2KhcApCLjPOGIiAmTVatECwAQ. Manifest: [Drive](https://docs.google.com/document/d/1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq/edit?usp=drivesdk), ID 1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq, SHA-256 ded2b8674e68f7d40e9d3e9c1318edd6b1742bcf064ce560cd642f6b378e22b3.
- Metadata readback, parent, MIME, size, Drive SHA-256 and connected-account fetch PASS for both ZIPs and manifest. No Drive sharing/ownership/retention changes.
- QA did not rerun Windows/Godot; this is an independent evidence and Runner source audit. QA-NATIVE-001, QA-LIFECYCLE-001 and PERF-C8.1a remain separate and unclosed.
- **Coordinator action:** read back manifest/files, register ARC-QA-RELEASE-001-QA-001 in RESOURCE_INDEX and record archive status in TASKS/DEV_LOG. Until then, archive remains ARCHIVE PENDING, not fully archived.

