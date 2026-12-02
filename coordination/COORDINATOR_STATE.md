# COORDINATOR_STATE — рабочее состояние координатора

**Дата checkpoint:** 2026-12-02T21:02:30Z (время базового административного коммита, после которого выполнен этот STATE checkpoint).  
**Роль / владелец:** координатор.  
**Последний проверенный административный HEAD до STATE-коммита:** `4bb59c0334c967a9293a7445decaba6e912da366`.  
**Последний подтверждённый игровой SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`.  
**Blob STATE до обновления:** `3a99c2eb14f26c58e9be7d147de43a0aa6c96453`.  
**Разрешённый путь этого CHECKPOINT:** `coordination/COORDINATOR_STATE.md`.

> Навигационный снимок. GitHub main — источник фактического состояния; TASKS.md — канонический реестр; DEV_LOG.md — журнал решений. Исторические checkpoints, CT-01—CT-08 и предыдущие подробные записи доступны в [предыдущем STATE](https://github.com/Vskurilov/goblin-survivors/blob/dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1/coordination/COORDINATOR_STATE.md). SHA текущего STATE-коммита сообщается после публикации и readback.

## 1. Текущая позиция

- **Текущая задача: QA-RELEASE-001 — подготовка процедуры; runtime NOT RUN.** Разработчик опубликовал обновлённый DEVELOPER_STATE коммитом [a38ea3f](https://github.com/Vskurilov/goblin-survivors/commit/a38ea3f6ddf29fcd383a2a9e42e6fa3996f4f77b); временные launcher/preset/export остаются предложением до согласования руководителя. TASKS v2.0 и регламент DEC-011 опубликованы коммитом [4bb59c0](https://github.com/Vskurilov/goblin-survivors/commit/4bb59c0334c967a9293a7445decaba6e912da366). ADM-011 CLOSED / PASS; ADM-012 CLOSED (документальное внедрение, первая эксплуатационная проверка впереди).
- **C8.1a принят руководителем 02.12.2026** с QA verdict PASS WITH RISKS на `bbe494e7ba127b560aba87d233551e53f1ab78de` (DEC-010). [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md) опубликован QA-коммитом [a32db89](https://github.com/Vskurilov/goblin-survivors/commit/a32db8975df3b181dc5d59d36eb39c84db33a200). QA-C8.1AB-002 относится только к историческому локальному кандидату на базе e832a45 + patch.
- QA-001/002 закрыты; QA-003 остаётся открытым принятым техническим долгом, strict parity активна и красная. C8.1b не оценён, не принят; DEV-C8.2 отложен.
- [Compare game → HEAD](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...4bb59c0334c967a9293a7445decaba6e912da366): 64 коммита вперёд, 0 назад; 19 путей административных документов, ролевых STATE и QA-документации. Игровых файлов в результирующем diff нет.
- ADM-010 закрыта; CT-01—CT-08 всех ролей пройдены в предыдущих сессиях, см. [cf855cc](https://github.com/Vskurilov/goblin-survivors/commit/cf855cc4e0279bce879a257e65d5dc53f66e77b9). ADM-006 закрыта. В ADM-011 CT не повторялись.

## 2. Задачи и владельцы

| ID | Статус по TASKS v2.0 | Ответственный / условие |
|---|---|---|
| ADM-011 | CLOSED / PASS | Координатор; оба ролевых commit/diff/readback проверены, итог в DEV_LOG |
| ADM-012 | CLOSED — документация опубликована; первая эксплуатационная проверка ожидает следующего milestone | Координатор + разработчик + QA; первый фактический архивный CHECKPOINT ещё не выполнен |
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
| Разработчик | [a38ea3f](https://github.com/Vskurilov/goblin-survivors/commit/a38ea3f6ddf29fcd383a2a9e42e6fa3996f4f77b) | `plans/DEVELOPER_STATE.md` | `abbfaee9fd3dfcdfa5d016857da878ef50656f09` |
| Координатор — закрытие ADM-011 | [502a7c8](https://github.com/Vskurilov/goblin-survivors/commit/502a7c8febdc5ac58f0334dbcca7f1207f626c26) | `coordination/TASKS.md` и `coordination/DEV_LOG.md` | См. §8 |

Прямой родитель QA — `dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1`; родитель разработчика — `194a04f9d9a0f5947a067328114b635cc3d8f368`; родитель закрывающего коммита — `16561080b4454ce3364317bcba442cca62ef503f`. QA blob не изменился при публикации разработчика. Оба STATE читаются и согласованы с TASKS/FINAL. Сжатие документов не удалило ключевые ограничения; история доступна в Git. Ролевые STATE фиксируют снимок до общей приёмки ADM-011; актуальный CLOSED брать из TASKS, повторная запись только ради этого статуса не требуется. Этот STATE-коммит отдельный, в пределах собственного пути.

## 4. Решения руководителя и ограничения

| Решение | Содержание | Источник |
|---|---|---|
| DEC-001 | Завершить C8.1a/b, затем геймплей; C8.2 только по измерениям | DEV_LOG, TASKS |
| DEC-008 | Канонический доступ к ресурсам через RESOURCE_INDEX | RESOURCE_INDEX, DEV_LOG |
| DEC-009 | Преемственность 1.0; каждый ведёт свой STATE | CONTINUITY_PROTOCOL, PROJECT_RULES, ROLES |
| DEC-010 | C8.1a принят с PASS WITH RISKS на точном игровом SHA | DEV_LOG, TASKS, QA-C8.1a-FINAL |
| DEC-011 | Обязательное архивирование уникальных артефактов каждой ролью после крупных milestone; архивный статус отдельно от технической приёмки | MILESTONE_ARCHIVE_PROTOCOL, PROJECT_RULES, TASKS |
| QA-003 | Историческое расхождение Shots retire/hit и row IDs отдельно от C8.1a; strict parity остаётся красной | QA-C8.1AB-002, FINAL, TASKS |

Только руководитель утверждает очередность, архитектуру и окончательно принимает игровой срез; QA verdict — независимое заключение. Не смешивать bugfix, balance и optimization, сохранять Inspector/resources, GDScript fallback, согласованные формулы/события и контракты. Параметр arrows=0 в обычной нагрузке руководителя не считать дефектом.

## 5. Риски, зависимости и границы доказательств

- Финальный QA сверил опубликованный состав и хеши DLL, но не повторял Godot на чистом bbe494e. Debug smoke и функциональные артефакты относятся к e832a45 + patch. Четыре GDScript/bridge мутации обнаружены; native C++ mutation/rebuild не выполнялась. Хеши не доказывают runtime или воспроизводимость сборки.
- Release runtime, C++ mutation, повтор RAMP и полный lifecycle остаются отдельными проверками. Прежняя общая средняя производительность не отменяет локальный рост separation. Подробные данные, окружение, patch/DLL SHA-256 — в [DEVELOPER_STATE](../plans/DEVELOPER_STATE.md), [QA_STATE](../qa/QA_STATE.md) и FINAL.
- RES-001 подтверждён: локальный ZIP заново хеширован, 63 921 425 байт и SHA-256 `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e` совпадают с Drive metadata; существующий [архив](https://drive.google.com/file/d/1Ti6WXBs8owaL-mYvWN7fS3FtFDO_IG3Z/view?usp=drivesdk) сохранён в Historical. Drive bytes не скачивались; права не менялись. Канонические ссылки на все исходные handoff/patch/ZIP/CSV/traces и scene hashes требуют отдельной сверки. См. [RESOURCE_INDEX](RESOURCE_INDEX.md).
- Руководитель: согласует очередность и среду, выполняет решающие замеры и принимает срезы. Разработчик: проверяемый handoff и тестовая поддержка, архивирует собственные технические артефакты. QA: независимые проверки, собственный отчёт и архив raw evidence. Координатор: реестр, зависимости, журнал, archive readback/registration, project backups и собственный STATE.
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
| TASKS.md | `a12985f3fa560a847f25ea04bc8ceb352aa9dcc5` | v2.0, ADM-012 CLOSED; QA-RELEASE-001 в работе |
| DEV_LOG.md | `b496c90d05e8f4388e695aed58629b0d6c5af704` | DEC-011/ADM-012, старт QA-RELEASE-001 и прежние решения |
| COORDINATOR_STATE до записи | `3a99c2eb14f26c58e9be7d147de43a0aa6c96453`; [предыдущий STATE](https://github.com/Vskurilov/goblin-survivors/blob/520489f0b72778bfd168f2822725267738bede42/coordination/COORDINATOR_STATE.md) | Закрытие ADM-011, постановка QA-RELEASE-001 |
| QA_STATE.md | `00fc485ca7c033b1fb14ca7c041625f3195fdf9a` | Актуальный QA checkpoint ADM-011 |
| DEVELOPER_STATE.md | `abbfaee9fd3dfcdfa5d016857da878ef50656f09` | Актуальный технический checkpoint QA-RELEASE-001, commit a38ea3f |
| QA-C8.1a-FINAL | `8f9bb0e3d4405c05f039b8246e136da09f617bb7` | Вердикт и границы доказательств |
| CONTINUITY_PROTOCOL | `45f11d545a1f76ad20882f9cf0cb445e1563fbe8` | v1.1, BOOTSTRAP/CHECKPOINT и milestone archive checkpoint |
| ROLES | `2269f303e86f76127920741abb4e25e88b3f3eed` | v1.3, обязанности по milestone archive; права не расширены |
| PROJECT_RULES / RESOURCE_INDEX | `38e47b7be582abba2ce07400e10966e4324fe90f` [правила](PROJECT_RULES.md), `3815ac530b2ce514ed8f4f14f50856ac6cfff0f1` [индекс](RESOURCE_INDEX.md) | v1.4 / v1.1; RES-001 и новые destinations |
| MILESTONE_ARCHIVE_PROTOCOL | `4250c4a7ba0160333816e6f9ceb10c955f3d2570` | Обязательный регламент role-owned archive |
| BACKUP_LOG | `43ab4a658c1c89f54e65d320f0f4d6954a7c0210` | v1.1; различает ARC-* и BK-* |
| Manifest template | `2b1ed0b6ff071977cc02b2d6e86913bd1532c98a` | Шаблон для пакета каждой роли |
| Developer STATE | `abbfaee9fd3dfcdfa5d016857da878ef50656f09` | Текущий checkpoint QA-RELEASE-001 |
| Compare game → pre-STATE HEAD | [compare](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...4bb59c0334c967a9293a7445decaba6e912da366) | 64 ahead / 0 behind, 19 административных/QA путей |

Сырые материалы, runtime и повторные измерения не проверены в текущем CHECKPOINT. Исторические доказательства — в профильных отчётах и Git.

## 9. Milestone archive — DEC-011 / ADM-012

**Статус:** регламент опубликован; ADM-012 закрыта как документальное внедрение. Первая фактическая операция upload/readback ещё не выполнялась.

- Нормативный документ: [MILESTONE_ARCHIVE_PROTOCOL.md](MILESTONE_ARCHIVE_PROTOCOL.md), manifest template: [MILESTONE_ARCHIVE_MANIFEST_TEMPLATE.md](templates/MILESTONE_ARCHIVE_MANIFEST_TEMPLATE.md).
- Developer → 03_DEVELOPMENT (Patches/DLL/Handoffs); QA → 02_QA (CSV/Logs/Traces/Videos/Reports); Coordinator → 04_BACKUPS только для project-level BK-*.
- Роли загружают только собственные уникальные артефакты, проверяют SHA-256 и metadata, передают manifest. Координатор проверяет и регистрирует ARC-* в RESOURCE_INDEX. Дубликаты переиспользуются; отсутствие уникальных материалов фиксируется как NO ARCHIVE ARTIFACTS.
- GitHub остаётся каноническим для кода, документов, STATE и QA verdict. Milestone archive не является полным бэкапом. Техническая приёмка и архивный статус независимы.
- Существующие Drive folders уже зарегистрированы; в рамках ADM-012 новые папки/файлы не создавались, sharing/retention не менялись. Первая эксплуатационная проверка ожидается на следующем крупном milestone.
- QA-RELEASE-001 остаётся активной подготовкой процедуры; developer STATE на HEAD 4bb59c0 сообщает, что launcher/preset/export ожидают отдельного согласования руководителя. Runtime NOT RUN.
