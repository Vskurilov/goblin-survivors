# QA_STATE — рабочее состояние QA

**Статус:** CT-09 QA-role checkpoint — **PASS WITH RISKS**; clean-chat round-trip **PASS**; CHECKPOINT NOW **PASS**; EMERGENCY HANDOFF **PASS (procedural)**. **DEV-C8.1b evidence QA-check RES-014 — CLOSED / PASS WITH RISKS** по отчётам QA-C8.1b-EVIDENCE-001 и follow-up QA-C8.1b-EVIDENCE-002. **QA-C8.1b-RUNNER-AUDIT-001 — FAIL для Runner 02.4h; QA-C8.1b-RH-A-001 — FAIL для Runner 02.4i (исторический verdict); QA-C8.1b-RH-A-002 — BLOCKED для exact Runner 02.4x:** 21/21 modules, 185/185 offline tests и S09.1–S09.5 synthetic PASS; S09.6 Godot Runtime NOT RUN; R14/R15 PARTIAL; RH-A остаётся OPEN. **Полный QA-C8.1b-FINAL остаётся PARTIAL / PENDING / BLOCKED; DEV-C8.1b остаётся OPEN / NOT ACCEPTED.** ADM-013 закрыта координатором 04.12.2026; это отдельный workstream.
**Дата checkpoint:** 2026-12-07
**Роль:** независимый QA  
**Владелец:** QA-инженер  
**Последний проверенный административный HEAD до STATE-коммита:** a83380b3538b78e434c9efa23481b2ea0b7e4942
**Последний QA-проверенный и текущий игровой SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de  
**HEAD предыдущего clean-chat round-trip:** cdeff7458b2acab59b356f5f3115d5db8b3d31d5  
**Game SHA предыдущего clean-chat round-trip:** bbe494e7ba127b560aba87d233551e53f1ab78de  
**Blob QA_STATE до этого checkpoint:** b6ff3a68a8f7c8c98da9b9b37ca65f6910281453  
**QA STATE commit before this update:** b0ae70c2d01903d85d51f0ea3523d6c7f06471b4. Earlier 2026-12-05 checkpoint commit: 1029d16cca1df1bb49e36c1207a7175fdf087ebf

> Навигационный снимок; исторический CT-09 сохранён. Новое заключение по Runner — отдельный отчёт RUNNER-AUDIT-001, не приёмка игрового среза.

## 1. Текущая позиция

- **Техническая приёмка QA-RELEASE-001:** руководитель одобрил, координатор зарегистрировал **ACCEPTED — PASS WITH RISKS**. Игровой SHA: bbe494e7ba127b560aba87d233551e53f1ab78de. Этот verdict не пересматривается архивной проверкой.
- **Актуальный QA-аудит Runner:** [QA-C8.1b-RUNNER-AUDIT-001](reports/C8.1/QA-C8.1b-RUNNER-AUDIT-001.md), 05.12.2026, FAIL для надёжности Runner как sole gate, исследование завершено. Новые exact-current-candidate Draft-02.4h Extended/Full из Developer STATE §32 перепроверены; AB/DC byte-identical; Full FAIL_STRICT известного DEBT-QA-003. Предыдущий scoped RES-014 PASS WITH RISKS сохранён. Актуальный handoff — §19 ниже; прежний §18 исторический.
- **Предыдущая QA-работа:** повторный независимый аудит RES-014 опубликован как [QA-C8.1b-EVIDENCE-002](reports/C8.1/QA-C8.1b-EVIDENCE-002.md), verdict **PASS WITH RISKS** только для пяти­минутного DEBUG High-Density Endurance evidence. Raw ZIP, ZIP CRC, SHA256SUMS, source inventory, byte-exact candidate, 4 профиля × 30 окон и 70/70 offline tests проверены. Полный QA-C8.1b-FINAL остаётся PARTIAL / PENDING / BLOCKED; Release, Performance, 2.4e Extended/Full raw evidence, strict/backend proof и owner acceptance не закрыты. ADM-013 закрыта координатором 04.12.2026 и не связана с техническим QA C8.1b.
- **Последний QA-отчёт:** [QA-RELEASE-001-003 — независимый readback исправленного Runner Kit v4](reports/RELEASE/QA-RELEASE-001-003.md), 03.12.2026. Предыдущий технический verdict остаётся в [QA-RELEASE-001-002](reports/RELEASE/QA-RELEASE-001-002.md).
- **Предыдущий QA-отчёт по C8.1b evidence:** [QA-C8.1b-EVIDENCE-002](reports/C8.1/QA-C8.1b-EVIDENCE-002.md), 05.12.2026; PASS WITH RISKS только для RES-014; уточняет среду как Windows 11 build 22631 и фиксирует full-scope blockers.
- **Release DLL:** опубликованный файл на bbe494e независимо захеширован; 401 920 bytes, SHA-256 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2. Шесть trace-процессов и два Release lifecycle-процесса подтверждают загрузку ожидаемого Release-модуля.
- **Release traces:** 6/6 полных последовательных трассировок; каждая побайтно совпадает с соответствующим историческим Debug baseline. Same-backend Release/Debug: 6/6 PASS.
- **Strict parity:** Native/GDScript остаётся FAIL во всех трёх сценариях, известное семейство QA-003; технический долг остаётся OPEN.
- **Lifecycle:** Release positive PASS; negative sensitivity PASS как ожидаемый negative test. C++ mutation/rebuild не выполнялся.
- **Runner v4 runtime-замечания:** R-01 CRLF summary count, R-02 first-difference classifier и R-03 runtime-status documentation остаются отдельными замечаниями к Runner. ARCHIVE-FIX-01 исправляет только архивную документацию/контрольные суммы, а не поведение Runner.
- **Архивная коррекция:** первоначальный Runner Kit v4 на самом деле проходит path-qualified SHA256SUMS 17/17; root manifest 16/16; baseline manifest 6/6. Предыдущая запись QA о 18/18 была ошибочной. Два файла manifest.json имеют разные полные пути и разные корректные SHA. Исправление зафиксировано в QA-RELEASE-001-003.
- **Исправленный Runner Kit ARCHIVE-FIX-01:** 20 entries, ZIP CRC PASS, SHA256SUMS 19/19, root manifest 18/18, baseline manifest 6/6, Runner source hashes 5/5 совпадают с оригиналом. Размер 4 622 844 bytes; SHA-256 319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f.
- **Git:** текущий main HEAD 9a578e24cb33b8dcf19d6c161bccd5b4acc0815f; game SHA bbe494e7ba127b560aba87d233551e53f1ab78de; compare 113 ahead / 0 behind, 24 изменённых пути только в coordination/, plans/DEVELOPER_STATE.md и qa/, игровых файлов нет. Предыдущий round-trip выполнен на HEAD cdeff7458b2acab59b356f5f3115d5db8b3d31d5; compare от него до текущего main — 10 ahead / 0 behind, изменения только в coordination/ и plans/DEVELOPER_STATE.md.
- **Архив QA-RELEASE-001:** пакет ARC-QA-RELEASE-001-QA-001 имеет текущий статус **ARCHIVE PASS** по RESOURCE_INDEX.md, TASKS.md, DEV_LOG.md и COORDINATOR_STATE.md; координатор завершил независимый raw-byte/metadata readback 04.12.2026. Evidence ZIP, исторический Runner Kit v4 и manifest revisions 01/02 находятся в 02_QA. Исправленный ARCHIVE-FIX-01 остаётся developer-owned в 03_DEVELOPMENT/Handoffs и не копировался в QA. QA-README синхронизирован с финальным статусом; manifest rev02 сохраняет корректный исторический статус PENDING на момент его подготовки.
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

**Действие:** QA завершила собственную часть CT-09 и опубликовала owner checkpoint в единственном разрешённом файле. Следующий исполнитель — координатор: независимо прочитать новый commit и blob, подтвердить diff только qa/QA_STATE.md, сверить ссылки/HEAD/game SHA и дождаться аналогичного owner checkpoint разработчика в plans/DEVELOPER_STATE.md. После этого координатор выполняет финальную проверку всех трёх ролей и только затем решает вопрос о закрытии ADM-013.

**Текущая база перед этим STATE-коммитом:** административный HEAD 9a578e24cb33b8dcf19d6c161bccd5b4acc0815f; игровой SHA bbe494e7ba127b560aba87d233551e53f1ab78de. Предыдущий QA_STATE blob b572ae119a7ec8d16c2c26814feff8cf5a32fb14.

**Не запускать в рамках ADM-013:** игровые тесты, Godot, сборки, C++/GDScript runtime и performance measurements. C8.1b остаётся вне QA verdict до отдельного точного handoff/candidate/evidence.

**Следующие отдельные QA-направления:** QA-003 / DEBT-QA-003 остаётся строгим FAIL / accepted debt; QA-NATIVE-001 (C++ mutation/rebuild), QA-LIFECYCLE-001 (per-target gem/drop и callbacks/reentrancy) и PERF-C8.1a (повтор RAMP 2000/3000) остаются открытыми. QA-C8.1b-FINAL ожидает точный кандидат, handoff и доказательства.

**Архивирование:** новых уникальных raw QA-артефактов для CT-09 нет; статус — NO NEW QA ARCHIVE ARTIFACTS. Существующие архивы переиспользованы по зарегистрированным IDs; дубликаты не создавались.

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



## 14. CT-09 — QA role Context Guard / Emergency Handoff (04.12.2026)

**Scope:** только роль независимого QA. Это административная проверка преемственности, не новый игровой QA verdict и не повторная приёмка C8.1a/QA-RELEASE-001.  
**Verdict QA role:** **PARTIAL**. **ADM-013 остаётся OPEN**; этот STATE не закрывает задачу за координатора, разработчика или руководителя.

### 14.1. BOOTSTRAP и источники

- Репозиторий: `Vskurilov/goblin-survivors`, ветка `main`.
- Проверенный административный HEAD до STATE-коммита: `10fca361d2eec031c0659524fbb5dc469335b183`.
- Последний подтверждённый игровой SHA: `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- Git compare: 100 ahead / 0 behind; 23 изменённых пути — только `coordination/`, `plans/DEVELOPER_STATE.md` и `qa/`; игровых файлов в diff нет.
- После первоначальной публикации CT-09 STATE коммитом `cea3a38b95ba11186bf7ab35251622c8f5076fe4` main продвинулся двумя developer STATE-коммитами: `4455b35a85cfa3f7a991e044a3b294356ba54bb6` и `10fca361d2eec031c0659524fbb5dc469335b183`. Оба изменили только `plans/DEVELOPER_STATE.md`; последний содержит developer-reported Draft-02.4c Extended Interactive smoke PASS. Это не независимый QA verdict и не результат тестов, выполненных данным QA-сеансом. Игровой SHA остался `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- Прочитаны актуальные документы и зафиксированные blob SHA:
  - `coordination/PROJECT_RULES.md` v1.6 — `0164979bb83fdcb470dd5fcb563e309d7924b28b`;
  - `coordination/ROLES.md` v1.5 — `6985126c9934e1f4fe235e8ce4d3ccd060a4733b`;
  - `coordination/CONTINUITY_PROTOCOL.md` v1.3 — `5fd1dde00f6e72dbd9a1e64d322831457cde0d16`;
  - `coordination/CONTINUITY_ACCEPTANCE_TEST.md` v1.2 — `c38faae21b6d7ff09e5a2f7d822a7a1f52e4fb2c`;
  - `coordination/RESOURCE_INDEX.md` — `b39e531fa5f7288382a9f9c2254f77d02c926cd6`;
  - `coordination/TASKS.md` v2.6 — `fbb9267b9fd019785d894bf4fc249793c8e079b8`;
  - `coordination/DEV_LOG.md` — `c5f40c181c9b8a87196a5a7871687c67d5b16a92`;
  - `qa/QA_RULES.md` — `20db90f6d8b74fcb95c45a60728186b1cd6818d2`;
  - `qa/TEST_PLAN.md` — `04c7716c491d2db3e792899f7eb07582edddb366`;
  - `qa/REGRESSION.md` — `a3cbd89518df10605ec261edf5bdeab4041ac2c9`;
  - `qa/README.md` — `f1e1a9482957cbfef0ac76537884182f3c7182ac`;
  - `qa/QA_STATE.md` до checkpoint — `41f7425db5d86a6efbfc87c6e1842418cec2ffbe`;
  - последний QA report `QA-RELEASE-001-003.md` — `9a3bf51df831807c2fd017445d7f390adf3bf3d2`.
- В актуальном TASKS ADM-013 остаётся OPEN; до этого checkpoint QA validation и QA round-trip были PENDING. DEV_LOG фиксирует прежние platform incidents как LIKELY CONVERSATION-LENGTH LIMIT / NOT CONFIRMED, без дословного системного текста и скриншота.
- Последний QA report остаётся архивным PASS только для целостности ARCHIVE-FIX-01; технический verdict QA-RELEASE-001 остаётся ACCEPTED — PASS WITH RISKS. Ни один существующий verdict не изменялся.

### 14.2. CHECKPOINT NOW

- Preflight выполнен: роль, активная проверка CT-09, входные GitHub/Drive источники, отдельные main/game SHA, место сохранения и способ восстановления установлены.
- Post-work checkpoint: этот STATE обновлён в единственном разрешённом QA-пути. Commit SHA и полный diff передаются координатору после readback.
- Изменения в рамках checkpoint ограничены `qa/QA_STATE.md`. `coordination/`, игровой код, `plans/`, остальные QA-файлы и прежние QA verdict не изменялись.
- Локальный checkout проекта в этом QA-сеансе недоступен: `git status --short`, локальный dirty tree и незакоммиченные локальные файлы **NOT INSPECTED**. Не утверждать, что локальная рабочая копия чистая. Проверены удалённый GitHub HEAD и commit diff.
- Игровые тесты, Godot, сборки, C++/GDScript runtime и performance measurements **NOT RUN** — отдельное поручение отсутствует и CT-09 этого не требует.

### 14.3. EMERGENCY HANDOFF

Аварийная передача проверена процедурно по `coordination/templates/EMERGENCY_HANDOFF_TEMPLATE.md`; поля шаблона зафиксированы в этом STATE, отдельный файл не создавался.

- **Дата/время:** `2026-12-04T13:35:00+03:00`.
- **Роль / задача:** независимый QA / CT-09 QA-role validation / ADM-013.
- **Статус:** PARTIAL.
- **Причина:** явная команда CHECKPOINT NOW + EMERGENCY HANDOFF и проверка восстановления после риска ограничения длины чата.
- **Инцидентные данные:** предыдущие сообщения руководителя о «ошибке размера переписки» зарегистрированы в DEV_LOG. Точный системный текст, screenshot, URL/ID исходного чата, точное время первого сбоя, модель/браузер/ОС в момент сбоя, доступность Branch in new chat и результат короткого сообщения в отдельном чате — **NOT CAPTURED**. В текущем QA-сеансе нового платформенного сбоя не воспроизводили и старый чат искусственно не переполняли.
- **Причина ошибки:** не подтверждена. Версия о максимальной длине отдельной переписки остаётся LIKELY / NOT CONFIRMED; не смешивать её с ошибками Godot, Runner или PowerShell.
- **Context Guard:** точный остаток context window, скрытый счётчик и фоновое предупреждение роли недоступны. CHECKPOINT ADVISED — только эвристика; фиксированный лимит сообщений/токенов и гарантированное предупреждение не заявляются.
- **Локальное состояние:** локальная рабочая копия и локальный diff не доступны; для продолжения использовать GitHub main и собственный STATE.
- **Ролевые полномочия:** QA пишет только в `qa/`; не изменяет `coordination/`, `plans/`, игровой код, DLL и чужие STATE; не загружает файлы других владельцев.

Официальные источники OpenAI проверены:
- [Troubleshooting ChatGPT Error Messages](https://help.openai.com/en/articles/7996703-troubleshooting-chatgpt-error-messages): для длинных/многотуровых чатов предлагается новый чат; при сообщении о максимальной длине можно открыть ветку от более раннего завершённого ответа. Ветка содержит историю только до выбранного ответа, более поздние сообщения остаются в исходном чате. Если свежий чат ошибается после короткого сообщения — проверить OpenAI Status, приватное окно/другой браузер и, если сбой устойчив, собрать HAR и browser console errors для Support.
- [Why does ChatGPT say “Context window full” or “Chat memory full”?](https://help.openai.com/en/articles/20001639-why-does-chatgpt-say-context-window-full-or-chat-memory-full): длинные обмены могут заполнить отдельную переписку; при повторении ошибки в новом чате после короткого сообщения предлагается проверить OpenAI Status и чистый браузерный сеанс.

### 14.4. Инвентарь собственных QA-артефактов / 02_QA

- Поиск `CT-09`, `ADM-013` и `continuity` не выявил существующего отдельного QA-архива CT-09. Новых уникальных raw CSV/logs/traces/videos/screenshots/configs в этой проверке не создавалось: **NO NEW QA ARCHIVE ARTIFACTS**. QA_STATE хранится в GitHub, не дублируется в Drive.
- Канонические 02_QA категории и релевантные подпапки перечислены и прочитаны; дубликаты не создавались. Папка Videos пуста.
- Read-only metadata сверена для существующих QA-файлов:
  - Evidence ZIP: Drive ID `1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv`, 16,884,311 B, SHA-256 `d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844`, `02_QA/Traces/QA-RELEASE-001`;
  - первоначальный Runner Kit v4: Drive ID `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ`, 4,619,575 B, SHA-256 `8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec`, `02_QA/Reports/QA-RELEASE-001`;
  - manifest revision 02: Drive ID `1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK`, 8,706 B, SHA-256 `f7a8b3d6743817c88fd08865b15f51310fe02f9f21f0912a2561300f3ee20d35`;
  - исторический manifest revision 01: Drive ID `1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq`, 7,763 B, SHA-256 `ded2b8674e68f7d40e9d3e9c1318edd6b1742bcf064ce560cd642f6b378e22b3`;
  - C8.1a manifest: Drive ID `1DmCXNSeO4373RtLHdDSSSUSulVuFAzRG`, 15,080 B, SHA-256 `d20043633ba083ba43b33ea90ff47de34241528880a6be6fdb1a7f619269069d`.
- Существующие C8.1a raw QA evidence: 6 CSV + 4 ZIP, суммарно 12,135,478 B по manifest; inventory подтверждён listing папок. В этом CT-09 checkpoint raw bytes этих десяти файлов повторно не скачивались и не хешировались. Их историческая source/uploaded SHA verification остаётся в manifest и прежнем checkpoint, не заявляется как новый raw-byte retest.
- ARC-QA-RELEASE-001-QA-001 имеет текущий **ARCHIVE PASS** в RESOURCE_INDEX/TASKS; исторический ARC-C8.1A-QA-001 остаётся **PARTIAL** из-за ранее зафиксированных недоступных raw baseline/reproducibility sources. Статусы не смешиваются.
- Исправленный Runner Kit ARCHIVE-FIX-01 остаётся developer-owned в `03_DEVELOPMENT/Handoffs`; его повторная копия в 02_QA не создавалась.
- Drive metadata сообщает `shared=false`; доступ через текущий подключённый аккаунт подтверждён. Доступность файлов для других Google-аккаунтов не утверждается.

### 14.5. CT-09 QA-role result

| Проверка | Результат | Основание |
|---|---|---|
| Чтение актуальных правил, ролей, протокола, acceptance test, TASKS, RESOURCE_INDEX и QA sources | PASS | Файлы прочитаны с текущего main; blob SHA записаны выше |
| Отдельная проверка main HEAD и game SHA | PASS | HEAD `10fca361...`; game SHA `bbe494e...`; compare 100/0, только административные пути |
| Проверка собственных QA-артефактов и 02_QA | PASS | Папки и metadata проверены; новые уникальные raw артефакты отсутствуют; дубликаты не создавались |
| CHECKPOINT NOW | PASS после публикации и readback этого STATE-коммита | Verified commit diff содержит только `qa/QA_STATE.md` |
| EMERGENCY HANDOFF | PASS для процедурной подготовки; инцидентные данные PARTIAL / NOT CAPTURED | Шаблон заполнен, bootstrap подготовлен; историческая ошибка не воспроизводилась |
| Чистый новый чат / BOOTSTRAP round-trip | **BLOCKED / NOT RUN** | Текущий интерфейс не предоставляет QA-сеансу действие создания отдельного нового чата. Симуляция в этом же чате не считается round-trip и не объявляется PASS |
| Игровые тесты | NOT RUN | Не входили в поручение; отдельного запуска не было |

**Общий результат QA роли: PARTIAL.** Критический round-trip остаётся непроверенным. Это не FAIL и не доказательство неисправности протокола; это ограничение текущего интерфейса выполнения. После ручного открытия нового пустого чата руководителем необходимо вставить bootstrap ниже и проверить, что новая сессия восстанавливает состояние только по каноническим источникам.

### 14.6. Готовый bootstrap для отдельного чистого чата

Скопировать целиком в новый пустой чат проекта Beardnhorde. Не использовать Branch in new chat для этого строгого round-trip, поскольку ветка переносит историю до выбранного ответа.

```text
Ты — независимый QA-инженер Beard ’n’ Horde. Это отдельный чистый чат для завершения CT-09 round-trip. Не используй историю предыдущей переписки, автосводку или пересказ; не проси пользователя повторить контекст.

До любых изменений выполни BOOTSTRAP строго по актуальным каноническим источникам:
1. Прочитай coordination/PROJECT_RULES.md, coordination/ROLES.md, coordination/CONTINUITY_PROTOCOL.md, coordination/CONTINUITY_ACCEPTANCE_TEST.md, coordination/RESOURCE_INDEX.md, coordination/TASKS.md и coordination/DEV_LOG.md.
2. Прочитай qa/QA_RULES.md, qa/TEST_PLAN.md, qa/REGRESSION.md, qa/README.md, qa/QA_STATE.md и последний QA report, указанный в STATE.
3. Получи свежий GitHub main HEAD и отдельно игровой SHA; сравни их с QA_STATE и записями TASKS/DEV_LOG. Не считай записанный SHA актуальным без проверки.
4. Открой существующие QA-артефакты по RESOURCE_INDEX/Drive IDs; не загружай повторно и не создавай дубликаты.
5. Восстанови роль и единственный разрешённый путь записи (только qa/), активную QA-задачу CT-09 в рамках ADM-013, последнюю завершённую точку, текущие риски, блокер, непроверенные пункты и следующий конкретный шаг.
6. Явно сообщи, что ADM-013 остаётся OPEN и что clean-chat round-trip был pending до этой сессии. Не закрывай ADM-013.
7. Ничего не изменяй и не запускай игровые тесты. Сначала выдай read-only результат восстановления и перечисли все расхождения/недоступные источники.

Не используй summary старого чата как источник истины. Не выдумывай факты, SHA, результаты или доступность файлов.
```

**Условие завершения CT-09 QA-role:** новая чистая сессия без пересказа правильно восстанавливает роль, HEAD/game SHA, активную задачу, историю checkpoint, Drive-артефакты, ограничения и следующий шаг. До такой проверки статус остаётся PARTIAL.

## 15. Финальная сверка источников и закрытие QA-RELEASE-001 чата (04.12.2026)

**Scope:** проверка полноты и актуальности записей именно по QA-RELEASE-001 и ARC-QA-RELEASE-001-QA-001; не закрытие ADM-013 и не новый игровой QA verdict.

- Актуальный GitHub main до этого checkpoint: `1efc94a1fa2ccb56fc7025fb9e8dd97c87fbed58`; compare от игрового SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`: 101 ahead / 0 behind, 23 изменённых пути только в coordination/, plans/DEVELOPER_STATE.md и qa/; игровых файлов в diff нет.
- QA technical report QA-RELEASE-001-002 и archive-only report QA-RELEASE-001-003 доступны в GitHub; qa/README.md индексирует оба отчёта. В этой сверке README обновлён, чтобы отражать последующее решение координатора ARCHIVE PASS, а не историческое PENDING из момента публикации отчёта.
- QA_STATE.md отражает текущий игровой SHA, QA verdict и ARC ARCHIVE PASS. ADM-013 / CT-09 QA-role validation остаётся PARTIAL / OPEN, clean-chat round-trip BLOCKED / NOT RUN; этот статус не блокирует закрытие завершённого QA-RELEASE-001 workstream и не должен объявляться PASS.
- Google Drive canonical objects: Evidence ZIP ID `1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv`; historical Runner Kit v4 ID `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ`; corrected ARCHIVE-FIX-01 ID `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5`; manifest revision 02 ID `1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK`. Metadata, size, SHA-256 and parent IDs согласованы с RESOURCE_INDEX и coordinator readback. Manifest rev02 намеренно остаётся снимком QA READY / coordinator PENDING на момент подготовки; окончательный статус coordinator validation PASS зафиксирован в текущих GitHub coordination sources.
- Финальный административный статус: QA-RELEASE-001 = CLOSED / ACCEPTED — PASS WITH RISKS; ARC-QA-RELEASE-001-QA-001 = ARCHIVE PASS. Чат может быть закрыт для данного workstream; новые действия по QA-RELEASE-001 не ожидаются.
- Не закрыты и не входят в этот chat-close decision: QA-003 / DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a, C8.1b, ADM-013 / CT-09, а также отдельный ARC-C8.1A-QA-001 со статусом PARTIAL.



## 16. CT-09 — clean-chat round-trip и финальный QA-role checkpoint (04.12.2026)

**Scope:** завершение только QA-role части ADM-013 / DEC-014 / CT-09. Это административная проверка преемственности, не новый игровой QA verdict, не повторная приёмка C8.1a/QA-RELEASE-001 и не закрытие ADM-013.  
**QA-role verdict:** **PASS WITH RISKS**. Все обязательные критерии QA-role CT-09 выполнены; остаточный риск — неполная историческая фиксация прежнего платформенного инцидента.  
**ADM-013:** **OPEN**. Разработчик ещё должен опубликовать собственный CT-09 checkpoint в plans/DEVELOPER_STATE.md; координатор завершает финальную межролевую проверку.  
**Дата/время CHECKPOINT NOW / EMERGENCY HANDOFF:** 2026-12-04T18:06+03:00.  
**Роль / задача:** независимый QA / ADM-013 / DEC-014 / CT-09.  
**Текущий чат:** QA owner checkpoint; URL/ID чата в STATE не сохранён (NOT CAPTURED).

### 16.1. BOOTSTRAP, HEAD и канонические источники

- Репозиторий: Vskurilov/goblin-survivors, ветка main.
- **Текущий административный HEAD до этого STATE-коммита:** 9a578e24cb33b8dcf19d6c161bccd5b4acc0815f.
- **Игровой SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de. Проверен отдельно по GitHub; compare game SHA → current main: 113 ahead / 0 behind.
- В 24 изменённых путях между игровым SHA и текущим main присутствуют только административные/QA файлы в coordination/, plans/DEVELOPER_STATE.md и qa/; игровых исходников, сцен, ресурсов или DLL в diff нет.
- **HEAD clean-chat round-trip:** cdeff7458b2acab59b356f5f3115d5db8b3d31d5; **game SHA на момент round-trip:** bbe494e7ba127b560aba87d233551e53f1ab78de. В отчёте той сессии compare был 103 ahead / 0 behind, 23 изменённых пути только в административных/QA/STATE областях. Compare от round-trip HEAD до текущего HEAD: 10 ahead / 0 behind; изменены только coordination/ и plans/DEVELOPER_STATE.md. QA_STATE и игровой код после round-trip не менялись до текущего checkpoint.
- TASKS/DEV_LOG/COORDINATOR_STATE фиксируют HEAD 792ca475e887cf2b5579316a7b78d6ecdd34156d как базу предыдущего coordinator checkpoint. Текущий main опережает его на 7 административных коммитов; compare показывает изменения только в coordination paths. Это временная разница checkpoint, не конфликт игрового SHA.
- Прочитаны актуальные источники main и их blob SHA:
  - PROJECT_RULES v1.7 — a67bcb4b4ad89cf996cbd990aab55c9ba087f9d9;
  - ROLES v1.6 — 92b44f20ef92d153aaa306bbc987d258fc38224b;
  - CONTINUITY_PROTOCOL v1.3 — 5fd1dde00f6e72dbd9a1e64d322831457cde0d16;
  - CONTINUITY_ACCEPTANCE_TEST v1.2 — c38faae21b6d7ff09e5a2f7d822a7a1f52e4fb2c;
  - RESOURCE_INDEX v1.7 — 0be4939fb1028cb5296c88e173f742aaad58be68;
  - TASKS v2.9 — 29d1fe78b7280924fe1aecc25099fcc1c5636728;
  - DEV_LOG — b50549c5763246548000a3a98b2b8a3cd5313045;
  - PROJECT_ENTRYPOINT v1.1 — 32d665783d76cc9fc64e0d1f9a5cbc66713742a3;
  - QA_RULES — 20db90f6d8b74fcb95c45a60728186b1cd6818d2;
  - TEST_PLAN — 04c7716c491d2db3e792899f7eb07582edddb366;
  - REGRESSION — a3cbd89518df10605ec261edf5bdeab4041ac2c9;
  - qa/README — 69cf23d998af6f4377f1edc29b3f4855d907b384;
  - QA_STATE before this update — b572ae119a7ec8d16c2c26814feff8cf5a32fb14;
  - latest QA report QA-RELEASE-001-003 — 9a3bf51df831807c2fd017445d7f390adf3bf3d2.
- Последний QA report по прежнему STATE — QA-RELEASE-001-003, archive-only PASS. Он не является отчётом о новом игровом тесте и не заменяет этот административный checkpoint.
- TASKS указывает ADM-013 OPEN: координаторский recovery подтверждён, developer formal owner checkpoint остаётся pending, QA clean-chat report ранее был PASS, но QA_STATE ещё требовал owner update. Этот раздел выполняет требуемый QA owner update.

### 16.2. Результат clean-chat round-trip

**Результат: PASS.** Тест уже был выполнен в отдельном пустом QA-чате; повторное открытие третьего чата и повтор теста не требуются.

- Стартовое сообщение требовало не использовать историю предыдущей переписки, автосводку или пересказ и выполнять BOOTSTRAP только по GitHub main/RESOURCE_INDEX/Drive.
- Отдельная сессия восстановила роль независимого QA, разрешённый путь записи только qa/, активную задачу CT-09 в рамках ADM-013, последний checkpoint, риски, блокеры и следующий шаг.
- В той сессии отдельно проверены административный HEAD cdeff7458b2acab59b356f5f3115d5db8b3d31d5 и игровой SHA bbe494e7ba127b560aba87d233551e53f1ab78de.
- Сессия прочитала обязательные coordination/QA документы, последний QA report и открыла зарегистрированные Drive resources; перечислила расхождения и ограничения.
- Игровые тесты, сборки и изменения не выполнялись. Тот clean-chat report был read-only; публикация текущего owner STATE выполняется отдельно этим checkpoint.
- Независимое подтверждение в актуальном DEV_LOG §16.4: координатор записал, что отдельный clean-chat QA report сообщил PASS и что только QA owner может обновить qa/QA_STATE.md.

### 16.3. CHECKPOINT NOW

| Поле | Результат |
|---|---|
| Роль / задача | Independent QA / ADM-013 / CT-09 |
| Дата/время | 2026-12-04T18:06+03:00 |
| Main HEAD до STATE-коммита | 9a578e24cb33b8dcf19d6c161bccd5b4acc0815f |
| Game SHA | bbe494e7ba127b560aba87d233551e53f1ab78de |
| Собственный STATE | qa/QA_STATE.md; предыдущий blob b572ae119a7ec8d16c2c26814feff8cf5a32fb14 |
| Разрешённый write path | Только qa/ |
| Локальный checkout / git status | Не использовался; git status --short, локальный diff и dirty tree NOT INSPECTED |
| Файлы текущего изменения | Только qa/QA_STATE.md |
| Игровые тесты / Godot / build / native rebuild / performance | NOT RUN |
| Новые уникальные raw QA-артефакты | NO NEW QA ARCHIVE ARTIFACTS |
| Итог CHECKPOINT NOW | PASS после публикации и GitHub readback этого commit |

Никаких изменений в coordination/, plans/, QA reports, игровом коде, DLL, сценах, других STATE или Drive не выполнялось.

### 16.4. EMERGENCY HANDOFF

**Итог:** **PASS (procedural)**; исторические incident fields имеют статус NOT CAPTURED и сохранены как риск, не как новый провал round-trip.

- Причина checkpoint: явное поручение завершить QA-role CT-09 и опубликовать owner STATE; применение DEC-014 Context Guard перед передачей результата координатору.
- Исторический инцидент известен только по упоминанию руководителем «ошибка размера переписки». Дословный текст системного уведомления — NOT CAPTURED.
- Screenshot, URL/ID исходного чата, точное время старого инцидента, модель, браузер/приложение и версия, ОС, доступность Branch in new chat, результат короткого сообщения в отдельном чате, проверка OpenAI Status/приватного окна/другого браузера, HAR/console errors и обращение в Support — NOT CAPTURED. Не восстанавливать эти сведения по памяти.
- Причина старого сбоя остаётся LIKELY CONVERSATION-LENGTH LIMIT / NOT CONFIRMED. В текущем checkpoint новый платформенный сбой не воспроизводился; старый чат искусственно не переполнялся.
- Точный остаток context window, скрытый счётчик и фоновое предупреждение недоступны. CHECKPOINT ADVISED — эвристика только в активном ответе; проценты, фиксированный лимит сообщений и гарантированное предупреждение не заявляются.
- При новом сообщении о максимальной длине: не продолжать заблокированный чат; открыть новый пустой чат и выполнить BOOTSTRAP по текущему GitHub main, RESOURCE_INDEX и собственному STATE. Branch переносит только историю до выбранного ответа; более поздние сообщения сверять отдельно.
- Локальная рабочая копия отсутствует в проверяемой среде; не утверждать, что локальный checkout чистый.
- Полномочия: QA пишет только в qa/; не меняет coordination/, plans/, игровой код, DLL, Drive sharing/ownership/retention или STATE других ролей.

### 16.5. QA-артефакты и Drive readback

**Результат:** зарегистрированные ресурсы доступны через подключённый Google Drive; metadata/size/MIME/SHA/parent согласованы с RESOURCE_INDEX и manifest. Манифесты повторно открыты. В предыдущем отдельном clean-chat QA checkpoint raw bytes Evidence ZIP и Runner Kit v4 были скачаны и их SHA-256 независимо вычислены; в текущей сессии binary ZIP повторно не скачивались и не хешировались, использован read-only metadata readback.

| Артефакт | Drive ID | MIME / размер | SHA-256 | Canonical parent |
|---|---|---:|---|---|
| QA Evidence ZIP | 1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv | application/zip / 16,884,311 B | d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844 | 02_QA/Traces/QA-RELEASE-001 |
| Original Runner Kit v4 (historical) | 15axVmUp2KhcApCLjPOGIiAmTVatECwAQ | application/zip / 4,619,575 B | 8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec | 02_QA/Reports/QA-RELEASE-001 |
| Manifest revision 02 | 1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK | text/markdown / 8,706 B | f7a8b3d6743817c88fd08865b15f51310fe02f9f21f0912a2561300f3ee20d35 | 02_QA/Reports/QA-RELEASE-001 |
| Manifest revision 01 | 1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq | text/markdown / 7,763 B | ded2b8674e68f7d40e9d3e9c1318edd6b1742bcf064ce560cd642f6b378e22b3 | 02_QA/Reports/QA-RELEASE-001 |
| C8.1a manifest | 1DmCXNSeO4373RtLHdDSSSUSulVuFAzRG | text/markdown / 15,080 B | d20043633ba083ba43b33ea90ff47de34241528880a6be6fdb1a7f619269069d | 02_QA/Reports/C8.1a |

- Current Drive metadata readback: PASS for all five registered IDs. Folder listing confirms Evidence ZIP in Traces/QA-RELEASE-001, Runner Kit v4 and both release manifests in Reports/QA-RELEASE-001; the 02_QA root contains the registered category folders.
- Manifest revision 02, revision 01 and C8.1a manifest content were fetched and opened. The C8.1a manifest records 10 existing QA evidence files (6 CSV + 4 ZIP); their previous archive verification remains documented in the manifest and §14.4. Current checkpoint did not re-download those ten raw files.
- Developer-owned corrected Runner Kit ARCHIVE-FIX-01 (Drive ID 1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5, SHA-256 319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f) remains in 03_DEVELOPMENT/Handoffs. It is referenced as developer-owned and is not counted as a QA-owned artifact or copied into 02_QA.
- No uploads, overwrites, moves, permission changes or duplicate creation occurred.
- **New unique raw QA artifacts: NO NEW QA ARCHIVE ARTIFACTS.** QA_STATE is committed in GitHub and is not duplicated to Drive.

### 16.6. Открытые риски и непроверенные пункты

- **Неблокирующий риск CT-09:** точный текст старого платформенного уведомления, screenshot, URL/ID и incident timestamp не сохранились. Это ограничивает ретроспективный анализ причины сбоя, но не отменяет фактически выполненный clean-chat round-trip.
- Точный context meter и фоновое предупреждение недоступны по дизайну платформы; никаких процентов или гарантий не заявляется.
- Локальный git status / dirty working tree не проверялся, поскольку локальный проектный checkout не использовался.
- Отдельные игровые долги не закрываются этим административным checkpoint: DEBT-QA-003 / strict parity FAIL accepted debt; QA-NATIVE-001 C++ mutation/rebuild NOT RUN; QA-LIFECYCLE-001 per-target gem/drop и callback/reentrancy неполны; PERF-C8.1a повтор RAMP 2000/3000 открыт; QA-C8.1b-FINAL ждёт отдельный точный кандидат и handoff.
- ARC-C8.1A-QA-001 остаётся PARTIAL по исторически недоступным baseline raw CSV и reproducibility kit/scripts. ARC-QA-RELEASE-001-QA-001 остаётся ARCHIVE PASS. Это разные пакеты.
- Никакие игровые тесты, сборки и performance measurements в CT-09 не запускались и не требовались.

### 16.7. Следующий шаг и ownership

1. **QA:** собственный CT-09 round-trip и STATE checkpoint опубликованы в пределах qa/. Дополнительные QA raw artifacts не создавались.
2. **Разработчик:** самостоятельно зафиксировать CT-09 round-trip, CHECKPOINT NOW и EMERGENCY HANDOFF только в plans/DEVELOPER_STATE.md; формальный owner checkpoint ещё ожидается в TASKS/DEV_LOG на момент этого QA checkpoint.
3. **Координатор:** проверить этот STATE commit/diff/readback, затем проверить developer STATE commit/diff/readback, ссылки, HEAD/game SHA и полномочия всех ролей. Только координатор после полной проверки может вынести ADM-013 на закрытие.
4. **ADM-013 остаётся OPEN.** Этот QA checkpoint не закрывает межролевую задачу.

### 16.8. Bootstrap для последующего QA-чата

Если потребуется новая QA-сессия, начать с coordination/PROJECT_ENTRYPOINT.md, затем прочитать актуальные PROJECT_RULES, ROLES, CONTINUITY_PROTOCOL, CONTINUITY_ACCEPTANCE_TEST, RESOURCE_INDEX, TASKS, DEV_LOG, QA_RULES, TEST_PLAN, REGRESSION, qa/README, qa/QA_STATE и профильный QA report. Повторно получить свежий main HEAD и отдельно игровой SHA; проверить IDs из RESOURCE_INDEX. Следующий игровой QA gate — отдельный handoff/candidate/evidence C8.1b; не начинать аудит до получения точного набора. Не запускать игровые тесты в рамках ADM-013.



## 17. DEV-C8.1b — evidence QA checkpoint (05.12.2026)

- **Scope:** независимая проверка последнего evidence-архива пяти­минутного Windows high-density endurance run.
- **Game/base SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`.
- **Evidence:** `C8.1b-draft02-evidence.zip`, путь на машине разработчика `E:\\godot\\QA-Results\\C8.1b\\20261205-111338-747\\C8.1b-draft02-evidence.zip`.
- **Evidence SHA-256:** `941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20`.
- **Archive integrity:** ZIP CRC PASS; внутренний `SHA256SUMS.txt` PASS.
- **Runtime coverage:** 4 профиля, 30 окон по 10 секунд, 5 минут измерения, exact 1000 alive, zero target violations, 100% target hold.
- **Supporting checks:** base/candidate import PASS, parse PASS, reference byte-exact PASS, offline checks PASS, runtime processes exit code 0, no runtime error markers found.
- **Verdict:** **PASS WITH RISKS**. QA evidence-check закрыт в указанной области.
- **Ограничения verdict:** архив не является доказательством Release runtime, отдельной natural-spawner endurance и performance certification. Runner metadata содержит устаревшую маркировку one-minute revision. Эти ограничения не отменяют закрытие данного evidence-check.
- **Authority boundary:** запись не принимает milestone вместо руководителя и не изменяет `coordination/`, developer STATE или игровой код.
- **Следующий владелец:** координатор регистрирует этот QA-результат в `coordination/TASKS.md`, `coordination/RESOURCE_INDEX.md` и `coordination/DEV_LOG.md`, если это требуется текущим workflow.



## 18. DEV-C8.1b — повторный независимый аудит RES-014 и handoff (05.12.2026)

### 18.1. Идентификация

- **Scope:** повторная независимая проверка пяти­минутного Draft-02.4h High-Density Endurance evidence RES-014 и уточнение окружения в QA-C8.1b-EVIDENCE-001.
- **Administrative HEAD at review start:** 6de5875dd8983fe1747aada9657849ed86882aac.
- **Game/base SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de.
- **Candidate source SHA-256:** 1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72.
- **Patch SHA-256:** 67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0; only target scripts/debug/stress_test.gd; not integrated.
- **QA report:** [QA-C8.1b-EVIDENCE-002](reports/C8.1/QA-C8.1b-EVIDENCE-002.md), report commit 5497a1940c79599876523d93cabd6891354aa4df.
- **QA-owned documentation:** qa/README.md updated in commit 849534b1039978dbbb375c3243f8466d70a56f87; this STATE is the subsequent QA-owned checkpoint. No files outside qa/ were changed by QA.

### 18.2. Независимая проверка RES-014

- Drive file ID 1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f; 403,926 bytes; SHA-256 941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20. Raw Drive bytes were fetched and SHA matched.
- ZIP CRC: PASS, 64 entries. Internal SHA256SUMS: 63/63 PASS.
- Source inventory: 255 Base / 255 Candidate paths; only changed path scripts/debug/stress_test.gd. Candidate source hash and patch hash match the recorded values. Reference check PASS_BYTE_EXACT.
- Base/candidate import and parse: 4 process records, exit code 0, timeout=false. Four High-Density runtime processes: exit code 0, timeout=false; four Godot logs contain C8.1b STRESS_RESULT status=PASS rows=30; no runtime error markers found.
- All four CSVs have 30 complete rows. Historical Native, Historical GDScript and Current Native each have 18,000 ticks/samples; Current GDScript has 18,007 (23 × 600 + 7 × 601). All rows have exact alive min/max/avg=1000, alive_samples=window_ticks, zero target violations, 100% hold, 60 TPS, config_changed=0 and window_complete=1.
- report.json top-level status PASS_HIGH_DENSITY_ENDURANCE_ONLY; high_density_endurance PASS, 5 minutes, 30 rows/profile. same_backend, strict_cross_backend and known_baseline_exact are NOT_RUN.
- Offline suites independently rerun from the RES-013 kit in the QA audit environment: selftest 12/12, extended 10/10, analysis 6/6, interactive 16/16, runner contract 26/26; total 70/70 PASS. QA did not rerun Godot or PowerShell.
- Correct environment: Windows 11 build 22631, Godot 4.6.3.stable.steam.7d41c59c4, DEBUG editor, Intel i5-9400F, NVIDIA RTX 4060. Earlier QA-C8.1b-EVIDENCE-001 Windows 10 description is corrected by report 002.

### 18.3. Verdict and boundaries

**QA-C8.1b-EVIDENCE-002: PASS WITH RISKS — CLOSED for RES-014 only.** The five-minute DEBUG High-Density Endurance evidence is independently verified. This is not a full C8.1b QA verdict, not Release or Performance certification, not natural-spawner endurance, not code integration and not owner acceptance.

Full QA-C8.1b-FINAL remains **PARTIAL / PENDING / BLOCKED**:
- Draft-02.4h embedded HANDOFF-DRAFT-02-4H-RU.md and manifest still say Windows runtime NOT RUN / smoke required; Developer STATE §§30–31 and RES-014 show the five-minute run was completed. Developer must refresh the stale handoff/manifest.
- Draft-02.4e Runner Kit exists, but its embedded verification says Extended/Full/Endurance/Performance runtime NOT RUN. Exact Draft-02.4e Extended/Full raw run archives were not present in the canonical Handoffs listing.
- Draft-02.4c Performance archive RES-009 has candidate source SHA eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048, not the current 2.4h candidate SHA 1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72; its status is MEASURED_NOT_A_PERFORMANCE_VERDICT. It cannot certify current-candidate Performance.
- report.json same_backend, strict_cross_backend and known_baseline_exact remain NOT_RUN; Release runtime and natural-spawner endurance are not covered. Draft-02.4e Full FAIL_STRICT / DEBT-QA-003 remains a known open debt and must not be weakened or relabeled PASS.
- TASKS requires Performance evidence or an explicit owner decision to treat Performance as a separate gate. QA has not made that decision.

### 18.4. Передача и ownership

1. **QA:** report 002, README index and this QA_STATE checkpoint are published only under qa/. No new raw QA archive was created or uploaded.
2. **Coordinator:** register report 002 in coordination/TASKS.md, RESOURCE_INDEX.md, DEV_LOG.md and PROJECT_ENTRYPOINT.md; update RES-015/QA-C8.1b-EVIDENCE-001 environment note to Windows 11 build 22631 and link this correction.
3. **Developer:** refresh the embedded Draft-02.4h handoff/manifest and provide exact Draft-02.4e Extended/Full raw evidence if available.
4. **Project owner:** explicitly decide whether dedicated Performance remains a C8.1b QA criterion or a separate post-QA gate. Only the owner accepts/integrates the milestone.

QA did not change game code, coordination/, plans/DEVELOPER_STATE.md, Drive sharing/ownership/retention or other roles' STATE.

## 19. QA-C8.1b-RUNNER-AUDIT-001 — углублённый аудит (05.12.2026)

- Report: [QA-C8.1b-RUNNER-AUDIT-001](reports/C8.1/QA-C8.1b-RUNNER-AUDIT-001.md), commit `b9d0fe484bbd0abfe4af1db33e70903d7342cf43`, report blob `ba28932f3f95c94757090df0b5a0beeac1a88ec6` matches local file. Index commit `b978419c81b636c6a8367b200c4d597efb60dfe5`.
- Administrative HEAD at audit start `acaec3e3e04b9c9787942784a1ce0e898de061a1`; game/base `bbe494e7ba127b560aba87d233551e53f1ab78de`; exact uploaded Draft-02.4h kit SHA-256 `8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0`; candidate source SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`; patch SHA-256 `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`.
- **Audit complete / FAIL for Runner as sole automated gate.** Stock Python 70/70; independent counterexamples 18/18 reproduced (proposed P1=9, P2=8, P3=1); nine additional static observations. R05 is producer arithmetic mismatch and real Python validator rejection, not executed Godot failure. No game code changed. Godot/PowerShell execution NOT RUN in audit environment. Full report provides exact source locations and repair/regression proposals.
- Evidence: RES-014 scoped PASS WITH RISKS remains. New exact Draft-02.4h Extended run 20261205-163827-409 and Full run 20261205-164414-288 independently inspected, CRC/internal hashes/46 positive CSV runs/8 expected setup failures/6 lifecycle cases/12 Full traces. AB/DC byte identical; Full FAIL_STRICT remains known historical DEBT-QA-003. Developer §32 is current runtime supplement to historical kit handoff. No new runtime run, no current-candidate Performance/Release/natural-spawner certification. FINAL summary archive not separately downloaded. Full C8.1b-FINAL remains PARTIAL/PENDING/BLOCKED; owner approval of replacement evidence and scope decisions not implied.
- Reproduction archive: [QA-C8.1b-RUNNER-AUDIT-001-repro.zip](https://drive.google.com/file/d/1q1i_Z6Vb-_PkWwzUxCLaNzNlTwwYRB-U/view?usp=drivesdk), Drive ID `1q1i_Z6Vb-_PkWwzUxCLaNzNlTwwYRB-U`, parent `1zPmJN5fIhotya3ALGVcF9QSi8nmH2vBj` (02_QA/Reports/C8.1b), 38,067 bytes, SHA-256 `cb77fe33927ab6c75f87aee3c71c8038f0ecef5964d37a1ba0b645f5c2d9d4fb`. Local ZIP CRC PASS, 10/10 manifest hashes PASS; Drive metadata size/SHA/parent match. Includes report, reproduction scripts, outputs, stock-test logs, checksum manifest; no developer raw archives duplicated. No sharing/ownership change.
- Coordinator handoff: register report and QA archive in canonical records, classify proposed local findings R01–R18/S01–S09, reconcile Developer §32 fresh exact candidate evidence with historical missing 2.4e. Agree repair scope (external Runner first; R05 producer change separately), required regression gates and owner Performance/Release decisions. Preserve prior evidence scoped verdict, known parity debt and owner-only acceptance. QA does not edit coordination/, developer STATE or game code. No independent new milestone acceptance.


## 20. QA-C8.1b-RH-A-001 — независимый аудит RH-A (06.12.2026)

- **Verdict: FAIL / RH-A OPEN**, mandatory Runner hardening criteria not met. [Report](reports/C8.1/QA-C8.1b-RH-A-001.md), commit `62e9f0655a7a44f2f79e80376f4d16867d2ef439`. Main bootstrap `a2c50e9af56b0ef8db65f8395f1a4adfc74cbc07`; game base `bbe494e7ba127b560aba87d233551e53f1ab78de`. Candidate external Runner DRAFT-02.4i-RUNNER-HARDENING-ROUNDING-FIX-REVISION-FIX ZIP SHA256 `e6bdd51bb6ef849c3f41620404c397c6aa733eb41c555a38c588f358798ce3f9`.
- Integrity: eight child ZIPs match handoff SHA/size, CRC; four kits 65/65 internal sums, latest manifest 64/64; Extended 064454 exact rounding-fix despite stale label, Full 065916 exact revision-fix. Patch/source/probes/frozen traces byte-identical to canonical RES-013; reverse/apply exact, recorded source inventories 255/255 only debug stress target. No game code changes.
- Independent offline 75/75 PASS; prior QA reproduction 18/18 on stock, 2/18 on latest (R05 deferred, R10 remains). Additional negative tests demonstrate partial fixes R04/R08/R09/R11/R12/R13/R14/R15/R16/R18 and residual static gaps R02/R17, S05–S09. S09 synthetic full executable E2E NOT RUN/not implemented. See per-ID matrix in report. No exhaustive per-ID fault injection claim.
- Fresh Extended 064454 and Full 065916 independently replayed, 23 positive CSV runs/94 rows each, 4 expected negative setup exits each; Full lifecycle 6 cases; AB/DC PASS, AD/BC FAIL, all 6 frozen controls exact; observed mismatch entirely historical DEBT-QA-003 in tested scenarios. Full stays FAIL_STRICT. Legacy RES-014 and 2.4h Extended/Full from exact raw Drive bytes replayed with new validators, historic verdicts preserved. 2.4e exact archives unavailable; no replay claim. Prior RES-014 scoped PASS WITH RISKS unchanged. No fresh Windows/Godot execution; Release/Performance NOT RUN; overall QA-C8.1b-FINAL PARTIAL/PENDING/BLOCKED.
- Independent archive [QA-C8.1b-RH-A-001-repro.zip](https://drive.google.com/file/d/10qyqwr2yRmv4zrwiHj2dnCqhpCsCX_JB/view), ID 10qyqwr2yRmv4zrwiHj2dnCqhpCsCX_JB, parent 1zPmJN5fIhotya3ALGVcF9QSi8nmH2vBj, 16854 bytes, SHA256 `3e6fbdcec5558cf010f00f0558b71b6d28d87a39ef66ed56abe01a8ba8d59560`, CRC PASS, 15 payload hashes, Drive metadata readback exact. Developer kit/evidence ownership unchanged; new Developer package not registered by QA.
- Next: Developer targeted residual RH-A fixes and synthetic E2E, new versioned kit, repeat independent offline audit; owner-machine repeats not requested now, only targeted smoke if orchestration changes. RH-B R05 separate and not closed; Performance not reliable until compatibility/profile gates hardened. Coordinator registers report/archive/residual findings; owner decides acceptance and separate Performance gate; no integration by QA.

## 21. QA-C8.1b-RH-A-002 — независимый follow-up RH-A (07.12.2026)

- **Report:** [QA-C8.1b-RH-A-002](reports/C8.1/QA-C8.1b-RH-A-002.md), report commit `e3118975c9c3aa124b4c12bd11d0cadc16c2724c`, report blob `eafe045a1aca49ad1b26db9d516695a315266131`. README index commit `a83380b3538b78e434c9efa23481b2ea0b7e4942`, README blob `ccaee0b35163496a2db59621442164dc19a250ad`.
- **Bootstrap:** administrative HEAD at audit start `ca3bbbe265da5aab67aad1ef0ebc2d4888dc459c`; game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`. Git compare base → start HEAD: 252 ahead / 0 behind; only coordination/plans/qa administrative paths changed.
- **Exact candidate:** Runner `DRAFT-02.4x-RH-A-S09-RESTORE-E2E`, ZIP SHA-256 `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf`; S07 verifier SHA-256 `46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b`; game patch remains unintegrated and targets only `scripts/debug/stress_test.gd`.
- **Verdict: BLOCKED / RH-A OPEN.** S09.1–S09.5 synthetic E2E PASS; 17/17 restore sequences, 51 child launches, 654 inventory hash records. Linux and owner Windows offline launcher evidence each report 21/21 modules and 185/185 tests PASS; S07 548 hashes PASS. No Godot Runtime, Performance, Release, integration or owner acceptance is claimed.
- **Evidence integrity:** transfer ZIP 8,890,594 B / SHA-256 `ba4786f3d153c3d6b4f08b8a18e13ab41a7684b59868663c5f568ef6f35dc7c2` / 24/24 manifest; Developer evidence 8,433,793 B / `67c90f036f755aed153b0fe7b91824cef9f6b20cffa7ae84a6359cae1c5fbb45` / 1,405/1,405; Windows diagnostic 1,193,104 B / `ce46c0187e70c38f505ff4b03e69fad2fc5691307537c00f3608f828dff58c97` / 962/962; QA-run archive 1,436,904 B / `801023ef48149d09bd2eb058c664c1e5a3d7024efa246ef32ce32b1399e501ae` / 1,140/1,140. All ZIP CRC checks PASS.
- **Legacy replay:** Extended 74 benchmark + 20 interactive windows PASS in its scoped status; historical Performance identity failure remains BLOCKED; 12-window Performance archive remains MEASURED_NOT_A_PERFORMANCE_VERDICT; Full FAIL_STRICT / DEBT-QA-003 unchanged.
- **R matrix:** R01–R13 and R16–R18 PASS by current targeted regression/source checks; R05 deferred to RH-B; R14/R15 PARTIAL. **S matrix:** S01/S02 documented PASS; S06/S07 offline PASS; S03/S04/S05/S08 PARTIAL; S09 PARTIAL because S09.6 controlled Godot Runtime positive/negative/restored probe is NOT RUN. S09.6 is required by Developer STATE §33; no owner-approved defer is recorded.
- **Residuals / handoff:** Developer must provide the exact current PowerShell/Godot S09.6 command and run positive → controlled negative → restored; resolve or explicitly defer R14/R15 with Performance gate blocked. Owner must decide whether Performance remains in C8.1b acceptance or becomes a separate post-QA gate. TASKS has no dedicated RH-A-002 entry; coordinator must register this report and residuals. QA did not edit TASKS/RESOURCE_INDEX/DEV_LOG/Developer STATE.
- **Archive registration:** new raw QA/transfer archives were verified from current handoff attachments; canonical Drive registration/readback was NOT performed. Exact 02.4w predecessor bytes were not included in the transfer bundle; predecessor apply/reverse-check remains Developer-reported, not independently repeated by QA.
- QA modified only `qa/QA_STATE.md`, `qa/README.md`, and the new QA report. Historical RH-A-001 FAIL remains attached to Runner 02.4i; this follow-up assesses 02.4x only.

## 22. RH-A closeout clarification — 07.12.2026

**Текущий verdict не изменён: QA-C8.1b-RH-A-002 = BLOCKED / RH-A OPEN.** Это уточнение переводит вывод отчёта в конкретный closeout checklist; новые тесты в этом checkpoint не запускались.

### Обязательные условия повторной оценки RH-A

1. **S09.6:** Developer предоставляет точную актуальную PowerShell/Godot-команду; выполнить на exact game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de` и Runner `DRAFT-02.4x-RH-A-S09-RESTORE-E2E` реальный controlled positive → negative → restored probe. QA проверяет фактические runtime evidence. До этого S09.6 = NOT RUN.
2. **R14:** producer-backed per-metric sample counts/denominators + regression либо явный owner-approved defer; при defer соответствующий Performance gate остаётся disabled/BLOCKED.
3. **R15:** определить проверяемую границу trace contract без восстановления binary digest из lossy text и без ослабления byte-exact strict comparisons; либо явный owner-approved defer с соответствующим gate disabled/BLOCKED.
4. После получения evidence QA повторяет только затронутые проверки. Не требовать повторных 185/185, RES-014 five-minute Endurance или Full replay без изменения соответствующего пути.

### Явно сохраняемые границы

- R01–R13 и R16–R18 остаются PASS только в объёме targeted/source checks отчёта; R05 — отдельный RH-B, не считать закрытым.
- S03/S04/S05/S08 остаются PARTIAL с ограничениями из QA-C8.1b-RH-A-002 §6/§9. Они не повышаются до runtime PASS; дополнительные live/Performance проверки нужны только для соответствующих включённых gates.
- Performance, Release, natural-spawner endurance, integration, owner acceptance и полный QA-C8.1b-FINAL не закрыты этим RH-A follow-up. Full FAIL_STRICT / DEBT-QA-003 сохраняется.

### Разделение ответственности

- **Developer:** exact S09.6 command/evidence и техническое решение по R14/R15 в согласованных границах.
- **Owner:** явное решение о defer R14/R15 и о размещении Performance gate.
- **QA:** независимая проверка новых доказательств и обновление только `qa/`.
- **Coordinator:** регистрация RH-A-002 и residuals в TASKS/RESOURCE_INDEX/DEV_LOG/PROJECT_ENTRYPOINT.

Подробная формулировка критериев и границ: [QA-C8.1b-RH-A-002 §9](reports/C8.1/QA-C8.1b-RH-A-002.md#9-уточнение-критериев-закрытия-rh-a-07122026). Координаторские документы QA не изменял.

