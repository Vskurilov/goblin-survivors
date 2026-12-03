# QA_STATE — рабочее состояние QA

**Статус:** CHECKPOINT QA-RELEASE-001-003 — archive readback PASS; QA role READY, coordinator validation PENDING. Техническая приёмка QA-RELEASE-001 остаётся ACCEPTED — PASS WITH RISKS.  
**Дата checkpoint:** 2026-12-03T19:55:00+03:00  
**Роль:** независимый QA  
**Владелец:** QA-инженер  
**Последний проверенный административный HEAD до STATE-коммита:** 0bd81e8a1957a9f35eae4a1d4dc7276d0f59c174  
**Последний QA-проверенный и текущий игровой SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de  
**Blob QA_STATE до обновления:** 57b5561bb747737ad0c959ff26cc4650ec1355bf

> Навигационный снимок, не новый QA-отчёт и не новый verdict. SHA этого STATE-коммита и результат readback передаются координатору после публикации.

## 1. Текущая позиция

- **Техническая приёмка QA-RELEASE-001:** руководитель одобрил, координатор зарегистрировал **ACCEPTED — PASS WITH RISKS**. Игровой SHA: bbe494e7ba127b560aba87d233551e53f1ab78de. Этот verdict не пересматривается архивной проверкой.
- **Текущая QA-работа:** независимый readback исправленного Runner Kit v4 завершён с PASS в [QA-RELEASE-001-003](reports/RELEASE/QA-RELEASE-001-003.md). QA archive role status READY; coordinator validation PENDING.
- **Последний QA-отчёт:** [QA-RELEASE-001-003 — независимый readback исправленного Runner Kit v4](reports/RELEASE/QA-RELEASE-001-003.md), 03.12.2026. Предыдущий технический verdict остаётся в [QA-RELEASE-001-002](reports/RELEASE/QA-RELEASE-001-002.md).
- **Release DLL:** опубликованный файл на bbe494e независимо захеширован; 401 920 bytes, SHA-256 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2. Шесть trace-процессов и два Release lifecycle-процесса подтверждают загрузку ожидаемого Release-модуля.
- **Release traces:** 6/6 полных последовательных трассировок; каждая побайтно совпадает с соответствующим историческим Debug baseline. Same-backend Release/Debug: 6/6 PASS.
- **Strict parity:** Native/GDScript остаётся FAIL во всех трёх сценариях, известное семейство QA-003; технический долг остаётся OPEN.
- **Lifecycle:** Release positive PASS; negative sensitivity PASS как ожидаемый negative test. C++ mutation/rebuild не выполнялся.
- **Runner v4 runtime-замечания:** R-01 CRLF summary count, R-02 first-difference classifier и R-03 runtime-status documentation остаются отдельными замечаниями к Runner. ARCHIVE-FIX-01 исправляет только архивную документацию/контрольные суммы, а не поведение Runner.
- **Архивная коррекция:** первоначальный Runner Kit v4 на самом деле проходит path-qualified SHA256SUMS 17/17; root manifest 16/16; baseline manifest 6/6. Предыдущая запись QA о 18/18 была ошибочной. Два файла manifest.json имеют разные полные пути и разные корректные SHA. Исправление зафиксировано в QA-RELEASE-001-003.
- **Исправленный Runner Kit ARCHIVE-FIX-01:** 20 entries, ZIP CRC PASS, SHA256SUMS 19/19, root manifest 18/18, baseline manifest 6/6, Runner source hashes 5/5 совпадают с оригиналом. Размер 4 622 844 bytes; SHA-256 319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f.
- **Git:** compare игрового SHA → проверенный HEAD 0bd81e8a1957a9f35eae4a1d4dc7276d0f59c174: 76 коммитов вперёд / 0 назад; 21 изменённый путь только coordination/, plans/DEVELOPER_STATE.md и qa/. Игровых файлов в diff нет.
- **Архив QA-RELEASE-001:** пакет ARC-QA-RELEASE-001-QA-001; QA role READY, coordinator validation PENDING. Evidence ZIP и обе версии Runner Kit сохранены без перезаписи; исправленный Runner Kit зарегистрирован по developer-owned Drive ID. Обновлённый manifest rev02 загружен в QA Reports. Подробности — §13.
- **Архив C8.1a:** ARC-C8.1A-QA-001 остаётся PARTIAL; это отдельный пакет и не меняет QA-RELEASE-001 acceptance.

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
| QA-RELEASE-001 | CLOSED / ACCEPTED | Medium | Руководитель одобрил PASS WITH RISKS; Release DLL load, traces и lifecycle подтверждены в QA-RELEASE-001-002 | Архивная регистрация отдельно отслеживается в ARC-QA-RELEASE-001-QA-001 |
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

**Действие:** передать координатору [QA-RELEASE-001-003](reports/RELEASE/QA-RELEASE-001-003.md) и manifest revision 02 для независимого readback и регистрации. Исправленный Runner Kit уже проверен QA; дальнейшее изменение или повторная загрузка QA не требуется.

**Проверяемый SHA:** игровой bbe494e7ba127b560aba87d233551e53f1ab78de; административный HEAD до этого STATE-коммита 0bd81e8a1957a9f35eae4a1d4dc7276d0f59c174. Corrected Runner Kit SHA-256 319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f.

**Входные материалы:** Evidence ZIP, первоначальный Runner Kit v4, исправленный ARCHIVE-FIX-01, manifest revision 02 и QA-RELEASE-001-003.

**Ожидаемый артефакт:** coordinator readback нового Drive file ID 1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5, сверка manifest rev02 и обновление RESOURCE_INDEX/TASKS/DEV_LOG/COORDINATOR_STATE. QA не редактирует coordination/.

**Следующие отдельные QA-направления:** QA-003 остаётся строгим FAIL/accepted debt; QA-NATIVE-001 (C++ mutation/rebuild), QA-LIFECYCLE-001 (per-target gem/drop и callbacks/reentrancy) и PERF-C8.1a (повтор RAMP 2000/3000) остаются открытыми. Повторный запуск Release traces из-за archive-only correction не требуется.

**Архивирование:** QA role READY; coordinator validation PENDING. Не объявлять ARC полностью архивированным до coordinator readback/registration.

## 8. Границы полномочий

- В этом checkpoint разрешено изменить только `qa/reports/RELEASE/QA-RELEASE-001-003.md`, `qa/README.md` и `qa/QA_STATE.md`. QA не изменяет TASKS, DEV_LOG, coordination/, plans/, игровой код, STATE других ролей и настройки репозитория.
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
| QA-RELEASE-001 original Runner Kit v4 ZIP | 4,619,575 bytes; SHA-256 `8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec`; 18 entries; CRC PASS; path-qualified SHA256SUMS 17/17; root manifest 16/16; baseline manifest 6/6 | Drive ID `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ`; previous QA claim 18/18 corrected by QA-RELEASE-001-003 |
| QA-RELEASE-001 corrected Runner Kit v4 ARCHIVE-FIX-01 | 4,622,844 bytes; SHA-256 `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f`; 20 entries; CRC PASS; SHA256SUMS 19/19; root manifest 18/18; baseline manifest 6/6; Runner sources 5/5 unchanged | Drive ID `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5`; `03_DEVELOPMENT/Handoffs` |
| ARC-QA-RELEASE-001-QA-001 manifest revision 02 | 8,706 bytes; SHA-256 `f7a8b3d6743817c88fd08865b15f51310fe02f9f21f0912a2561300f3ee20d35` | Drive ID `1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK`; `02_QA/Reports/QA-RELEASE-001` |
| QA-RELEASE-001-003 archive readback report | Independent archive correction; verdict PASS for archive integrity only | [QA-RELEASE-001-003](reports/RELEASE/QA-RELEASE-001-003.md) |
| ARC-QA-RELEASE-001-QA-001 manifest | 7,763 bytes; SHA-256 `ded2b8674e68f7d40e9d3e9c1318edd6b1742bcf064ce560cd642f6b378e22b3` | Drive ID `1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq` |
| Published Release DLL at bbe494e | 401,920 bytes; SHA-256 `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`; Git blob `b4a1fa88a4b4e19f35a062ed99338b22111ec1af` | GitHub binary contents independently decoded and hashed |
| Runner v4 source/configuration set | 5 files, all SHA-256 and sizes match original Runner Kit v4 byte-for-byte | `RUNNER-SOURCE-HASHES.txt` in ARCHIVE-FIX-01; 5/5 PASS |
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
- Evidence ZIP: 16,884,311 bytes, SHA-256 d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844, 94 entries CRC PASS. Original Runner Kit v4 ZIP: 4,619,575 bytes, SHA-256 8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec, 18 entries CRC PASS; path-qualified SHA256SUMS 17/17 PASS (the earlier 18/18 statement was incorrect; see QA-RELEASE-001-003). Root manifest 16/16; baseline manifest 6/6.
- Archive package ARC-QA-RELEASE-001-QA-001: QA role status READY; coordinator validation PENDING. Evidence ZIP: [Drive](https://drive.google.com/file/d/1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv/view), ID 1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv. Original Runner Kit v4 retained: [Drive](https://drive.google.com/file/d/15axVmUp2KhcApCLjPOGIiAmTVatECwAQ/view), ID 15axVmUp2KhcApCLjPOGIiAmTVatECwAQ. Corrected ARCHIVE-FIX-01: [Drive](https://drive.google.com/file/d/1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5/view), ID 1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5, SHA-256 319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f. Manifest revision 02: [Drive](https://docs.google.com/document/d/1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK/edit), ID 1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK, SHA-256 f7a8b3d6743817c88fd08865b15f51310fe02f9f21f0912a2561300f3ee20d35. Previous manifest revision 01 remains unchanged.
- Metadata readback, parent, MIME, size, Drive SHA-256 and connected-account fetch PASS for both ZIPs and manifest. No Drive sharing/ownership/retention changes.
- QA did not rerun Windows/Godot; this is an independent evidence and Runner source audit. QA-NATIVE-001, QA-LIFECYCLE-001 and PERF-C8.1a remain separate and unclosed.
- **Coordinator action:** read back manifest/files, register ARC-QA-RELEASE-001-QA-001 in RESOURCE_INDEX and record archive status in TASKS/DEV_LOG. Until then, archive remains ARCHIVE PENDING, not fully archived.

## 13. QA-RELEASE-001 — archive readback correction ARCHIVE-FIX-01

**Отчёт:** [QA-RELEASE-001-003](reports/RELEASE/QA-RELEASE-001-003.md).  
**Scoped verdict:** **PASS** — целостность исправленного архива подтверждена; это не новый игровой verdict.  
**Техническая приёмка:** QA-RELEASE-001 остаётся ACCEPTED — PASS WITH RISKS по решению руководителя/координатора.  
**Игровой SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de.  
**Административный HEAD до checkpoint:** 0bd81e8a1957a9f35eae4a1d4dc7276d0f59c174.

- Новый Runner Kit: [ARCHIVE-FIX-01](https://drive.google.com/file/d/1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5/view), Drive ID 1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5; 4,622,844 bytes; SHA-256 319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f; parent 03_DEVELOPMENT/Handoffs.
- ZIP inventory: 20 entries; CRC PASS. Internal SHA256SUMS 19/19 PASS. Root manifest files map 18/18 PASS. Historical baseline manifest files map 6/6 PASS.
- Runner source/configuration hashes: 5/5 identical to original v4. All 16 common entries except root manifest and SHA256SUMS are byte-identical; only those two common files changed; two archive documentation files added; no original entries removed.
- Original Runner Kit recheck: 18 entries; CRC PASS; SHA256SUMS 17/17 PASS by full relative path; root manifest files map 16/16; baseline manifest files map 6/6. The root manifest.json and baseline/manifest.json are distinct paths with distinct valid hashes. The earlier coordinator mismatch selected the baseline hash against the root path; exact tool command is not established.
- **QA correction:** QA-RELEASE-001-002 incorrectly stated internal SHA256SUMS 18/18 for the original ZIP. The actual list has 17 records and all 17 pass. This correction is explicit in QA-RELEASE-001-003; the previous report is not rewritten.
- Updated QA archive manifest: [revision 02](https://docs.google.com/document/d/1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK/edit), Drive ID 1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK; 8,706 bytes; SHA-256 f7a8b3d6743817c88fd08865b15f51310fe02f9f21f0912a2561300f3ee20d35; parent 02_QA/Reports/QA-RELEASE-001. Previous manifest revision 01 is retained unchanged.
- No Runner PowerShell/GDScript source, baseline trace, game source, DLL, GDExtension, test result or QA technical verdict changed. No runtime tests were rerun.
- **Archive status:** QA role READY; coordinator validation PENDING. Coordinator must independently read back ARCHIVE-FIX-01 and manifest revision 02, then update RESOURCE_INDEX/TASKS/DEV_LOG/COORDINATOR_STATE. QA does not set final ARCHIVE PASS.

