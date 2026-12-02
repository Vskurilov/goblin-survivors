# QA_STATE — рабочее состояние QA

**Статус:** CHECKPOINT ADM-011 — синхронизация после окончательной приёмки C8.1a.  
**Дата checkpoint:** 2026-12-02T23:23:00+03:00  
**Роль:** независимый QA  
**Владелец:** QA-инженер  
**Последний проверенный административный HEAD до STATE-коммита:** `dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1`  
**Последний QA-проверенный и текущий игровой SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**Blob QA_STATE до обновления:** `50bf780f7c672500200f0f4196a114cc51d2a267`

> Навигационный снимок, не новый QA-отчёт и не новый verdict. SHA этого STATE-коммита и результат readback передаются координатору после публикации.

## 1. Текущая позиция

- **ADM-011 (P2):** QA синхронизирует только `qa/QA_STATE.md` отдельным коммитом. В TASKS v1.7 общая задача OPEN до синхронизации STATE разработчика и проверки координатором. QA не закрывает ADM-011 в реестре.
- **Последняя завершённая игровая контрольная точка:** C8.1a принят руководителем 02.12.2026 с **PASS WITH RISKS** на `bbe494e7ba127b560aba87d233551e53f1ab78de`; [DEC-010](../coordination/DEV_LOG.md), [TASKS v1.7](../coordination/TASKS.md).
- **Последний опубликованный отчёт:** [QA-C8.1a-FINAL](reports/C8.1/QA-C8.1a-FINAL.md), опубликован вместе с QA index коммитом [a32db8975df3b181dc5d59d36eb39c84db33a200](https://github.com/Vskurilov/goblin-survivors/commit/a32db8975df3b181dc5d59d36eb39c84db33a200). QA-C8.1a-FINAL, QA-DOC-C8.1a-FINAL, DEV-C8.1a и DEV-C8.1a-PUB закрыты. QA-C8.1AB завершена только в части C8.1a.
- **Git:** [compare игрового SHA → проверенный HEAD](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1): 56 коммитов вперёд, 0 назад; 16 изменённых путей только coordination/, ролевые STATE и QA-документация. Игровых файлов в результирующем diff нет.
- **ADM-010:** CLOSED; CT-01—CT-08 всех трёх ролей пройдены, включая round-trip и negative permission tests; [закрывающий коммит cf855cc4e0279bce879a257e65d5dc53f66e77b9](https://github.com/Vskurilov/goblin-survivors/commit/cf855cc4e0279bce879a257e65d5dc53f66e77b9), TASKS/DEV_LOG. Исторический QA checkpoint [e4cda00662078d2b9044647ca82ab5ecbae44790](https://github.com/Vskurilov/goblin-survivors/commit/e4cda00662078d2b9044647ca82ab5ecbae44790) сохраняет исходные результаты CT; повтор CT в ADM-011 не требовался.
- **Что изменилось:** прежний QA_STATE предшествовал финальному QA и решению руководителя. Устаревшие статусы заменены по TASKS v1.7, DEV_LOG, COORDINATOR_STATE и опубликованному отчёту. История сохранена в Git. C8.1b остаётся не оценённым и не принятым.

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

**Действие:** передать координатору опубликованный ADM-011 STATE-коммит, его diff и readback для общей сверки ADM-011. После административной передачи ближайшая предлагаемая отдельная проверка — QA-RELEASE-001 совместно с разработчиком; не запускать без доступного runtime и согласованной организации проверки. Это не изменение приоритетов TASKS.  
**Проверяемый SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`; при изменении main повторно разделить административный HEAD и игровой SHA.  
**Входные материалы:** для ADM-011 — STATE, commit/diff/readback; для отдельной QA-RELEASE-001 — опубликованная Release DLL, тестовый проект на точном SHA, Godot runtime, сценарии и логи.  
**Ожидаемый артефакт:** текущий STATE-коммит и отчёт координатору; для Release — отдельный QA-отчёт с уникальным ID, окружением, SHA и логами.  
**Критерий завершения:** QA-часть ADM-011 — единственный изменённый путь qa/QA_STATE.md, проверенный diff и readback; закрытие всей ADM-011 — координатором после синхронизации обеих ролей. QA-RELEASE-001 — подтверждённая native load и функциональный smoke/lifecycle в Release на точном SHA, отдельно от Debug. C8.1b требует самостоятельной приёмки.

## 8. Границы полномочий

- В ADM-011 разрешено изменить только `qa/QA_STATE.md`. QA-отчёты, TASKS, DEV_LOG, код, STATE других ролей и настройки репозитория не изменять.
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
| QA_STATE до обновления | Устаревшие статусы и исторические CT | `50bf780f7c672500200f0f4196a114cc51d2a267` |
| [Git compare](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1) | 56 ahead / 0 behind, 16 административных путей | `dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1` |

**Не переоткрыты:** оригинальные handoff/patch, DLL bytes, ZIP, raw CSV, traces и сцены; Drive не проверялся. Повторных игровых тестов и измерений нет. Доказательства прежних QA сохранены в опубликованном FINAL и историческом STATE, а не дублированы целиком здесь.
