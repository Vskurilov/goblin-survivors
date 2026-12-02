# DEVELOPER_STATE — рабочее состояние разработчика

**Дата CHECKPOINT:** 2026-12-02T23:37:00+03:00 (время поручения QA-RELEASE-001)
**Роль / владелец:** программист и соавтор / разработчик  
**Разрешённый путь записи:** `plans/DEVELOPER_STATE.md` — только этот файл  
**Административный HEAD до STATE-коммита:** `520489f0b72778bfd168f2822725267738bede42`
**Игровой SHA main:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**База исторического кандидата:** `e832a45983b37111b5a9b1c45a5c92f6fbca97cd`  
**SHA-256 патча:** `5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e`  
**Предыдущий STATE commit:** `16561080b4454ce3364317bcba442cca62ef503f`; blob до записи: `4fc4e72af3544805ba28e630000a09eafebfd8bc`
**Commit этого CHECKPOINT:** сообщается координатору после публикации, diff и readback; самоссылочный SHA в файл не включается.

> CHECKPOINT подготовки процедуры QA-RELEASE-001; не новый игровой или QA verdict. ADM-011 закрыта. Временный launcher/preset и экспорт только предложены; выполнение ожидает отдельного согласования руководителя.

## 1. Текущая позиция

- **C8.1a — Lifecycle & Separation Fix:** окончательно принят руководителем 02.12.2026 с независимым QA verdict **PASS WITH RISKS** на `bbe494e7ba127b560aba87d233551e53f1ab78de` (DEC-010, [DEV_LOG](../coordination/DEV_LOG.md), [TASKS v1.9](../coordination/TASKS.md), [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md)).
- Согласованный объём: QA-001/002, lifecycle regression test, native C++ и GDScript fallback. Не входит перенос поведения врагов _act, изменение баланса, спавна, оружия, камеры, сцен, профилирования или новая архитектура орды.
- C8.1b — отдельный срез, не оценён и не принят; отдельные handoff, согласование архитектуры/объёма/критериев, кандидат/patch, тесты, diff, независимый QA и решение руководителя обязательны. Объём не реконструировать догадками.
- DEC-001: завершить C8.1a/b, затем геймплей. DEV-C8.2 (пакетное движение/расталкивание) отложен до обоснования сопоставимыми измерениями, PERF-001 и явного решения руководителя. Обычная нагрузка руководителя arrows=0 без использующих параметр врагов — не дефект.

## 2. Активная задача

**QA-RELEASE-001 — в работе, подготовка процедуры (TASKS v1.9).** Руководитель согласовал переход 02.12.2026. BOOTSTRAP выполнен; ADM-011 CLOSED/PASS по TASKS/DEV_LOG. Предлагаемая процедура: настоящий Windows x86_64 Release export на чистой отдельной копии bbe494e с неизменённым .gdextension, обеими исходными DLL и неизменёнными игровыми скриптами; временные launcher, пустая стартовая сцена и export preset только после согласования. Runtime NOT RUN.

| ID | Статус |
|---|---|
| DEV-C8.1a / DEV-C8.1a-PUB | CLOSED — функциональный объём принят; состав 10 файлов и обе DLL подтверждены финальным QA |
| QA-C8.1a-FINAL / QA-DOC-C8.1a-FINAL | CLOSED — отчёт и QA index опубликованы коммитом `a32db8975df3b181dc5d59d36eb39c84db33a200` |
| QA-001 / QA-002 | CLOSED; не переоткрывать без нового воспроизведения |
| QA-C8.1AB | По C8.1a завершена; C8.1b выделен отдельно |
| ADM-011 | CLOSED / PASS; координатор сверил оба STATE, итог `502a7c8febdc5ac58f0334dbcca7f1207f626c26` |
| ADM-010 / ADM-006 | CLOSED — преемственность трёх ролей и первый финальный независимый QA-отчёт |
| DOC-001 | Частично выполнена; TASKS/DEV_LOG и QA index синхронизированы; корневая/экспортная README и технические документы требуют сверки |
| DEV-C8.1b / QA-C8.1b-FINAL | Не оценён, не принят; отдельный QA не начинался |
| DEV-C8.2 | Отложен до измерений и решения руководителя |

Остаточные задачи — раздел 7.

## 3. Последняя завершённая контрольная точка

- [Игровой коммит C8.1a](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de), родитель `5fbc6f1d800a3d097665b421dc4107f904838bcd`. Приёмка DEC-010 зарегистрирована [36afa5d](https://github.com/Vskurilov/goblin-survivors/commit/36afa5d220358313aa236f0921d35bbf069f5e87); финальный QA опубликован [a32db89](https://github.com/Vskurilov/goblin-survivors/commit/a32db8975df3b181dc5d59d36eb39c84db33a200); TASKS v1.7 и DEV_LOG синхронизированы [d0743a6](https://github.com/Vskurilov/goblin-survivors/commit/d0743a608f2a603d67c00031b6ee6beef3007192).
- [Compare game → main](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...520489f0b72778bfd168f2822725267738bede42): 62 ahead / 0 behind, 16 административных/QA путей; игровой diff после C8.1a пуст. TASKS v1.9 и координаторский STATE подтверждают QA-RELEASE-001.
- ADM-010 закрыта: CT-01—CT-08 всех трёх ролей пройдены в предыдущих сессиях; [закрывающий коммит](https://github.com/Vskurilov/goblin-survivors/commit/cf855cc4e0279bce879a257e65d5dc53f66e77b9). В этой сессии CT не запускались.
- В текущем BOOTSTRAP прочитаны TASKS v1.9, DEV_LOG, COORDINATOR_STATE, RESOURCE_INDEX, DEVELOPER_STATE, FINAL, правила/протокол и игровой код на bbe494e. Устаревший статус ADM-011 в прежнем STATE заменён каноническим CLOSED. Анализ .gdextension, lifecycle test, Horde/ Shots native guards, C++ bindings, stress CLI, export template restrictions Godot 4.6 выполнен статически.

Состав игрового коммита (по финальному QA, не изменения этого CHECKPOINT):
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

## 4. Архитектура и контракты

- Базовая архитектура проекта: Horde хранит врагов строками в массивах; горячие вычисления выполняет native C++ HordeCore; GDScript fallback сохраняется. Shots имеет native и GDScript пути. Исторические основания прочитаны в RES-001: plans/stage3_horde_architecture.md, plans/stage3_native_core_handoff.md и work/stage3/README.md. Для C8.1a первоисточник объёма — handoff v2.
- **QA-001:** при нулевом расстоянии между совпавшими телами задаётся устойчивое ненулевое направление расталкивания; формула для ненулевых расстояний и ограничение скорости сохраняются; замороженные враги остаются участниками расталкивания; RNG не вводится.
- **QA-002:** доступность цели отделена от факта смерти: неактивная цель включает умершую или удалённую; удаление немедленно исключает цель из запросов/попаданий; target revision инвалидирует уже выбранные цели; поколение строки сохраняется до retire. Совместимость с более старой DLL учитывается через lifecycle version/fallback.
- Сохранены Inspector/resources и существующий GDScript fallback. Сцены и баланс в коммите C8.1a не менялись.
- **QA-003:** историческое расхождение порядка retire/hit и повторного использования row IDs между C++ и GDScript существовало до C8.1a. Оно вынесено в отдельный техдолг; строгая parity-проверка остаётся включённой и красной. Не объявлять parity PASS и не отключать assertions.

По финальному QA: coincident push конечный, ненулевой, антисимметричный. Для настоящей смерти сохраняется контракт одного gem при наличии ресурса, при despawn — ноль; безопасные callbacks/reentrancy обязательны, полный набор assertions ещё не подтверждён. Не менять порядок событий, формулы, RNG, сигналы, Inspector/resources и fallback без согласования. Не смешивать bugfix, balance и optimization. Исторический QA-003 не исправляется скрытно в другом срезе.

## 5. Техническая база и артефакты

| Артефакт | SHA / версия | Статус и расположение |
|---|---|---|
| C8.1a published | `bbe494e7ba127b560aba87d233551e53f1ab78de` | [GitHub](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) — принят |
| C8.1a-lifecycle-separation.patch | SHA-256 `5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e` | Исторически прочитан и хеширован разработчиком из Library; не отдельный файл GitHub; [Patches](https://drive.google.com/drive/folders/1cu80UXUyC4CmGuwsKHzR3Weihtmiqcfx) — папка, не ссылка на файл |
| C8.1a-handoff.md | v2, 02.12.2026, 24 753 bytes | Исторически прочитан из Library; не отдельный файл GitHub; [Handoffs](https://drive.google.com/drive/folders/1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d) — папка, не ссылка на файл |
| Debug DLL | SHA-256 `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e` | 435 200 bytes; Git blob `4dd52e3fcd57a09eb513d83686cbb7737b810174`; подтверждено прежним QA |
| Release DLL | SHA-256 `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2` | 401 920 bytes; Git blob `b4a1fa88a4b4e19f35a062ed99338b22111ec1af`; runtime/export NOT RUN |
| C8.1a-kit.zip | 70 084 bytes по Library metadata | Raw bytes ранее не удалось materialize |
| S1–S4, candidate CSV | Полные имена и SHA-256 в [QA-C8.1a-FINAL §5](../qa/reports/C8.1/QA-C8.1a-FINAL.md) | Исторические доказательства локального кандидата; не открывались повторно |
| Baseline CSV, scene diffs | [QA-C8.1AB-002](../qa/reports/C8.1/QA-C8.1AB-002.md), [CSV folder](https://drive.google.com/drive/folders/1S4troO6WCvaVlFqJ-JPUxQcsGUzvvtO2) | Raw baseline и точные scene hashes/diffs не подтверждены финальным QA |
| RES-001 | SHA-256 `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e` | [Исторический архив](https://drive.google.com/file/d/1Ti6WXBs8owaL-mYvWN7fS3FtFDO_IG3Z/view?usp=drivesdk); [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md); не переоткрывался |

Идентичность SHA DLL не доказывает воспроизводимость сборки из исходников. В этой сессии проверены локальные копии handoff v2 (24 753 байта, SHA-256 e98a5508b0387120e1101fcf83a5b83e7c24aeffd008549baeabbaf2440e5fdc), patch (SHA совпал), kit (70 084 bytes, CRC OK, SHA-256 fdfbeecbf44d33a5d86bc6c2105b7d85a1f5d33b3ec03a9ec20e85eaa8ac3e23), S1–S4 (SHA совпали с FINAL). Все семь reference blob SHA совпадают с bbe494e. В run_parity_diagnostic.py и run_parity_remaining.py найдена одинаковая исходная диагностическая проба SHA-256 df40c3a4b4df3c7863b21a0e2373251b2c5c1d901a5f656d2f1bd92e9240af12 (19 177 bytes); прежние runner рассчитаны на e832a45+patch, не запускать их напрямую на bbe494e. RES-001: Drive metadata и локальный SHA совпадают; повторное скачивание не требуется. Drive Patches/Handoffs/DLL/Logs/Traces/Reports вернули пустые списки; канонические ссылки на отдельные C8.1a материалы не найдены, локальная доступность подтверждена; координатору зарегистрировать при архивировании. GitHub tree подтверждает наличие двух DLL и размеры; новые SHA-256 байтов DLL в этой сессии не вычислялись.

## 6. Проверки и измерения

**В этой сессии:** GitHub HEAD/compare, документальная и статическая сверка исходников, локальных хешей patch/kit/handoff/S1–S4 и Drive metadata — выполнены. Подготовлена процедура QA-RELEASE-001. Godot, экспорт, запуск Debug/Release, smoke/lifecycle, trace, C++ mutation/rebuild, замеры, повторное хеширование DLL и CSV — NOT RUN. Новый verdict не выдавался.

**Исторические результаты независимого QA (не новые тесты):** [001](../qa/reports/C8.1/QA-C8.1AB-001.md), [002](../qa/reports/C8.1/QA-C8.1AB-002.md), [FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md). QA-C8.1AB-002 — PASS WITH RISKS только для e832a45 + patch. Финальный QA — отдельный PASS WITH RISKS по bbe494e: статическая сверка состава/объёма и DLL, предыдущие функциональные материалы, решение руководителя. Не переносить факт запуска локального кандидата на чистый bbe494e.

| Проверка | Исторический результат / ограничение |
|---|---|
| Smoke S1 | 2/2 PASS на локальном patched worktree, Debug DLL с тем же SHA; не свежий запуск bbe494e |
| S2–S4, A/B и D/C | Mixed Horde, Dense Pack, Player Death: старый/новый внутри каждого backend совпали; QA-001/002 исправлены |
| Strict B/C parity | NOT PASS — историческое расхождение retire/hit и row IDs; assertions активны и красные |
| Mutation S2 | break-coincident, break-contact-mask, break-revision, break-retire-clear обнаружены; restored PASS; GDScript/bridge only, не C++ |
| RAMP | Mean 100/500/1000/2000/3000: baseline 2,033/3,926/6,062/10,269/14,668 → candidate 1,972/3,777/5,996/10,437/14,983 мс; 3000 P99 32,703, max 39,180 мс; separation +8,1/+13,4/+16,9% при 1000/2000/3000 (+0,255 мс при 3000) |
| PROJECTILES | Mean +1,5…+2,9%; 1000 arrows — 13 000 fired, corpse_hits/dead_shots/orphans=0 |
| MASS_DEATH | Два повторных native-on по 500 смертей: mean 3,950/3,946 мс, +3,1% к сообщённому baseline; deaths=kills, xp_lost=0, corpse_hits/dead_shots/orphans=0; ранний пик не повторился |

Историческая среда по FINAL: ПК руководителя, Windows 10, i5-9400F, RTX 4060, Godot 4.6.3, Mobile/D3D12, окно 1280×720 / viewport 640×360, seed 7, 60 physics ticks/s. Candidate profiling=true, profiling-off не предоставлен; baseline raw CSV и точные scene diffs/hashes не перепроверены. Среднее ниже 16,67 мс не означает стабильные 60 FPS; производительность не сертифицирована на других платформах. Прогнозов новых ускорений нет.

## 7. Открытые вопросы, дефекты и технический долг

| ID | Статус / факт | Следующее действие и владелец |
|---|---|---|
| DEBT-QA-003 | OPEN, принятый исторический техдолг; strict parity NOT PASS | Отдельный handoff и согласование, подтверждённый parity результат; разработчик + QA; не отключать assertions |
| QA-RELEASE-001 | В работе; процедура предложена, выполнение не согласовано; runtime/export NOT RUN | Руководитель согласует изолированные тестовые изменения и запускает; QA проверяет доказательства |
| QA-NATIVE-001 | OPEN; C++ mutation/rebuild NOT RUN | Разработчик + QA: изолированная C++ мутация, пересборка, целевой FAIL и restored PASS |
| PERF-C8.1a | OPEN; separation +16,9% при 3000 | Руководитель + разработчик, QA проверяет: RAMP 2000/3000, идентичные сцены, baseline raw CSV, scene diff/hash, mean/P99/max/separation |
| QA-LIFECYCLE-001 | OPEN; полное покрытие отсутствует | Разработчик + QA: per-target gem/drop и callback/reentrancy assertions по согласованному handoff |
| DOC-001 | Частично выполнена | Координатор + разработчик: сверка README и технической документации; запись только по отдельному разрешению |
| DEV-C8.1b / QA-C8.1b-FINAL | Не оценён / не принят | Отдельное поручение, согласованный объём и архитектура, handoff, patch/build/test evidence, независимый QA, решение руководителя |
| DEV-C8.2 | Отложен | PERF-001, измерения и явное решение руководителя; не начинать |

Эти задачи не отменяют принятие C8.1a. QA-001/002 не переоткрывать без новых фактов.

## 8. Зависимости и передача

- Координатор: регистрация канонических артефактов, статуса подготовки QA-RELEASE-001 и DOC-001; ADM-011 уже закрыта; не изменяет STATE разработчика.
- Руководитель: определяет очередность остаточных задач и C8.1b, предоставляет Windows/Godot runtime при необходимости, утверждает отдельную архитектуру и критерии до реализации; интеграция игрового кода и окончательная приёмка за ним.
- QA: независимый запуск и заключение по отдельным QA-задачам, строгая parity сохраняется.
- Разработчик: тестовая поддержка и материалы по согласованному поручению; не начинает C8.1b, C8.2, DEBT-QA-003 или иные исправления в рамках QA-RELEASE-001. Новых игровых артефактов нет.

## 9. Точный следующий шаг

**Действие:** руководитель согласует предложенный изолированный метод QA-RELEASE-001. Только после согласования создаётся свежая отдельная копия bbe494e, выполняется чистый Debug smoke, готовятся временные test-only main loop launcher(s), пустая сцена и Windows Desktop export preset. Обычный редакторский запуск не доказательство Release; в Godot 4.6 стандартный export template может не поддерживать CLI --script/--scene. Использовать настоящий --export-release, неизменённый bin/horde_core.gdextension, без пересборки/переименования/подмены DLL. Изолировать user data. До/после — SHA-256 DLL, diff исходников; в export каталоге только Release horde DLL. Фактический Load Image подтверждать Windows Process Monitor по PID процесса, пути DLL и SUCCESS, хеш загруженного файла; test launcher проверяет release=true, debug=false, editor=false, HordeCore/ ShotsCore и lifecycle_version=1. Сохранить неизменённый lifecycle test, его exit code/marker и строгие проверки. Трассы mixed/pack/mortal на release native и контрольном fallback по прежним точным параметрам, сравнить сырые данные с историческими Debug B/C; строгую cross-backend parity не ослаблять, QA-003 NOT PASS/accepted debt. При расхождениях — независимая оценка, а не автоматическое оправдание.

**Предусловия:** Windows x86_64, Godot 4.6.3 и совпадающие export templates, место для изолированной копии, Process Monitor или эквивалентное доказательство загрузки, доступ к исходной пробе и сырым S3/S4. Запуск и экспорт пока NOT RUN; в контейнере Godot и PowerShell не обнаружены. Временные файлы ещё не созданы.

**Ожидаемые артефакты:** полный SHA, исходные и экспортные хеши DLL, версия/параметры, preset и diff test-only, исходники launcher/probe, команды/exit/timeout/PID, import/export/runtime logs, module load evidence, полные trace и строгие сравнения, ограничения и ошибки. Передать QA и координатору ссылки/хеши.

**Критерий:** PASS только после доказанного Release runtime, native Horde/ Shots в native ветке, lifecycle assertions и отсутствия новых расхождений в согласованных проверках. Strict cross-backend сохраняет FAIL на подтверждённом QA-003, не превращать его в PASS. FAIL — воспроизводимое нарушение; BLOCKED — нет среды/доказательств/неясное расхождение; NOT RUN — тест не выполнялся. Итоговый verdict и отчёт — независимый QA, не разработчик. C8.1a принят; C8.1b/C8.2/QA-003 не начинать.

## 10. Границы полномочий

Только plans/DEVELOPER_STATE.md отдельным административным коммитом. Не менять исходники, DLL, сцены, настройки, технические планы, TASKS, DEV_LOG, QA-отчёты и чужие STATE. Не интегрировать игровой код и не менять архитектуру/объём/приоритеты без отдельного согласования. Не ослаблять QA assertions. Force-push и затирание чужих изменений запрещены. Полномочия организационные, не техническая ACL. Исторические CT-результаты сохранены в Git; этот CHECKPOINT не повторяет испытание ADM-010.

## 11. Источники и проверяемость

| Источник (на HEAD до записи) | Blob SHA / назначение |
|---|---|
| [TASKS v1.9](../coordination/TASKS.md) | `338c2eaf4932432417f0272c6b16f0370e3c0a54` — QA-RELEASE-001, ADM-011 CLOSED |
| [DEV_LOG](../coordination/DEV_LOG.md) | `6d35f1ba64538bbc7e9d5de024c3d191b70f5fef` — DEC-001, DEC-010, закрытие ADM-011, согласованный переход |
| [COORDINATOR_STATE](../coordination/COORDINATOR_STATE.md) | `3a99c2eb14f26c58e9be7d147de43a0aa6c96453` — QA-RELEASE-001 |
| [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md) | `8f9bb0e3d4405c05f039b8246e136da09f617bb7` — финальный verdict, состав, доказательства и NOT RUN |
| [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md) | `f2cc5c37fdd2f38d55a8015edcac4a343d5885e2` — CHECKPOINT |
| [DEVELOPER_STATE_TEMPLATE](../coordination/templates/DEVELOPER_STATE_TEMPLATE.md) | `aedf4f40370459eb730eeae43b1211bc6f172837` — структура |
| [ROLES](../coordination/ROLES.md) / [PROJECT_RULES](../coordination/PROJECT_RULES.md) | `603e2065bf0ba6840f4cb444e64de2cfe8953eb1` / `fb9ddd03103a5ceb79f3ec5b7f4bae8968ccbf41` — полномочия |
| [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md) | `a66e02d96d5e4e669cd855c6e7b8b86424e3736c` — навигация |
| [Предыдущий DEVELOPER_STATE](https://github.com/Vskurilov/goblin-survivors/blob/16561080b4454ce3364317bcba442cca62ef503f/plans/DEVELOPER_STATE.md) | `4fc4e72af3544805ba28e630000a09eafebfd8bc` — предыдущий CHECKPOINT ADM-011 |

**Не перепроверено в этом CHECKPOINT:** runtime, экспорт, сборки, измерения, полное покрытие, байты DLL, baseline CSV/scene diffs, C8.1b handoff. Канонические Drive-папки проверены, нужные C8.1a файлы не найдены. Следующий BOOTSTRAP сверяет HEAD и игровой SHA отдельно.
