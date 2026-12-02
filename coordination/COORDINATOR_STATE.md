# COORDINATOR_STATE — рабочее состояние координатора

**Дата checkpoint:** 2026-12-02T20:34:56Z (время коммита постановки QA-RELEASE-001).  
**Роль / владелец:** координатор.  
**Последний проверенный административный HEAD до STATE-коммита:** `6bd22320fb1dcf030dbb37894de04d04d4b5f812`.  
**Последний подтверждённый игровой SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`.  
**Blob STATE до обновления:** `0ff0e1715bbccbca84ee919b385d1f63ef66e88b`.  
**Разрешённый путь этого CHECKPOINT:** `coordination/COORDINATOR_STATE.md`.

> Навигационный снимок. GitHub main — источник фактического состояния; TASKS.md — канонический реестр; DEV_LOG.md — журнал решений. Исторические checkpoints, CT-01—CT-08 и предыдущие подробные записи доступны в [предыдущем STATE](https://github.com/Vskurilov/goblin-survivors/blob/dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1/coordination/COORDINATOR_STATE.md). SHA текущего STATE-коммита сообщается после публикации и readback.

## 1. Текущая позиция

- **Текущая задача: QA-RELEASE-001 — в работе, подготовка процедуры; runtime NOT RUN.** Руководитель согласовал переход 02.12.2026. TASKS v1.9, DEV_LOG, RESOURCE_INDEX обновлены [6bd2232](https://github.com/Vskurilov/goblin-survivors/commit/6bd22320fb1dcf030dbb37894de04d04d4b5f812). ADM-011 CLOSED / PASS; итог [502a7c8](https://github.com/Vskurilov/goblin-survivors/commit/502a7c8febdc5ac58f0334dbcca7f1207f626c26).
- **C8.1a принят руководителем 02.12.2026** с QA verdict PASS WITH RISKS на `bbe494e7ba127b560aba87d233551e53f1ab78de` (DEC-010). [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md) опубликован QA-коммитом [a32db89](https://github.com/Vskurilov/goblin-survivors/commit/a32db8975df3b181dc5d59d36eb39c84db33a200). QA-C8.1AB-002 относится только к историческому локальному кандидату на базе e832a45 + patch.
- QA-001/002 закрыты; QA-003 остаётся открытым принятым техническим долгом, strict parity активна и красная. C8.1b не оценён, не принят; DEV-C8.2 отложен.
- [Compare game → HEAD](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...6bd22320fb1dcf030dbb37894de04d04d4b5f812): 61 коммитов вперёд, 0 назад; 16 путей административных документов, ролевых STATE и QA-документации. Игровых файлов в результирующем diff нет.
- ADM-010 закрыта; CT-01—CT-08 всех ролей пройдены в предыдущих сессиях, см. [cf855cc](https://github.com/Vskurilov/goblin-survivors/commit/cf855cc4e0279bce879a257e65d5dc53f66e77b9). ADM-006 закрыта. В ADM-011 CT не повторялись.

## 2. Задачи и владельцы

| ID | Статус по TASKS v1.9 | Ответственный / условие |
|---|---|---|
| ADM-011 | CLOSED / PASS | Координатор; оба ролевых commit/diff/readback проверены, итог в DEV_LOG |
| DEV-C8.1a / DEV-C8.1a-PUB | CLOSED | Принятый функциональный объём C8.1a, 10 файлов, DLL идентифицированы QA |
| QA-C8.1a-FINAL / QA-DOC-C8.1a-FINAL | CLOSED | Отчёт и индекс опубликованы QA |
| QA-RELEASE-001 | В работе: подготовка процедуры согласована, runtime NOT RUN | Разработчик готовит воспроизводимую инструкцию; руководитель запускает локально; QA независимо проверяет. На точном SHA подтвердить хеш и фактическую загрузку Release DLL, native backend, smoke/lifecycle, логи |
| QA-NATIVE-001 | OPEN; C++ mutation/rebuild NOT RUN | Разработчик + QA; изолированная мутация, пересборка, ожидаемый FAIL и restored PASS |
| PERF-C8.1a | OPEN; separation +16,9% (+0,255 мс) при 3000 | Руководитель + разработчик, QA проверяет; RAMP 2000/3000, идентичные сцены, raw baseline CSV, хеши/diff сцен, mean/P99/max/separation |
| QA-LIFECYCLE-001 | OPEN; покрытие неполное | Разработчик + QA; per-target gem/drop: один на настоящую смерть при наличии ресурса, ноль на despawn; callback/reentrancy assertions |
| DEBT-QA-003 | OPEN, принятый долг | Разработчик + QA; отдельный согласованный handoff/срез, strict parity не ослаблять |
| DEV-C8.1b / QA-C8.1b-FINAL | Не оценён, не принят; QA не начиналась | Разработчик → QA → руководитель; отдельные handoff, архитектура, кандидат/patch, diff, DLL, тесты, verdict и приёмка |
| DOC-001 | Частично выполнена | Координатор + разработчик; корневая/экспортная README и технические документы требуют сверки; не переписывать историю |
| BACKUP-001 | Запланирован | Координатор + руководитель; после DOC-001, проверяемый полный бэкап перед геймплеем, SHA-256 и восстановление |
| DEV-C8.2 | Отложен | PERF-001 и явное решение руководителя |
| DESIGN-002 | Предложен; не готов к старту | После отдельной приёмки C8.1b; согласовать MVP, архитектуру и плейтест |
 
Другие открытые административные задачи, риски и исторические срезы — в [полном TASKS](TASKS.md). Не изменять их статус без доказательств.

## 3. Последняя завершённая контрольная точка

| Роль | Проверенный checkpoint | Единственный путь | Blob SHA |
|---|---|---|---|
| QA | [194a04f](https://github.com/Vskurilov/goblin-survivors/commit/194a04f9d9a0f5947a067328114b635cc3d8f368) | `qa/QA_STATE.md` | `00fc485ca7c033b1fb14ca7c041625f3195fdf9a` |
| Разработчик | [1656108](https://github.com/Vskurilov/goblin-survivors/commit/16561080b4454ce3364317bcba442cca62ef503f) | `plans/DEVELOPER_STATE.md` | `4fc4e72af3544805ba28e630000a09eafebfd8bc` |
| Координатор — закрытие ADM-011 | [502a7c8](https://github.com/Vskurilov/goblin-survivors/commit/502a7c8febdc5ac58f0334dbcca7f1207f626c26) | `coordination/TASKS.md` и `coordination/DEV_LOG.md` | См. §8 |

Прямой родитель QA — `dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1`; родитель разработчика — `194a04f9d9a0f5947a067328114b635cc3d8f368`; родитель закрывающего коммита — `16561080b4454ce3364317bcba442cca62ef503f`. QA blob не изменился при публикации разработчика. Оба STATE читаются и согласованы с TASKS/FINAL. Сжатие документов не удалило ключевые ограничения; история доступна в Git. Ролевые STATE фиксируют снимок до общей приёмки ADM-011; актуальный CLOSED брать из TASKS, повторная запись только ради этого статуса не требуется. Этот STATE-коммит отдельный, в пределах собственного пути.

## 4. Решения руководителя и ограничения

| Решение | Содержание | Источник |
|---|---|---|
| DEC-001 | Завершить C8.1a/b, затем геймплей; C8.2 только по измерениям | DEV_LOG, TASKS |
| DEC-008 | Канонический доступ к ресурсам через RESOURCE_INDEX | RESOURCE_INDEX, DEV_LOG |
| DEC-009 | Преемственность 1.0; каждый ведёт свой STATE | CONTINUITY_PROTOCOL, PROJECT_RULES, ROLES |
| DEC-010 | C8.1a принят с PASS WITH RISKS на точном игровом SHA | DEV_LOG, TASKS, QA-C8.1a-FINAL |
| QA-003 | Историческое расхождение Shots retire/hit и row IDs отдельно от C8.1a; strict parity остаётся красной | QA-C8.1AB-002, FINAL, TASKS |

Только руководитель утверждает очередность, архитектуру и окончательно принимает игровой срез; QA verdict — независимое заключение. Не смешивать bugfix, balance и optimization, сохранять Inspector/resources, GDScript fallback, согласованные формулы/события и контракты. Параметр arrows=0 в обычной нагрузке руководителя не считать дефектом.

## 5. Риски, зависимости и границы доказательств

- Финальный QA сверил опубликованный состав и хеши DLL, но не повторял Godot на чистом bbe494e. Debug smoke и функциональные артефакты относятся к e832a45 + patch. Четыре GDScript/bridge мутации обнаружены; native C++ mutation/rebuild не выполнялась. Хеши не доказывают runtime или воспроизводимость сборки.
- Release runtime, C++ mutation, повтор RAMP и полный lifecycle остаются отдельными проверками. Прежняя общая средняя производительность не отменяет локальный рост separation. Подробные данные, окружение, patch/DLL SHA-256 — в [DEVELOPER_STATE](../plans/DEVELOPER_STATE.md), [QA_STATE](../qa/QA_STATE.md) и FINAL.
- RES-001 подтверждён: локальный ZIP заново хеширован, 63 921 425 байт и SHA-256 `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e` совпадают с Drive metadata; существующий [архив](https://drive.google.com/file/d/1Ti6WXBs8owaL-mYvWN7fS3FtFDO_IG3Z/view?usp=drivesdk) сохранён в Historical. Drive bytes не скачивались; права не менялись. Канонические ссылки на все исходные handoff/patch/ZIP/CSV/traces и scene hashes требуют отдельной сверки. См. [RESOURCE_INDEX](RESOURCE_INDEX.md).
- Руководитель: согласует очередность и среду, выполняет решающие замеры и принимает срезы. Разработчик: проверяемый handoff и тестовая поддержка. QA: независимые проверки, собственный отчёт с ограничениями. Координатор: реестр, зависимости, журнал и собственный STATE.
- В ADM-011 NOT RUN: Godot, сборки, игровые/регрессионные тесты, mutation/rebuild, замеры, повторное хеширование DLL/patch/CSV и проверка доступности исходных артефактов. Это административный PASS, не новый игровой verdict.

## 6. Точный следующий шаг

**Действие:** передать разработчику согласованную QA-RELEASE-001: подготовить точную процедуру проверки Release DLL без изменения игрового кода. Проверить .gdextension, export preset, фактический выбор Release DLL; обычный запуск редактора не доказательство Release. Временные тестовые изменения только в изоляции и по отдельному согласованию.  
**Исполнитель:** разработчик готовит процедуру и условия; руководитель выполняет локальные действия Windows/Godot 4.6.3; QA независимо проверяет результаты; координатор ведёт реестр. Старт подготовки утверждён.  
**Предусловие:** чистая копия точного игрового SHA, опубликованная Release DLL, SHA-256 `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`, handoff v2 и согласованные сценарии. Если материалы или среда недоступны, указать точный блокер, не заменять тест предположением.  
**Результат:** логи native load и Release smoke/lifecycle, независимый QA-отчёт с SHA, окружением, PASS/FAIL/NOT RUN и ограничениями. Не выдавать известный строгий parity mismatch за новый PASS. При воспроизводимом дефекте — зарегистрировать его, решение за руководителем.  
**Дальше:** остальные открытые проверки и отдельный C8.1b handoff согласно TASKS; не начинать C8.1b/C8.2 или технический долг без согласования.

## 7. Полномочия и BOOTSTRAP

- Координатор ведёт только coordination/ в пределах постоянного разрешения; не меняет QA_STATE, DEVELOPER_STATE, QA-отчёты, игровой код, DLL и тесты. Организационные полномочия не являются технической ACL.
- Не интегрировать игровой код и не принимать его вместо руководителя; не переписывать QA verdict и не ослаблять критерии.
- При новом BOOTSTRAP прочитать актуальные CONTINUITY_PROTOCOL, ROLES, PROJECT_RULES, RESOURCE_INDEX, TASKS, DEV_LOG, собственный STATE и релевантные отчёты/ролевые STATE. Вновь получить main HEAD и игровой SHA отдельно. Старый снимок HEAD не считать текущим.
- Не повторять ADM-010 или ADM-011 без новых оснований; штатные CHECKPOINT каждой роли — только в собственном пути.

## 8. Источники и проверяемость

| Источник | Blob SHA / ссылка | Назначение |
|---|---|---|
| TASKS.md | `338c2eaf4932432417f0272c6b16f0370e3c0a54` | v1.9, QA-RELEASE-001 в работе, ADM-011 CLOSED |
| DEV_LOG.md | `6d35f1ba64538bbc7e9d5de024c3d191b70f5fef` | Согласованный старт QA-RELEASE-001, RES-001, предыдущие решения |
| COORDINATOR_STATE до записи | `0ff0e1715bbccbca84ee919b385d1f63ef66e88b`; [предыдущий STATE](https://github.com/Vskurilov/goblin-survivors/blob/2316a40a1c056a6bd7229be32004773c67fe02a8/coordination/COORDINATOR_STATE.md) | Закрытие ADM-011, предыдущий checkpoint |
| QA_STATE.md | `00fc485ca7c033b1fb14ca7c041625f3195fdf9a` | Актуальный QA checkpoint ADM-011 |
| DEVELOPER_STATE.md | `4fc4e72af3544805ba28e630000a09eafebfd8bc` | Актуальный технический checkpoint ADM-011 |
| QA-C8.1a-FINAL | `8f9bb0e3d4405c05f039b8246e136da09f617bb7` | Вердикт и границы доказательств |
| CONTINUITY_PROTOCOL | `f2cc5c37fdd2f38d55a8015edcac4a343d5885e2` | Регламент CHECKPOINT |
| ROLES | `603e2065bf0ba6840f4cb444e64de2cfe8953eb1` | Полномочия |
| PROJECT_RULES / RESOURCE_INDEX | [Правила](PROJECT_RULES.md), `a66e02d96d5e4e669cd855c6e7b8b86424e3736c` [индекс](RESOURCE_INDEX.md) | RES-001 проверен; правила не перечитывались целиком |
| Compare game → pre-STATE HEAD | [compare](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...6bd22320fb1dcf030dbb37894de04d04d4b5f812) | 61 ahead / 0 behind, 16 административных/QA путей |

Сырые материалы, runtime и повторные измерения не проверены в текущем CHECKPOINT. Исторические доказательства — в профильных отчётах и Git.
