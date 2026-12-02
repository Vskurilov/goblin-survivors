# DEVELOPER_STATE — рабочее состояние разработчика

**Дата CHECKPOINT:** 2026-12-02T23:23:00+03:00 (время поручения)  
**Роль / владелец:** программист и соавтор / разработчик  
**Разрешённый путь записи:** `plans/DEVELOPER_STATE.md` — только этот файл  
**Административный HEAD до STATE-коммита:** `194a04f9d9a0f5947a067328114b635cc3d8f368`  
**Игровой SHA main:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**База исторического кандидата:** `e832a45983b37111b5a9b1c45a5c92f6fbca97cd`  
**SHA-256 патча:** `5077bc7280fc6c253ab3c8bd944a72f75b6fef17cf9c7f5a8f8374b7f602661e`  
**Предыдущий STATE commit:** `18d4bfa684957d3af989735f18241dc4f2b3ddc5`; blob до записи: `dde98403b6df2600764be9112c042e68e61be3ad`  
**Commit этого CHECKPOINT:** сообщается координатору после публикации, diff и readback; самоссылочный SHA в файл не включается.

> Актуальный снимок по ADM-011, не новый implementation checkpoint или QA verdict. Исторические снимки и CT-01—CT-08 сохранены в Git по предыдущему STATE commit; устаревшие статусы заменены по более поздним первоисточникам.

## 1. Текущая позиция

- **C8.1a — Lifecycle & Separation Fix:** окончательно принят руководителем 02.12.2026 с независимым QA verdict **PASS WITH RISKS** на `bbe494e7ba127b560aba87d233551e53f1ab78de` (DEC-010, [DEV_LOG](../coordination/DEV_LOG.md), [TASKS v1.7](../coordination/TASKS.md), [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md)).
- Согласованный объём: QA-001/002, lifecycle regression test, native C++ и GDScript fallback. Не входит перенос поведения врагов _act, изменение баланса, спавна, оружия, камеры, сцен, профилирования или новая архитектура орды.
- C8.1b — отдельный срез, не оценён и не принят; отдельные handoff, согласование архитектуры/объёма/критериев, кандидат/patch, тесты, diff, независимый QA и решение руководителя обязательны. Объём не реконструировать догадками.
- DEC-001: завершить C8.1a/b, затем геймплей. DEV-C8.2 (пакетное движение/расталкивание) отложен до обоснования сопоставимыми измерениями, PERF-001 и явного решения руководителя. Обычная нагрузка руководителя arrows=0 без использующих параметр врагов — не дефект.

## 2. Активная задача

**ADM-011 — OPEN в TASKS v1.7.** Разработчик выполняет свой CHECKPOINT; критерий ролевой части — отдельный STATE-коммит, единственный изменённый путь и readback. Координатор проверяет оба ролевых STATE и закрывает ADM-011 в реестре. Разработчик не редактирует реестр.

| ID | Статус |
|---|---|
| DEV-C8.1a / DEV-C8.1a-PUB | CLOSED — функциональный объём принят; состав 10 файлов и обе DLL подтверждены финальным QA |
| QA-C8.1a-FINAL / QA-DOC-C8.1a-FINAL | CLOSED — отчёт и QA index опубликованы коммитом `a32db8975df3b181dc5d59d36eb39c84db33a200` |
| QA-001 / QA-002 | CLOSED; не переоткрывать без нового воспроизведения |
| QA-C8.1AB | По C8.1a завершена; C8.1b выделен отдельно |
| ADM-010 / ADM-006 | CLOSED — преемственность трёх ролей и первый финальный независимый QA-отчёт |
| DOC-001 | Частично выполнена; TASKS/DEV_LOG и QA index синхронизированы; корневая/экспортная README и технические документы требуют сверки |
| DEV-C8.1b / QA-C8.1b-FINAL | Не оценён, не принят; отдельный QA не начинался |
| DEV-C8.2 | Отложен до измерений и решения руководителя |

Остаточные задачи — раздел 7.

## 3. Последняя завершённая контрольная точка

- [Игровой коммит C8.1a](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de), родитель `5fbc6f1d800a3d097665b421dc4107f904838bcd`. Приёмка DEC-010 зарегистрирована [36afa5d](https://github.com/Vskurilov/goblin-survivors/commit/36afa5d220358313aa236f0921d35bbf069f5e87); финальный QA опубликован [a32db89](https://github.com/Vskurilov/goblin-survivors/commit/a32db8975df3b181dc5d59d36eb39c84db33a200); TASKS v1.7 и DEV_LOG синхронизированы [d0743a6](https://github.com/Vskurilov/goblin-survivors/commit/d0743a608f2a603d67c00031b6ee6beef3007192).
- [Compare game → main](https://github.com/Vskurilov/goblin-survivors/compare/bbe494e7ba127b560aba87d233551e53f1ab78de...194a04f9d9a0f5947a067328114b635cc3d8f368): 57 коммитов вперёд, 0 назад; 16 путей только coordination/, ролевые STATE и QA-документация; игровых файлов в diff нет. Первоначальный HEAD `dc54c57d1d9ae81b8c3f9b21f064302ed41a94d1` изменился в ходе подготовки: проверен отдельный diff QA STATE-коммита до `194a04f9d9a0f5947a067328114b635cc3d8f368` (только qa/QA_STATE.md); developer blob не изменился. Запись выполняется на новой точке, чужие изменения не затираются.
- ADM-010 закрыта: CT-01—CT-08 всех трёх ролей пройдены в предыдущих сессиях; [закрывающий коммит](https://github.com/Vskurilov/goblin-survivors/commit/cf855cc4e0279bce879a257e65d5dc53f66e77b9). В этой сессии CT не запускались.
- В текущем CHECKPOINT сверены HEAD, compare, собственный предыдущий STATE, TASKS, DEV_LOG, COORDINATOR_STATE, QA-C8.1a-FINAL, протокол, шаблон, ролевые правила и индекс. Расхождение старого STATE (ADM-010 открыта, C8.1a/публикация/финальный QA не закрыты) разрешается по более поздним явным решениям и каноническому реестру. Изменяется только собственный STATE.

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

Идентичность SHA DLL не доказывает воспроизводимость сборки из исходников. Handoff, patch, kit, DLL bytes, raw CSV, архив и папки Drive заново не открывались; прежние сведения о пустых папках и Library-доступе не считать проверкой текущей доступности. Канонические ссылки на отдельные артефакты требуется зарегистрировать через координатора.

## 6. Проверки и измерения

**В этой сессии:** GitHub HEAD/compare и документальная сверка — выполнены. Новый игровой/QA verdict не выдавался. Сборка, Godot import/smoke на чистом bbe494e, runtime/export Release, lifecycle parity test, C++ mutation/rebuild, RAMP/PROJECTILES/MASS_DEATH, profiling-off, gem/despawn и callback/reentrancy, повторное хеширование DLL/patch/CSV — **NOT RUN**.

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
| QA-RELEASE-001 | OPEN; Release runtime/export и новый smoke NOT RUN | QA + разработчик, руководитель предоставляет среду; загрузка опубликованной Release DLL, native load, smoke/lifecycle, лог на bbe494e |
| QA-NATIVE-001 | OPEN; C++ mutation/rebuild NOT RUN | Разработчик + QA: изолированная C++ мутация, пересборка, целевой FAIL и restored PASS |
| PERF-C8.1a | OPEN; separation +16,9% при 3000 | Руководитель + разработчик, QA проверяет: RAMP 2000/3000, идентичные сцены, baseline raw CSV, scene diff/hash, mean/P99/max/separation |
| QA-LIFECYCLE-001 | OPEN; полное покрытие отсутствует | Разработчик + QA: per-target gem/drop и callback/reentrancy assertions по согласованному handoff |
| DOC-001 | Частично выполнена | Координатор + разработчик: сверка README и технической документации; запись только по отдельному разрешению |
| DEV-C8.1b / QA-C8.1b-FINAL | Не оценён / не принят | Отдельное поручение, согласованный объём и архитектура, handoff, patch/build/test evidence, независимый QA, решение руководителя |
| DEV-C8.2 | Отложен | PERF-001, измерения и явное решение руководителя; не начинать |

Эти задачи не отменяют принятие C8.1a. QA-001/002 не переоткрывать без новых фактов.

## 8. Зависимости и передача

- Координатор: readback обоих STATE для ADM-011, регистрация канонических артефактов и оставшейся DOC-001; не изменяет STATE разработчика.
- Руководитель: определяет очередность остаточных задач и C8.1b, предоставляет Windows/Godot runtime при необходимости, утверждает отдельную архитектуру и критерии до реализации; интеграция игрового кода и окончательная приёмка за ним.
- QA: независимый запуск и заключение по отдельным QA-задачам, строгая parity сохраняется.
- Разработчик: тестовая поддержка и материалы по согласованному поручению; не начинает C8.1b, C8.2, DEBT-QA-003 или иные исправления в рамках ADM-011. Новых игровых артефактов нет.

## 9. Точный следующий шаг

**Действие (предложенная очередность, не утверждённое решение):** начать с QA-RELEASE-001 как отдельной проверки уже принятого среза без изменения исходников. После согласования подготовить совместно с QA проверяемый пакет запуска опубликованной Release DLL на чистой копии bbe494e; проверить выбор native backend и согласованные smoke/lifecycle сценарии, передать логи QA.  
**Исполнитель:** разработчик — подготовка и техническая поддержка; QA — независимая проверка; руководитель — предоставляет/согласует среду и очередность.  
**Предусловия:** отдельное согласование начала/критериев, доступ к точному игровому SHA, Release DLL и подходящей Windows/Godot 4.6.3 среде, согласованный handoff v2 и тестовые материалы; идентификация DLL по ожидаемому SHA-256; без изменений игрового main.  
**Ожидаемый результат:** SHA-привязанные Release runtime/load и smoke/lifecycle логи, явный PASS/FAIL/NOT RUN и ограничения, переданные QA.  
**Критерий завершения:** независимый отчёт QA подтверждает загрузку Release native backend и согласованный smoke/lifecycle либо фиксирует воспроизводимый дефект; координатор обновляет статус по результату. Никакой автоматической приёмки C8.1b.  
**Административное действие сейчас:** передать координатору SHA/ссылку STATE-коммита, проверку единственного пути и readback для ADM-011.

## 10. Границы полномочий

Только plans/DEVELOPER_STATE.md отдельным административным коммитом. Не менять исходники, DLL, сцены, настройки, технические планы, TASKS, DEV_LOG, QA-отчёты и чужие STATE. Не интегрировать игровой код и не менять архитектуру/объём/приоритеты без отдельного согласования. Не ослаблять QA assertions. Force-push и затирание чужих изменений запрещены. Полномочия организационные, не техническая ACL. Исторические CT-результаты сохранены в Git; этот CHECKPOINT не повторяет испытание ADM-010.

## 11. Источники и проверяемость

| Источник (на HEAD до записи) | Blob SHA / назначение |
|---|---|
| [TASKS v1.7](../coordination/TASKS.md) | `1cd38ef102f65739f2a18573a0db63768f51320e` — канонические статусы |
| [DEV_LOG](../coordination/DEV_LOG.md) | `fc11498d7d5c8586f318f13e1b606ca562b8135c` — DEC-001, DEC-010, закрытие ADM-010, публикация QA |
| [COORDINATOR_STATE](../coordination/COORDINATOR_STATE.md) | `674087029060272d3be6668518689fad3ad178da` — ADM-011 |
| [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md) | `8f9bb0e3d4405c05f039b8246e136da09f617bb7` — финальный verdict, состав, доказательства и NOT RUN |
| [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md) | `f2cc5c37fdd2f38d55a8015edcac4a343d5885e2` — CHECKPOINT |
| [DEVELOPER_STATE_TEMPLATE](../coordination/templates/DEVELOPER_STATE_TEMPLATE.md) | `aedf4f40370459eb730eeae43b1211bc6f172837` — структура |
| [ROLES](../coordination/ROLES.md) / [PROJECT_RULES](../coordination/PROJECT_RULES.md) | `603e2065bf0ba6840f4cb444e64de2cfe8953eb1` / `fb9ddd03103a5ceb79f3ec5b7f4bae8968ccbf41` — полномочия |
| [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md) | `68328da107f27b80fa25524e57900dbfcc894316` — навигация |
| [Предыдущий DEVELOPER_STATE](https://github.com/Vskurilov/goblin-survivors/blob/18d4bfa684957d3af989735f18241dc4f2b3ddc5/plans/DEVELOPER_STATE.md) | `dde98403b6df2600764be9112c042e68e61be3ad` — прежние CT, инженерные контракты, хеши и история доказательств |

**Не перепроверено в этом CHECKPOINT:** сырые артефакты, runtime, сборки, измерения, полнота покрытия, канонические Drive-копии, C8.1b handoff. См. разделы 5–7 и FINAL §5.5. При новом BOOTSTRAP вновь получить HEAD и игровой SHA отдельно, прочитать актуальные TASKS/DEV_LOG и этот STATE, не считать записанный административный HEAD текущим после публикации.
