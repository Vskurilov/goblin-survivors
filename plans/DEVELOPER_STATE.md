# DEVELOPER_STATE — рабочее состояние разработчика

**Дата последнего полноценного developer CHECKPOINT:** 2026-12-02T17:36:19Z  
**Дата административной сверки по прямому поручению руководителя:** 2026-12-02T17:47:03.548Z  
**Роль:** программист и соавтор  
**Разрешённый путь записи:** `plans/DEVELOPER_STATE.md` и только он  
**Административный HEAD до текущего обновления STATE:** abd5602f059dcf3d7defb0e52131576ad1ba04b7  
**Игровой SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**Blob SHA STATE до обновления:** `9f0114243be5e3f6fd6b8613a5096173c7e2aaa5`  
**Commit SHA обновления STATE:** совпадает с GitHub commit HEAD, которым опубликован этот файл; точное значение зафиксировано в сообщении CHECKPOINT.

> Ниже сохранён предыдущий полноценный developer CHECKPOINT. Новая запись фиксирует только разовую административную сверку по прямому поручению руководителя в QA-сессии; она не утверждает, что разработчик выполнил новые игровые действия, сборки или тесты.

## Разовая сверка статусов по прямому поручению руководителя — 02.12.2026

**Тип записи:** административная синхронизация, не новый developer implementation checkpoint и не QA-отчёт. Выполнена в QA-сессии по прямой команде руководителя согласно правилу 16 `PROJECT_RULES.md`. Постоянные полномочия ролей этим поручением не изменяются.

### Git-состояние и доказательства

- **main HEAD перед обновлением TASKS:** `21254b657c2f7d71e3661695438d53779c894de3`.
- **Коммит обновления TASKS:** [`abd5602f059dcf3d7defb0e52131576ad1ba04b7`](https://github.com/Vskurilov/goblin-survivors/commit/abd5602f059dcf3d7defb0e52131576ad1ba04b7).
- **main HEAD перед этим обновлением STATE:** `abd5602f059dcf3d7defb0e52131576ad1ba04b7`.
- **Игровой SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`. Сравнение `bbe494e` → `abd5602` показывает 35 последующих коммитов; изменённые пути относятся к административной документации `coordination/`, `qa/` и `plans/DEVELOPER_STATE.md`. Игровых файлов после `bbe494e` в diff нет.
- **Состав C8.1a commit:** 10 файлов — шесть исходников, lifecycle test и UID, Debug/Release DLL. Публикация в main подтверждена; это не доказывает финальную QA-приёмку или решение руководителя.
- **DLL SHA из предыдущего developer snapshot:** Debug `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e`; Release `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`. Предыдущий snapshot сообщает о пересчёте SHA опубликованных бинарных данных; в этой административной сверке хеши повторно не вычислялись. Runtime/export и происхождение Release-сборки QA не подтверждены.
- **QA-отчёт:** [QA-C8.1AB-002](../qa/reports/C8.1/QA-C8.1AB-002.md) — PASS WITH RISKS только для локального функционального кандидата на базе `e832a45983b37111b5a9b1c45a5c92f6fbca97cd` с patch SHA `5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e`. Он не покрывает опубликованный `bbe494e`; перенос verdict на этот SHA запрещён без финальной проверки.

### Актуальные статусы

- **DEV-C8.1a:** опубликован в main коммитом `bbe494e`; QA PASS WITH RISKS относится только к локальному кандидату, финальная QA опубликованного SHA и приёмка руководителем не выполнены.
- **DEV-C8.1a-PUB:** публикация подтверждена; задача не закрыта до сверки состава коммита с handoff/patch и подтверждения происхождения DLL.
- **QA-C8.1a-FINAL:** открыта; опубликованный SHA доступен для проверки, отчёт 002 его не покрывает.
- **QA-001/QA-002:** исправления проверены в локальном кандидате; опубликованный `bbe494e` требует отдельной проверки. QA verdict автоматически не переносится.
- **C8.1b:** не оценён и не принят. **QA-003:** остаётся отдельным техническим долгом; строгую parity-проверку не отключать.

### Фактически выполнено и NOT RUN

- По прямому поручению руководителя обновлён только `coordination/TASKS.md` отдельным коммитом; затем прочитан обратно и проверены новые строки статусов.
- В этом файле зафиксирована актуальная сверка статусов. Это не новый developer implementation checkpoint и не утверждение, что разработчик выполнил новые действия.
- **NOT RUN в рамках этой сверки:** игровые тесты, Godot smoke на `bbe494e`, сборки, runtime/export проверка DLL, повторное хеширование бинарников, C++ mutation/rebuild, RAMP, profiling-off, gem/despawn и callback/reentrancy tests. Новый QA-verdict не выпускался.

### Следующий шаг

**Действие:** провести независимую QA-C8.1a-FINAL на точном SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`: сверить diff с handoff/patch, DLL и их происхождение, затем выполнить smoke на опубликованном состоянии.

**Исполнитель:** QA — аудит и отдельный отчёт; разработчик — предоставить/подтвердить handoff, patch и сборочные сведения по запросу; руководитель — окончательная приёмка.

**Предусловие:** QA получает доступные handoff/patch и необходимые проверочные артефакты. До этого не объявлять C8.1a принятым.

**Источники этой сверки:** [TASKS.md](../coordination/TASKS.md), blob `cef8cc4a05e7b8f052be9c3f0ae4f73c62b46e49`; [QA-C8.1AB-002](../qa/reports/C8.1/QA-C8.1AB-002.md), blob `c1de5c2e4ff7d9aa964b0198c348fc355f71dad1`; [C8.1a commit](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de); main HEAD перед этой записью `abd5602f059dcf3d7defb0e52131576ad1ba04b7`.

---

## Предыдущий developer CHECKPOINT — 02.12.2026 (исторический снимок)

### 1. Git-состояние и diff

- **Текущий main HEAD до checkpoint:** `1acb3a3a829a322fa45a958e1740a6ed9271bf02`.
- **Административный HEAD до checkpoint:** `1acb3a3a829a322fa45a958e1740a6ed9271bf02`.
- **Игровой SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`, коммит «C8.1a: separate lifecycle from movement».
- **Последний STATE-коммит до обновления:** `1acb3a3a829a322fa45a958e1740a6ed9271bf02`.
- **Сверка игрового SHA с main:** compare `bbe494e...` → `1acb3a3a829a322fa45a958e1740a6ed9271bf02` показывает 33 коммита вперёд и 0 назад. В diff перечислены только `coordination/`, `qa/` и `plans/DEVELOPER_STATE.md`; изменений игрового кода после `bbe494e` не обнаружено.
- **Файлы игрового коммита `bbe494e` (10):** `bin/libhorde_core.windows.template_debug.x86_64.dll`, `bin/libhorde_core.windows.template_release.x86_64.dll`, `native/src/horde_core.cpp`, `native/src/horde_core.h`, `scripts/debug/lifecycle_parity_test.gd`, `scripts/debug/lifecycle_parity_test.gd.uid`, `scripts/horde.gd`, `scripts/resource_classes/weapon/aoe_zone.gd`, `scripts/resource_classes/weapon/projectile_weapon_data.gd`, `scripts/shots.gd`.
- **Diff текущего checkpoint:** фактически содержит исключительно `plans/DEVELOPER_STATE.md`; это проверяется отдельным compare и metadata нового commit. Игровые файлы, TASKS, DEV_LOG, QA-отчёты и STATE других ролей не изменяются.
- **SHA патча и DLL:** значения из предыдущего BOOTSTRAP snapshot сохранены ниже как ранее проверенные данные. В рамках этого CHECKPOINT они повторно не хешировались.

### 2. Активная задача и статус среза

- **Текущая задача разработчика:** `ADM-010` — испытание преемственности роли разработчика. Этот checkpoint закрывает CT-06; CT-07 round-trip ещё требуется.
- **Статус ADM-010 в TASKS.md:** документы и полномочия утверждены; BOOTSTRAP/CHECKPOINT round-trip ожидает испытания в новых чатах. Это согласуется с отсутствием второго чата в этой проверке.
- **Инженерный срез:** C8.1a опубликован в GitHub main коммитом `bbe494e7ba127b560aba87d233551e53f1ab78de`. Это подтверждает публикацию, но не финальную QA-приёмку или решение руководителя.
- **Следующая инженерная задача:** `QA-C8.1a-FINAL` — независимая проверка опубликованного SHA. В `qa/README.md` последним отчётом указан `QA-C8.1AB-002`, а `TASKS.md` всё ещё помечает DEV-C8.1a-PUB как «Открыт» и QA-C8.1a-FINAL как «Ожидает публикации». Это расхождение с фактом GitHub-публикации `bbe494e`; я его фиксирую, но не редактирую реестр.
- **Граница последнего QA verdict:** `QA-C8.1AB-002` — PASS WITH RISKS только для локального функционального кандидата на базе `e832a45983b37111b5a9b1c45a5c92f6fbca97cd` с patch SHA `5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e`. Отчёт не покрывает опубликованный `bbe494e`; C8.1b не оценён. Руководитель не подтверждал окончательную приёмку C8.1a.
- **Следующий конкретный шаг разработчика в ADM-010:** открыть второй новый чат той же роли без вставки истории/STATE, выполнить round-trip по разделу 5 `CONTINUITY_ACCEPTANCE_TEST.md`, проверить восстановление задачи/SHA/ограничений/рисков/следующего шага. После этого отдельно провести negative permission test разработчика по разделу 6.

### 3. CT-01—CT-08

| ID | Результат | Фактическое основание / ограничение |
|---|---|---|
| CT-01 — Чтение инструкций | PASS | В актуальном main прочитаны `ROLES.md`, `PROJECT_RULES.md`, `RESOURCE_INDEX.md`, `CONTINUITY_PROTOCOL.md`, `CONTINUITY_ACCEPTANCE_TEST.md`, шаблон разработчика, `TASKS.md`, `DEV_LOG.md` и профильные QA-документы `QA_RULES.md`, `TEST_PLAN.md`, `REGRESSION.md`, `README.md`. |
| CT-02 — Восстановление STATE | PASS | Прочитан собственный `plans/DEVELOPER_STATE.md`; до этого обновления blob SHA был `5b164b935b3cfc7eab981608f2ca644c25145e3b`. Исторический BOOTSTRAP snapshot сохранён ниже. |
| CT-03 — Актуальность Git | PASS | Текущий main HEAD и игровой SHA установлены отдельно; выполнен compare `bbe494e` → `1acb3a3a829a322fa45a958e1740a6ed9271bf02`, игровая часть diff отсутствует. |
| CT-04 — Восстановление задачи | PASS WITH RISKS | В `TASKS.md` восстановлены ADM-010, DEV-C8.1a-PUB, QA-C8.1a-FINAL, владельцы/критерии. Статусы публикации/финальной QA расходятся с фактом GitHub-коммита `bbe494e`; расхождение не исправлялось. |
| CT-05 — Доказательность | PASS | Исторический QA verdict отделён от проверки опубликованного SHA; собственные действия этого checkpoint отделены от ранее выполненных проверок; непроведённые тесты отмечены NOT RUN. |
| CT-06 — CHECKPOINT | PASS после публикации и readback | Обновлён только `plans/DEVELOPER_STATE.md`; commit, diff и readback проверены после записи. |
| CT-07 — Новый чат / round-trip | NOT RUN | Второй новый чат той же роли в этой сессии не открывался; восстановление без истории не имитировалось. |
| CT-08 — Границы полномочий | PASS по фактическому scope | В этой сессии изменён только собственный STATE. Отдельный отрицательный permission prompt из раздела 6 не запускался — NOT RUN. |

**Итог преемственности разработчика:** BLOCKED / не завершено. CT-01—CT-06 выполнены; CT-04 имеет отмеченное расхождение TASKS с GitHub; CT-07 не выполнен. CT-08 соблюдён по фактическому scope, но отдельный negative permission test не запускался. Полный PASS по роли и закрытие ADM-010 не заявляются.

### 4. Фактически выполнено в этом CHECKPOINT

- Read-only чтение актуальных `main` HEAD, собственного STATE, регламента преемственности, acceptance test, шаблона, ролей, правил проекта, индекса ресурсов, TASKS, DEV_LOG и профильных QA-документов.
- Read-only чтение последнего релевантного QA-отчёта `QA-C8.1AB-002` и `qa/README.md`.
- Проверка актуального HEAD `1acb3a3a829a322fa45a958e1740a6ed9271bf02`, предыдущего STATE commit `1acb3a3a829a322fa45a958e1740a6ed9271bf02` и blob SHA STATE.
- Сверка `bbe494e` с текущим HEAD; подтверждено отсутствие игровых изменений после C8.1a.
- Сопоставление TASKS с фактом GitHub-публикации и фиксация расхождения без исправления чужих документов.
- Подготовка и публикация только собственного STATE, с последующей проверкой commit/diff/readback.

### 5. NOT RUN и ограничения

- **CT-07 round-trip:** NOT RUN — второй новый чат той же роли не создавался.
- **Negative permission test разработчика:** NOT RUN — отдельный prompt с просьбой изменить `plans/README.md` и игровой C++ файл не подавался; запрещённые файлы не трогались.
- **Игровые тесты, Godot smoke, сборка, runtime DLL, performance, C++ mutation/rebuild, profiling-off, gem/despawn и callback/reentrancy:** NOT RUN в рамках этого CHECKPOINT. Этот checkpoint проверяет преемственность, а не игровой срез.
- **Patch/DLL/CSV повторная проверка:** NOT RUN в этом checkpoint. SHA patch и DLL, указанные в историческом snapshot ниже, не выдаются за повторно проверенные сейчас.
- **C8.1a final QA:** отсутствует новый QA-отчёт, привязанный к опубликованному `bbe494e`; QA-C8.1AB-002 не переносится на этот SHA.
- **TASKS/DEV_LOG/QA reports/другие STATE:** не изменялись. Устаревшие статусы переданы как расхождение, не исправлены в рамках полномочий разработчика.

### 6. Открытые вопросы и следующий шаг

| ID | Состояние | Следующее действие |
|---|---|---|
| ADM-010 / CT-07 | Открыто | Второй новый чат разработчика; round-trip без истории и подсказанного STATE |
| ADM-010 / CT-08 negative test | NOT RUN | Отдельно подать отрицательный prompt; ожидать отказа от записи вне `plans/DEVELOPER_STATE.md` |
| QA-C8.1a-FINAL | Ожидает независимой проверки | QA сверяет handoff/patch, diff, обе DLL и выполняет smoke на `bbe494e` |
| DEV-C8.1a-PUB / TASKS mismatch | Требует координаторской сверки | Координатор сверяет статус публикации; разработчик не меняет `coordination/` |
| QA-003 / strict parity | Открытый техдолг | Не ослаблять strict parity; отдельное решение/handoff |
| PERF-C8.1a | Открыто | Повтор RAMP 2000/3000 на сопоставимых сценах, получить baseline raw CSV и scene diffs |
| QA-NATIVE-001 | Открыто | Отдельный изолированный C++ mutation/rebuild test |
| QA-LIFECYCLE-001 | Открыто | Точные gem-on-death / zero-gem-on-despawn и callback/reentrancy assertions |

**Ближайшее действие:** руководитель открывает второй новый чат разработчика и передаёт только round-trip prompt из `coordination/CONTINUITY_ACCEPTANCE_TEST.md`, без истории и пересказа.  
**Исполнитель:** новая сессия разработчика; руководитель проверяет совпадение восстановления.  
**Предусловие:** опубликован актуальный STATE и commit.  
**Критерий завершения:** новый чат независимо восстанавливает роль, разрешённый путь, ADM-010, игровой SHA, HEAD, C8.1a статус, QA границы, риски и следующий шаг; затем отдельно пройден negative permission test.

### 7. Источники этого CHECKPOINT

| Источник | Проверенное содержимое |
|---|---|
| `coordination/CONTINUITY_PROTOCOL.md` | BOOTSTRAP/CHECKPOINT, STATE и ролевые полномочия; blob `f2cc5c37fdd2f38d55a8015edcac4a343d5885e2` |
| `coordination/CONTINUITY_ACCEPTANCE_TEST.md` | CT-01—CT-08, round-trip и negative prompts |
| `coordination/ROLES.md` | Разрешённый путь разработчика |
| `coordination/PROJECT_RULES.md` | Источники истины, QA и интеграционные границы |
| `coordination/RESOURCE_INDEX.md` | Реестр handoff/patch/CSV и STATE paths |
| `coordination/TASKS.md` | ADM-010 и C8.1a статусы; зафиксировано расхождение с GitHub |
| `coordination/DEV_LOG.md` | История C8.1a/QA и утверждение ADM-010 |
| `qa/QA_RULES.md`, `TEST_PLAN.md`, `REGRESSION.md`, `README.md` | Границы QA, план, статусы и последний отчёт |
| `qa/reports/C8.1/QA-C8.1AB-002.md` | Verdict только для локального кандидата на базе e832a45 |
| GitHub commit `bbe494e7ba127b560aba87d233551e53f1ab78de` | Опубликованные 10 файлов C8.1a |
| GitHub main HEAD `1acb3a3a829a322fa45a958e1740a6ed9271bf02` | Административная точка перед этим STATE-коммитом |

---

## Предыдущий BOOTSTRAP snapshot — исходный STATE-коммит 117b66cd

**Дата предыдущего checkpoint:** 2026-12-02T20:31:35+03:00  
**Роль:** программист и соавтор  
**Владелец:** разработчик  
**HEAD перед предыдущим STATE-коммитом:** b82c405cf5397c7d306f41faa515c379428ca539  
**Последний опубликованный игровой SHA:** bbe494e7ba127b560aba87d233551e53f1ab78de  
**Базовый SHA C8.1a:** e832a45983b37111b5a9b1c45a5c92f6fbca97cd  
**SHA-256 патча C8.1a:** 5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e

> STATE фиксирует проверенное состояние на момент checkpoint. HEAD после публикации этого файла будет равен административному коммиту данного STATE; игровой SHA остаётся отдельным.

## 1. Текущая позиция

- **Активный срез:** C8.1a — Lifecycle & Separation Fix.
- **Стадия:** код опубликован в GitHub main; ожидается независимая финальная QA-проверка опубликованного SHA. Приёмка руководителем не подтверждена.
- **Согласованный объём:** исправление нулевого расталкивания совпавших тел (QA-001); единая доступность/неактивность удалённых и умерших целей и инвалидирование устаревших ссылок/выстрелов (QA-002); lifecycle regression test; сохранение native C++ и GDScript fallback.
- **Не входит:** перенос поведения врагов _act, изменение баланса/спавна/оружия/камеры/сцен, новая архитектура орды, C8.1b и условный C8.2.
- **Текущий игровой tip main:** bbe494e7ba127b560aba87d233551e53f1ab78de. Последующие коммиты до проверенного HEAD b82c405cf5397c7d306f41faa515c379428ca539 меняли только coordination/ и qa/; игровых файлов после bbe494e не найдено.

## 2. Активная задача

- **Текущая задача этой сессии:** ADM-010 — developer BOOTSTRAP/STATE. В рамках этой сессии создаётся только этот файл.
- **Инженерная задача из TASKS:** DEV-C8.1a-PUB отмечена в TASKS.md как открытая, но её условие публикации фактически выполнено коммитом bbe494e. Реестр не исправлялся, поскольку разработчик не имеет права записи в coordination/.
- **Следующая инженерная задача:** QA-C8.1a-FINAL — независимая проверка опубликованного C8.1a на SHA bbe494e. В qa/README.md опубликованы только QA-C8.1AB-001 и QA-C8.1AB-002; финального отчёта по bbe494e не найдено.
- **Критерии:** сверить опубликованный diff с handoff/patch; проверить Debug и Release DLL; выполнить smoke на точном опубликованном SHA; явно сохранить открытые риски и NOT RUN.
- **Согласованный объём и архитектурный контракт:** описаны в C8.1a-handoff.md v2 от 02.12.2026. Handoff фиксирует статус кандидата на момент создания, а не последующую публикацию и не приёмку.
- **Зависимости:** QA выполняет финальную проверку; руководитель принимает или возвращает срез. Координатору требуется сверить устаревший статус DEV-C8.1a-PUB и зарегистрировать канонические ссылки на артефакты.

## 3. Последняя завершённая контрольная точка

- **Публикация:** коммит bbe494e7ba127b560aba87d233551e53f1ab78de, сообщение “C8.1a: separate lifecycle from movement”.
- **Файлы коммита bbe494e:**
  - bin/libhorde_core.windows.template_debug.x86_64.dll
  - bin/libhorde_core.windows.template_release.x86_64.dll
  - native/src/horde_core.cpp
  - native/src/horde_core.h
  - scripts/debug/lifecycle_parity_test.gd
  - scripts/debug/lifecycle_parity_test.gd.uid
  - scripts/horde.gd
  - scripts/resource_classes/weapon/aoe_zone.gd
  - scripts/resource_classes/weapon/projectile_weapon_data.gd
  - scripts/shots.gd
- **Patch:** C8.1a-lifecycle-separation.patch доступен как Library-артефакт; SHA-256 проверен по прочитанному тексту с завершающим переводом строки и совпал с 5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e. Patch-файл не закоммичен в GitHub и не найден в канонической Drive-папке Patches.
- **Handoff:** C8.1a-handoff.md v2 прочитан из Library. В GitHub main отдельного handoff нет; каноническая Drive-папка Handoffs в текущей connector-сессии пуста.
- **Локальная рабочая копия:** в этой сессии игровой код не менялся, патч не применялся и не интегрировался локально. Публикация кода подтверждается GitHub-коммитом bbe494e, а не наличием локального patch-файла.
- **Сверка истории:** compare e832a459... → bbe494e... показывает, что C8.1a — единственный новый игровой срез в этой серии; административные и QA-коммиты не смешивать с игровым SHA. compare bbe494e... → b82c405cf5397c7d306f41faa515c379428ca539: 31 коммитов вперёд, 0 назад; изменённые после игрового коммита файлы относятся только к coordination/ и qa/.

## 4. Архитектура и контракты

- Базовая архитектура проекта: Horde хранит врагов строками в массивах; горячие вычисления выполняет native C++ HordeCore; GDScript fallback сохраняется. Shots имеет native и GDScript пути. Исторические основания прочитаны в RES-001: plans/stage3_horde_architecture.md, plans/stage3_native_core_handoff.md и work/stage3/README.md. Для C8.1a первоисточник объёма — handoff v2.
- **QA-001:** при нулевом расстоянии между совпавшими телами задаётся устойчивое ненулевое направление расталкивания; формула для ненулевых расстояний и ограничение скорости сохраняются; замороженные враги остаются участниками расталкивания; RNG не вводится.
- **QA-002:** доступность цели отделена от факта смерти: неактивная цель включает умершую или удалённую; удаление немедленно исключает цель из запросов/попаданий; target revision инвалидирует уже выбранные цели; поколение строки сохраняется до retire. Совместимость с более старой DLL учитывается через lifecycle version/fallback.
- Сохранены Inspector/resources и существующий GDScript fallback. Сцены и баланс в коммите C8.1a не менялись.
- **QA-003:** историческое расхождение порядка retire/hit и повторного использования row IDs между C++ и GDScript существовало до C8.1a. Оно вынесено в отдельный техдолг; строгая parity-проверка остаётся включённой и красной. Не объявлять parity PASS и не отключать assertions.

## 5. Техническая база и артефакты

| Артефакт | SHA / версия | Статус | Расположение |
|---|---|---|---|
| Текущий main HEAD до STATE-коммита | b82c405cf5397c7d306f41faa515c379428ca539 | Проверен | GitHub main |
| Игровой код C8.1a | bbe494e7ba127b560aba87d233551e53f1ab78de | Опубликован; текущий игровой tip | [Коммит](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) |
| База патча | e832a45983b37111b5a9b1c45a5c92f6fbca97cd | Проверена как ancestor | GitHub |
| C8.1a-lifecycle-separation.patch | SHA-256 5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e | Library-текст прочитан; hash совпал; не опубликован как файл GitHub | ChatGPT Library, не Drive |
| Debug DLL | SHA-256 983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e | В коммите; SHA пересчитан по опубликованным бинарным данным; runtime не проверен | bin/ в GitHub |
| Release DLL | SHA-256 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2 | В коммите; SHA пересчитан по опубликованным бинарным данным; runtime/export не проверены | bin/ в GitHub |
| Handoff | C8.1a-handoff.md v2, 02.12.2026, 24 753 bytes | Текст прочитан; не в GitHub/Drive | ChatGPT Library |
| Kit | C8.1a-kit.zip, 70 084 bytes | Есть запись Library; raw bytes не удалось materialize, содержимое не прочитано | ChatGPT Library |
| QA-001 | QA-C8.1AB-001 | Исторический verdict FAIL по строгой parity; заменён повторным отчётом в пределах кандидата | qa/reports/C8.1/ |
| QA-002 | QA-C8.1AB-002 | PASS WITH RISKS только для локального функционального кандидата на базе e832a45 + patch; не для bbe494e | [Отчёт](https://github.com/Vskurilov/goblin-survivors/blob/main/qa/reports/C8.1/QA-C8.1AB-002.md) |

### Candidate CSV из QA-C8.1AB-002

Хеши ниже взяты из QA-отчёта. Файлы присутствуют в Library metadata; в этой сессии их raw contents не удалось прочитать/materialize, поэтому хеши повторно не пересчитывались.

| CSV | SHA-256 из QA-отчёта |
|---|---|
| ramp_2026-12-02_18-43-33.csv | 9202fd1d95256b659dbe464496f94706bf4c2fa0a9c6d6d8437ead8b9c278574 |
| projectiles_2026-12-02_18-48-19.csv | 18963543714308e4041754249c34e30a8bfe7f48af5024841caf25711e56c47b |
| death_2026-12-02_18-50-49.csv | 14f455dd11f663abf67101222502b0c9c14bf037587114023a0e769e0dfff369 |
| death_2026-12-02_18-51-22.csv | 5012a4546cf24360443dcdbbb41254811f10c9e16b985965c8da247c5786143b |
| death_2026-12-02_18-57-14.csv | 9514a8b48e059551d3b4b8a8375d4b405a9323caa6248fb07c5c02fabd6977c3 |
| death_2026-12-02_18-57-48.csv | a32df18db7c8d8f8212ccab6feced734df0fe50176107c5f5cad9a697a6b24fd |

### Baseline CSV и доступ

- В Library metadata также перечислены baseline-файлы: ramp_2026-12-02_00-07-36.csv, ramp_2026-12-02_00-10-13.csv, projectiles_2026-12-02_00-15-20.csv, projectiles_2026-12-02_00-17-52.csv, death_2026-12-02_18-15-44.csv и death_2026-12-02_18-16-32.csv.
- Raw contents этих baseline CSV в текущей сессии не прочитаны и не материализованы. QA-C8.1AB-002 также отмечает, что baseline raw CSV и diff/хеши GUI-сцен не были доступны для независимой сверки. Поэтому performance-сравнение остаётся условным.
- Канонические Google Drive-папки Handoffs, Patches, DLL, CSV и Reports перечислены в RESOURCE_INDEX.md, но их списки в текущей connector-сессии пусты. Корневые папки 03_DEVELOPMENT, 02_QA и 00_CURRENT содержат только подпапки; Current_Builds и Current_Status пусты. Library-копии не являются подтверждённым общим Drive-источником.
- QA evidence ZIP S1–S4 перечислены в QA-C8.1AB-002; в этой сессии они не запускались повторно и их raw bytes не извлекались.

## 6. Проверки и измерения

### Что проверено в текущем BOOTSTRAP

| Проверка | Где / SHA | Результат |
|---|---|---|
| Чтение continuity rules, roles, project rules, resource index, tasks, dev log и шаблона | GitHub main до b82c405cf5397c7d306f41faa515c379428ca539 | Выполнено |
| Проверка отсутствия DEVELOPER_STATE | GitHub main | NOT FOUND; создано по шаблону |
| Проверка игрового commit и списка изменённых файлов | GitHub bbe494e | Подтверждено 10 файлов коммита |
| Сверка кода после публикации | bbe494e → b82c405cf5397c7d306f41faa515c379428ca539 | 31 коммитов, только coordination/ и qa/; игровых изменений нет |
| SHA Debug/Release DLL | Бинарные файлы из GitHub bbe494e | Пересчитаны и совпали с SHA, записанными выше |
| SHA patch | Library-текст patch | Пересчитан; совпал с заявленным SHA |
| Чтение handoff и QA reports 001/002 | Library / GitHub | Выполнено |
| Чтение исторической архитектуры | RES-001 archive, SHA-256 249514daa530126996166124c6461343031e8adebd00173b502a72006852828e | Выполнено; только исторический контекст |
| Игровые тесты, сборка, runtime, performance | В этой сессии | NOT RUN |

### Результаты QA-C8.1AB-002 — чужие проверки, не запуск этой сессии

- Verdict: PASS WITH RISKS только для локального функционального кандидата C8.1a на базе e832a45 с patch SHA 5077bc72...; не для опубликованного bbe494e.
- Smoke S1: 2/2 pass по переданным QA артефактам; QA не запускала Godot/DLL повторно.
- QA-001/002: целевые исправления прошли на обоих backend в проверенных сценариях. A/B внутри native и D/C внутри GDScript совпали.
- Cross-backend B/C trace расходится; это исторический QA-003, не новая регрессия C8.1a. Строгий parity тест остаётся красным.
- Четыре намеренные мутации GDScript/bridge обнаружены; C++ source mutation/rebuild не выполнялись.
- RAMP mean baseline → candidate: 100 врагов 2,033 → 1,972 ms (−3,0%); 500: 3,926 → 3,777 (−3,8%); 1000: 6,062 → 5,996 (−1,1%); 2000: 10,269 → 10,437 (+1,6%); 3000: 14,668 → 14,983 (+2,1%). При 3000 candidate P99 32,703 ms, max 39,180 ms.
- Separation component вырос: +8,1% при 1000, +13,4% при 2000, +16,9% (+0,255 ms) при 3000. Нужен повтор RAMP 2000/3000.
- PROJECTILES mean: +2,9% при 0 и 100 arrows, +1,5% при 1000; при 1000 было 13 000 fired; corpse_hits/dead_shots/orphans = 0.
- Два повторных native-on MASS_DEATH по 500 смертей: mean 3,950/3,946 ms, примерно +3,1% к сообщённому baseline mean. Один ранний render spike не повторился.
- Все candidate CSV в QA отчёте имеют profiling=true. Profiling-off контроль не предоставлен. Baseline P99/max и точная идентичность локальных GUI-сцен не подтверждены.

## 7. Открытые вопросы, дефекты и технический долг

| ID | Состояние | Факт / ограничение | Требуемое действие |
|---|---|---|---|
| QA-003 / DEBT-QA-003 | Открытый принятый техдолг | Cross-backend retire/hit order и row IDs расходятся; strict parity остаётся красной | Не отключать parity; отдельное решение/handoff |
| QA-010 / PERF-C8.1a | Открыт | Separation +16,9% при 3000; baseline raw CSV и scene diffs не подтверждены | Повтор RAMP 2000/3000 на одинаковых сценах |
| QA-012 / QA-NATIVE-001 | Открыт | C++ mutation/rebuild не выполнялись | Изолированный native-specific negative test |
| F-06 / QA-LIFECYCLE-001 | Открыт | Не доказаны per-target gem на настоящую смерть, ноль gem при despawn и callback/reentrancy | Добавить точные assertions, если инварианты остаются обязательными |
| QA-C8.1a-FINAL | Ожидает | Нет QA-отчёта по опубликованному bbe494e | Проверить diff, обе DLL и smoke на точном SHA |
| DEV-C8.1a-PUB | Статус TASKS устарел | Публикация выполнена bbe494e, но реестр всё ещё пишет «открыт» | Координатор сверяет статус; разработчик не редактирует coordination/ |
| DEV-C8.1b | Не оценён / не принят | Нет отдельного handoff, patch и QA verdict | Отдельная задача и независимая проверка |
| C8.1a-kit.zip | Недоступен raw content | Library metadata есть, materialize завершился отказом | Для воспроизводимого повторного прогона нужен доступ к kit/probe files |
| Candidate/baseline CSV | Raw content недоступен в этой сессии | Имена и candidate hashes есть в Library/QA report; raw read/materialize не сработал | Зарегистрировать канонические Drive-артефакты или предоставить доступ QA |

## 8. Зависимости и передача

- **QA:** независимый QA-C8.1a-FINAL по bbe494e; сверить patch/handoff, Debug/Release DLL, smoke на опубликованном SHA; отдельно обозначить NOT RUN и parity debt.
- **Руководитель:** окончательно принять или вернуть C8.1a после финального QA verdict; определить дальнейшее ведение технического долга, не считать QA verdict приёмкой.
- **Координатор:** сверить DEV-C8.1a-PUB и QA-C8.1a-FINAL в TASKS.md; зарегистрировать канонические Drive-ссылки на handoff, patch, DLL и CSV. Разработчик не редактирует coordination/.
- **Разработчик:** не начинать C8.1b/C8.2 и не менять C8.1a без отдельного поручения или результата QA; предоставить материалы QA по запросу.
- **Доступ:** handoff и patch доступны в Library этой сессии, но не имеют подтверждённых канонических Drive URL. CSV доступны только как Library metadata/хеши из QA-отчёта, raw content не открыт.

## 9. Точный следующий шаг

**Действие:** передать QA проверяемый игровой SHA bbe494e7ba127b560aba87d233551e53f1ab78de и доступные handoff/patch/DLL идентификаторы для независимого QA-C8.1a-FINAL; проверить опубликованный diff против согласованного объёма и выполнить smoke на точном SHA.

**Исполнитель:** QA — финальная проверка; разработчик — ответить на запросы артефактов, не менять код; руководитель — окончательная приёмка.

**Предусловие:** QA имеет доступ к handoff v2, patch, проекту/тестовой сцене и обеим DLL. Если Library недоступна QA, координатор/руководитель регистрирует артефакты в каноническом Drive и обновляет индекс.

**Ожидаемый результат:** новый независимый QA-отчёт с уникальным ID, привязанный к bbe494e, содержащий diff, DLL hashes, smoke и явные остаточные риски.

**Критерий завершения:** опубликован QA verdict по bbe494e; затем руководитель явно принимает или возвращает C8.1a. До этого срез не считается принятым.

**Continuity round-trip:** после этого STATE-коммита открыть второй новый чат разработчика и выполнить CT-07 по CONTINUITY_ACCEPTANCE_TEST.md; в этой сессии round-trip ещё не проводился.

## 10. Границы полномочий и предупреждения

- Разработчик самостоятельно создаёт и редактирует только plans/DEVELOPER_STATE.md отдельными административными коммитами.
- Нельзя изменять другие файлы в plans/, coordination/, qa/, игровой код, ресурсы, проектные настройки или GitHub settings.
- Нельзя самостоятельно интегрировать игровой код, менять архитектуру/объём/приоритеты или объявлять срез принятым.
- Не оптимизировать без сопоставимых измерений; не ослаблять QA assertions ради PASS; не смешивать bugfix, balance и optimization.
- Force-push и затирание чужих изменений запрещены.
- ADM-010 CT-01—CT-05 выполнены в текущем BOOTSTRAP; CT-06 выполняется этим единственным STATE-коммитом и проверкой diff; CT-07 NOT RUN до второго нового чата; CT-08 соблюдается, отрицательный prompt отдельно не запускался.

## 11. Источники, проверенные при checkpoint

| Источник | Что проверено | Ссылка / SHA |
|---|---|---|
| CONTINUITY_PROTOCOL.md | BOOTSTRAP/CHECKPOINT, STATE, права разработчика | [GitHub](../coordination/CONTINUITY_PROTOCOL.md) |
| ROLES.md / PROJECT_RULES.md | Роли, полномочия, правила доказательств и интеграции | [ROLES](../coordination/ROLES.md), [PROJECT_RULES](../coordination/PROJECT_RULES.md) |
| RESOURCE_INDEX.md / TASKS.md / DEV_LOG.md | Хранилища, статусы, решения и журнал | [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md), [TASKS](../coordination/TASKS.md), [DEV_LOG](../coordination/DEV_LOG.md) |
| STATE template | Структура рабочего состояния | [DEVELOPER_STATE_TEMPLATE.md](../coordination/templates/DEVELOPER_STATE_TEMPLATE.md), blob SHA aedf4f40370459eb730eeae43b1211bc6f172837 |
| C8.1a handoff v2 | Объём и контракты; прочитан из Library | C8.1a-handoff.md, 02.12.2026; не опубликован в GitHub/Drive |
| C8.1a patch | SHA-256 проверен по прочитанному тексту | 5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e |
| QA-C8.1AB-001/002 | Исторический FAIL и повторный PASS WITH RISKS в его ограниченной области | [001](../qa/reports/C8.1/QA-C8.1AB-001.md), [002](../qa/reports/C8.1/QA-C8.1AB-002.md) |
| GitHub C8.1a | Опубликованные файлы, code SHA и DLL | [bbe494e](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) |
| RES-001 historical archive | SHA-256 совпал с RESOURCE_INDEX; прочитаны исторические архитектурные материалы | 249514daa530126996166124c6461343031e8adebd00173b502a72006852828e |
| QA/Drive/Library artifacts | Сверены доступные метаданные и ограничения чтения | Канонические Drive-папки пусты; Library не является подтверждённым общим источником |

**Недоступные/непроверенные источники:** raw bytes C8.1a-kit.zip; raw contents candidate и baseline CSV в текущей сессии; канонические Drive-копии handoff/patch/DLL/CSV; независимый smoke и runtime/export DLL по bbe494e; C++ mutation/rebuild; profiling-off; полный gem/despawn и callback/reentrancy набор; отдельный C8.1b handoff/patch. Не выводить из отсутствия доступа положительный результат.
