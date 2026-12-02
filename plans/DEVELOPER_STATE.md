# DEVELOPER_STATE — рабочее состояние разработчика

**Дата CHECKPOINT:** 2026-12-03T00:30:13+03:00 (runner kit подготовлен после согласования руководителя)
**Роль / владелец:** программист и соавтор / разработчик  
**Разрешённый путь записи:** `plans/DEVELOPER_STATE.md` — только этот файл  
**Административный HEAD до STATE-коммита:** `9524013d02bd5ce319623c797b9a584e1d958a9c`
**Игровой SHA main:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**База исторического кандидата:** `e832a45983b37111b5a9b1c45a5c92f6fbca97cd`  
**SHA-256 патча:** `5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e`  
**Предыдущий STATE commit:** `a38ea3f6ddf29fcd383a2a9e42e6fa3996f4f77b`; blob до записи: `abbfaee9fd3dfcdfa5d016857da878ef50656f09`
**Commit этого CHECKPOINT:** сообщается координатору после публикации, diff и readback; самоссылочный SHA в файл не включается.

> CHECKPOINT после согласования метода QA-RELEASE-001 и подготовки runner kit. Игровой код/DLL не менялись; runtime/export NOT RUN; независимый QA verdict не выдавался. ADM-011 CLOSED; ADM-012 опубликована координатором.

## 1. Текущая позиция

- **C8.1a — Lifecycle & Separation Fix:** окончательно принят руководителем 02.12.2026 с независимым QA verdict **PASS WITH RISKS** на `bbe494e7ba127b560aba87d233551e53f1ab78de` (DEC-010, [DEV_LOG](../coordination/DEV_LOG.md), [TASKS v2.0](../coordination/TASKS.md), [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md)).
- Согласованный объём: QA-001/002, lifecycle regression test, native C++ и GDScript fallback. Не входит перенос поведения врагов _act, изменение баланса, спавна, оружия, камеры, сцен, профилирования или новая архитектура орды.
- C8.1b — отдельный срез, не оценён и не принят; отдельные handoff, согласование архитектуры/объёма/критериев, кандидат/patch, тесты, diff, независимый QA и решение руководителя обязательны. Объём не реконструировать догадками.
- DEC-001: завершить C8.1a/b, затем геймплей. DEV-C8.2 (пакетное движение/расталкивание) отложен до обоснования сопоставимыми измерениями, PERF-001 и явного решения руководителя. Обычная нагрузка руководителя arrows=0 без использующих параметр врагов — не дефект.

## 2. Активная задача

**QA-RELEASE-001 — в работе; изолированный runner kit подготовлен после согласования руководителем 03.12.2026.** Метод: настоящий Windows x86_64 Release export на чистом клоне игрового SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`, неизменённый `bin/horde_core.gdextension`, исходные Debug/Release DLL и игровой код. Подготовлен `QA-RELEASE-001-Runner-Kit.zip` (4 605 804 bytes, SHA-256 `59c893593b497571af36f36069e3d24ce89ac141a853e5be05fd284810336fcf`), 15 файлов: PowerShell runner, два test-only MainLoop launcher, исходная trace probe и шесть исторических B/C Debug baselines S3/S4. Runner включает Debug control, Release lifecycle positive/negative sensitivity, шесть Release trace, полный strict parity и проверку фактически загруженного DLL path/hash через `Get-Process -Module` (Process Monitor fallback). Пакет подготовлен статически; PowerShell/Godot/GDScript runtime не запускались. QA-RELEASE-001 runtime/export NOT RUN; независимого verdict нет.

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
| QA-RELEASE-001 Runner Kit | ZIP 4 605 804 bytes; SHA-256 `59c893593b497571af36f36069e3d24ce89ac141a853e5be05fd284810336fcf`; runner PS1 SHA-256 `37add4b15747bdcacb342a32be704d4f50e0547f9c64245c7faef5f9a8f6270e`; probe SHA-256 `df40c3a4b4df3c7863b21a0e2373251b2c5c1d901a5f656d2f1bd92e9240af12` | Подготовлен статически, 15 файлов, не исполнен; передан руководителю в чате; не GitHub/Drive |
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

**В этой сессии:** GitHub HEAD/compare и BOOTSTRAP по TASKS v2.0; чтение lifecycle test, .gdextension, MainLoop/export settings, исходных trace runners и S3/S4; извлечение и SHA-проверка исходной trace probe и шести исторических Debug baseline traces; подготовка Runner Kit, его ZIP и файловых хешей — выполнены. Статическая проверка структуры PowerShell script выполнена. PowerShell parser/runtime, Godot import/export, Debug smoke, Release runtime, Get-Process module proof, lifecycle, traces и сравнения на Release — NOT RUN. DLL bytes повторно не хешировались в этом окружении. Новый QA verdict не выдавался.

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
| QA-RELEASE-001 | В работе; метод согласован 03.12.2026, runner kit подготовлен; runtime/export NOT RUN | Руководитель запускает локальный runner на Windows/Godot 4.6.3; QA независимо проверяет evidence и выпускает verdict |
| QA-NATIVE-001 | OPEN; C++ mutation/rebuild NOT RUN | Разработчик + QA: изолированная C++ мутация, пересборка, целевой FAIL и restored PASS |
| PERF-C8.1a | OPEN; separation +16,9% при 3000 | Руководитель + разработчик, QA проверяет: RAMP 2000/3000, идентичные сцены, baseline raw CSV, scene diff/hash, mean/P99/max/separation |
| QA-LIFECYCLE-001 | OPEN; полное покрытие отсутствует | Разработчик + QA: per-target gem/drop и callback/reentrancy assertions по согласованному handoff |
| DOC-001 | Частично выполнена | Координатор + разработчик: сверка README и технической документации; запись только по отдельному разрешению |
| DEV-C8.1b / QA-C8.1b-FINAL | Не оценён / не принят | Отдельное поручение, согласованный объём и архитектура, handoff, patch/build/test evidence, независимый QA, решение руководителя |
| DEV-C8.2 | Отложен | PERF-001, измерения и явное решение руководителя; не начинать |

Эти задачи не отменяют принятие C8.1a. QA-001/002 не переоткрывать без новых фактов.

## 8. Зависимости и передача

- Координатор: канонический статус QA-RELEASE-001/DOC-001, регистрация итоговых milestone archives; ADM-011 CLOSED, ADM-012 документально CLOSED; не изменяет STATE разработчика.
- Руководитель: согласовал метод QA-RELEASE-001; следующий шаг — локально выполнить runner kit на Windows x86_64 с Godot 4.6.3 Editor и совпадающими export templates, передать QA evidence ZIP. Интеграция игрового кода и окончательная приёмка остаются за руководителем.
- QA: независимо проверить Release module proof, lifecycle, шесть trace, strict parity и отсутствие новых регрессий; выпустить отдельный QA-RELEASE-001 report. Strict parity не ослаблять.
- Разработчик: подготовил Runner Kit и передал его руководителю в чате; сопровождает runner при необходимости. Не начинает C8.1b, C8.2, DEBT-QA-003 или игровые исправления в рамках QA-RELEASE-001. Новых игровых артефактов нет.

## 9. Точный следующий шаг

**Действие:** руководитель распаковывает QA-RELEASE-001-Runner-Kit.zip и запускает Run-QA-RELEASE-001.ps1 в 64-bit PowerShell 5.1+ на Windows x86_64 с Godot 4.6.3 Editor executable и установленными Windows Desktop export templates той же версии. Пример команды находится в README-RU.md. Runner клонирует чистый bbe494e, проверяет Release DLL SHA/size, выполняет Debug control, экспортирует два настоящих Release EXE через application/run/main_loop_type, проверяет загруженный DLL path/hash через Get-Process -Module, выполняет lifecycle positive/negative sensitivity и шесть Release trace (Mixed/Pack/Mortal × Native/GDScript). Сравнение полных B/C traces строгое; исторические QA-003 baselines включены. Если module enumeration недоступен, запустить с -AllowProcMonFallback и собрать PML/CSV; без этого доказательства Release load остаётся BLOCKED.

**Предусловие:** Godot 4.6.3 Editor и совместимые export templates; Git; 64-bit PowerShell; свободное место и доступ к GitHub. Все временные скрипты, настройки и preset создаются только внутри отдельного clone; project.godot восстанавливается побайтно. Runner не меняет GitHub, игровые исходники или опубликованные DLL.

**Ожидаемые артефакты:** QA-RELEASE-001-evidence.zip, report.json, metadata.json, comparisons.json, полные stdout/stderr/Godot logs, шесть Release traces, module proof/PML, исходные и экспортные DLL hashes, project variants, git status/diff. Передать полный архив QA и координатору.

**Критерий:** runner status не является QA verdict. PASS/FAIL/BLOCKED/NOT RUN присваивает независимый QA по полным доказательствам. Строгая cross-backend parity не фильтруется; известная QA-003 сигнатура остаётся FAIL/accepted debt, новое расхождение требует разбора. C8.1a принят; QA-RELEASE-001 остаётся OPEN до независимого отчёта. C8.1b/C8.2/QA-003 не начинать.

## 10. Границы полномочий

Только plans/DEVELOPER_STATE.md отдельным административным коммитом. Не менять исходники, DLL, сцены, настройки, технические планы, TASKS, DEV_LOG, QA-отчёты и чужие STATE. Не интегрировать игровой код и не менять архитектуру/объём/приоритеты без отдельного согласования. Не ослаблять QA assertions. Force-push и затирание чужих изменений запрещены. Полномочия организационные, не техническая ACL. Исторические CT-результаты сохранены в Git; этот CHECKPOINT не повторяет испытание ADM-010.

## 11. Milestone archive checkpoint

- **Milestone ID / дата:** QA-RELEASE-001 / 2026-12-03; задача остаётся OPEN, Release runtime NOT RUN.
- **Статус роли:** READY — runner package создан и передан руководителю в чате; это не archive PASS и не завершённый milestone.
- **Package ID / manifest link:** не назначен; оформить в Drive manifest при milestone archive checkpoint.
- **Drive folder / file IDs:** загрузки нет. Целевой путь по RESOURCE_INDEX: 03_DEVELOPMENT/Handoffs; новые папки и sharing не менялись.
- **Файлы:** QA-RELEASE-001-Runner-Kit.zip, 4 605 804 bytes, SHA-256 59c893593b497571af36f36069e3d24ce89ac141a853e5be05fd284810336fcf; связь — game SHA bbe494e.
- **Проверка bytes:** локальный ZIP создан и повторно прочитан; SHA-256 подтверждён в активном контейнере. Uploaded bytes не проверялись, так как Drive upload отложен до завершения QA-RELEASE-001.
- **Исключения/блокеры:** PowerShell/Godot/GDScript не запускались; package statically prepared only. При закрытии milestone developer archives the runner package and unique technical evidence to approved Drive folder, prepares role manifest and sends it to coordinator. Coordinator registration PENDING.

## 12. Источники, проверенные при checkpoint

| Источник (на HEAD до записи) | Blob SHA / назначение |
|---|---|
| [TASKS v2.0](../coordination/TASKS.md) | `a12985f3fa560a847f25ea04bc8ceb352aa9dcc5` — canonical registry; ADM-011 CLOSED, ADM-012 documentarily CLOSED, QA-RELEASE-001 OPEN |
| [DEV_LOG](../coordination/DEV_LOG.md) | `b496c90d05e8f4388e695aed58629b0d6c5af704` — DEC-011/ADM-012 and prior decisions |
| [COORDINATOR_STATE](../coordination/COORDINATOR_STATE.md) | `c2f8b231794c4a26532c5320a5ba6a995f0f9e78` — coordinator snapshot; older HEAD than current main |
| [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md) | `8f9bb0e3d4405c05f039b8246e136da09f617bb7` — финальный verdict, состав, доказательства и NOT RUN |
| [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md) | `45f11d545a1f76ad20882f9cf0cb445e1563fbe8` — BOOTSTRAP/CHECKPOINT/archive |
| [DEVELOPER_STATE_TEMPLATE](../coordination/templates/DEVELOPER_STATE_TEMPLATE.md) | `9359038bec6a38075f5232643db75b6434423cba` — approved STATE and archive fields |
| [ROLES](../coordination/ROLES.md) / [PROJECT_RULES](../coordination/PROJECT_RULES.md) | `603e2065bf0ba6840f4cb444e64de2cfe8953eb1` / `fb9ddd03103a5ceb79f3ec5b7f4bae8968ccbf41` — полномочия |
| [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md) | `3815ac530b2ce514ed8f4f14f50856ac6cfff0f1` — Drive folder locations and archive workflow |
| [MILESTONE_ARCHIVE_PROTOCOL](../coordination/MILESTONE_ARCHIVE_PROTOCOL.md) | `4250c4a7ba0160333816e6f9ceb10c955f3d2570` — role-owned archive after milestone completion |
| [horde_core.gdextension](../bin/horde_core.gdextension) | `3cafcaca13ebd28d04409b55cc4f1c471786d004` — unchanged release/debug selection |
| [lifecycle_parity_test.gd](../scripts/debug/lifecycle_parity_test.gd) | `9fac4dca4103c860c1bdf95a3e5ebc82d2192c9a` — exact test inherited by Release launcher |
| [project.godot](../project.godot) | `d8fd8d9164d579398d0777c2d61a688266d166a3` — original settings, test copy only |
| [Предыдущий DEVELOPER_STATE](https://github.com/Vskurilov/goblin-survivors/blob/a38ea3f6ddf29fcd383a2a9e42e6fa3996f4f77b/plans/DEVELOPER_STATE.md) | `abbfaee9fd3dfcdfa5d016857da878ef50656f09` — previous QA-RELEASE-001 preparation checkpoint |

**Не перепроверено в этом CHECKPOINT:** PowerShell parser/runtime, Godot/GDScript import, export templates, Debug/Release runtime, loaded module proof, Release smoke/lifecycle/traces, new QA verdict, uploaded Drive bytes. Сырые baseline CSV/scene diffs и C8.1b handoff не открывались. Runner package не загружен в Drive; архивирование отложено до завершения milestone. Следующий BOOTSTRAP сверяет HEAD и игровой SHA отдельно.
