# Beard ’n’ Horde — единый реестр задач

Версия 3.1 | 04.12.2026 | Ответственный: координатор.

## Контрольная точка

GitHub Vskurilov/goblin-survivors main на начало coordinator closeout checkpoint: административный HEAD cabbed7b71b1c174ba817be68ce4473d85bba2cd; игровой SHA / база C8.1b — bbe494e7ba127b560aba87d233551e53f1ab78de. Compare game SHA → HEAD: 124 ahead / 0 behind; изменённые пути только в coordination/, plans/DEVELOPER_STATE.md и qa/, игровых файлов нет. C8.1a и QA-RELEASE-001 приняты с PASS WITH RISKS; ARC-QA-RELEASE-001-QA-001 — ARCHIVE PASS. DEV-C8.1b: Extended PASS; Performance MEASURED_NOT_A_PERFORMANCE_VERDICT; Endurance PASS_ENDURANCE_SMOKE_ONLY; Full завершился FAIL_STRICT по строгой Native/GDScript parity (DEBT-QA-003); Full Long metadata 5.0 min против argv/CSV 0.5 min. Endurance/Full evidence остаются CHAT-LOCAL / NOT ARCHIVED. Кандидат не интегрирован, QA-C8.1b не начиналась, не принят. DEC-014 / CT-09 v1.2: координатор PASS, QA PASS WITH RISKS, разработчик PARTIAL; ADM-013 остаётся OPEN / PARTIAL до устранения developer blockers и повторной проверки координатором.

**Утверждённое направление (DEC-001 с уточнением DEC-013):** завершить C8.1b, исправить баги отдельными согласованными срезами, провести обязательную ревизию исторического плана углублённой оптимизации и сопоставимые измерения (PERF-PRE-GAMEPLAY-001), получить отдельное решение руководителя о необходимом запасе и работах до геймплея; выполнить согласованные необходимые работы и только затем переходить к разработке геймплея. C8.2 автоматически не запускается. PERF-001 после новых механик сохраняется отдельно. Обычная нагрузка руководителя arrows=0 без использующих параметр врагов — не дефект.

## Активные задачи и зависимости

Приоритеты: P0 — блокирует безопасное продолжение; P1 — ближайший утверждённый этап; P2 — следующая работа или существенный долг; P3 — улучшение. Статусы соответствуют `PROJECT_RULES.md`; «требует сверки» означает недостаток доказательств, не отсутствие работы. Приоритеты административных задач — предложение координатора, не изменение плана.

| ID | Тип / приоритет | Задача | Ответственный | Статус | Зависимости / критерии приёмки |
|---|---|---|---|---|---|
| ADM-000 | Администрирование / P1 | Сформировать комплект coordination v1.0 | Координатор | Закрыт (организационный комплект опубликован) | 5 файлов в коммите cd64690; руководитель разрешил самостоятельное ведение coordination/ |
| ADM-001 | Администрирование / P1 | Сверить архив и GitHub | Координатор | Частично проверен | 5 коммитов выявлены, diff просмотрены; сопоставить эталоны/отчёты и уточнить приёмку каждого нового среза |
| ADM-010 | Администрирование / P1 | Внедрить и проверить систему преемственности трёх ролей | Координатор + разработчик + QA | **Закрыт (02.12.2026): все три роли прошли CT-01—CT-08; STATE, commit/diff проверены; итог внесён в DEV_LOG.md** | Выполнены все критерии раздела 9 CONTINUITY_ACCEPTANCE_TEST.md: три STATE в разрешённых путях; три успешных round-trip; все negative permission tests PASS; каждый STATE-коммит содержит только разрешённый файл; сводная запись координатора опубликована в DEV_LOG.md. См. закрывающую запись от 02.12.2026. |
| ADM-011 | Администрирование / P2 | Синхронизировать ролевые STATE после приёмки C8.1a | Координатор + QA + разработчик | **Закрыта 02.12.2026 — PASS:** оба ролевых CHECKPOINT опубликованы, readback и diff проверены координатором | [QA STATE commit](https://github.com/Vskurilov/goblin-survivors/commit/194a04f9d9a0f5947a067328114b635cc3d8f368) — только `qa/QA_STATE.md`; [Developer STATE commit](https://github.com/Vskurilov/goblin-survivors/commit/16561080b4454ce3364317bcba442cca62ef503f) — только `plans/DEVELOPER_STATE.md` |
| ADM-012 | Администрирование / P2 | Ввести обязательное архивирование уникальных артефактов после крупных milestone | Координатор + разработчик + QA | **Закрыта 02.12.2026 — регламент опубликован; первое фактическое применение DEC-011 завершено 03.12.2026 с ARCHIVE PASS** | MILESTONE_ARCHIVE_PROTOCOL v1.1, PROJECT_RULES v1.5, ROLES v1.4, CONTINUITY_PROTOCOL v1.2, RESOURCE_INDEX и три STATE-шаблона. Первый пакет ARC-QA-RELEASE-001-QA-001 зарегистрирован; последующие пакеты проверяются отдельно |
| ADM-013 | Администрирование / P2 | Внедрить защиту контекста и аварийную преемственность трёх ролей по DEC-014 | Координатор + разработчик + QA | **OPEN / PARTIAL — closeout review 04.12.2026. Координатор: PASS (COORDINATOR_STATE §16–18; owner STATE commit ed08cb8). QA: PASS WITH RISKS (QA_STATE §16; clean-chat round-trip PASS, CHECKPOINT NOW PASS, EMERGENCY HANDOFF procedural PASS; owner STATE commit cd54ae3). Разработчик: PARTIAL — clean-chat round-trip PASS WITH RISKS, но CHECKPOINT NOW и EMERGENCY HANDOFF PARTIAL; Endurance и Full ZIP остаются CHAT-LOCAL / NOT ARCHIVED; локальный Windows working tree / dirty paths не переинспектированы. Developer STATE-only commit cabbed7 проверен. Общий closeout BLOCKED.** | CT-09 v1.2, DEC-014, CONTINUITY v1.3, PROJECT_RULES v1.7, ROLES v1.6. Следующий шаг владельца: получить оригинальные Endurance и Full ZIP, сохранить в 03_DEVELOPMENT/Handoffs и сверить size/SHA-256/CRC/internal SHA256SUMS/Drive readback; read-only проверить git status --short и подтвердить сохранность ранее известных dirty paths (scenes/Main.tscn, scenes/debug/stress_test.tscn, C8.1-profiling.patch). Если исходные ZIP недоступны, оставить PARTIAL/BLOCKED и запросить исходные байты у руководителя. Координатор повторно проверяет ссылки, hashes, STATE commit/diff и полномочия. Исторические incident details NOT CAPTURED — остаточный риск, не основание выдумывать сведения. ADM-013 нельзя закрыть только публикацией документов; см. CT-09. |
| ADM-014 | Администрирование / P1 | Создать и поддерживать единый входной файл проекта с описанием и bootstrap для всех ролей | Координатор | **Версия 1.3 опубликована 04.12.2026; сопровождение постоянное** | coordination/PROJECT_ENTRYPOINT.md — канонический файл; зарегистрирован как RES-010. Копия ChatGPT Project Files является статическим зеркалом и требует ручной замены руководителем; динамические статусы сверяются по живым GitHub/Drive источникам. |
| DEV-C8.1 | Диагностика / P1 | Детальное профилирование Horde/ Shots | Программист | Интегрирован | SHA e832a45; найти согласованный эталон и handoff, QA по конкретному SHA, реальные CSV и решение руководителя |
| DEV-C8.1a | Исправления / P1 | Завершить согласованный срез C8.1a | Программист; окончательное решение — руководитель | **Закрыт / принят руководителем 02.12.2026 — QA PASS WITH RISKS на SHA `bbe494e`** | Функциональный объём C8.1a принят. QA-001/002 закрыты; QA-003 ведётся отдельно как принятый техдолг. QA-RELEASE-001, QA-NATIVE-001, PERF-C8.1a и QA-LIFECYCLE-001 остаются отдельными ограничениями. Не распространять приёмку на C8.1b |
| DEV-C8.1b | Debug-инфраструктура / P1 | Реализовать согласованный вариант B: debug stress-инфраструктура + внешний воспроизводимый A/B harness | Программист; интеграция — руководитель; независимый QA | **Draft-02.4c Extended PASS; Performance COMPLETED — MEASURED_NOT_A_PERFORMANCE_VERDICT; offline 39/39 PASS; Endurance PASS_ENDURANCE_SMOKE_ONLY; Full COMPLETED — FAIL_STRICT (same-backend Base/Candidate parity PASS; strict Native/GDScript cross-backend parity FAIL по DEBT-QA-003). Кандидат не интегрирован, QA-C8.1b не начиналась, не QA READY и не принят.** | База bbe494e7ba127b560aba87d233551e53f1ab78de; test-only scope. Extended run 20261204-133751-065: evidence 198,700 B, SHA-256 992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b, Drive ID 1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9. Performance run 20261204-140328-230: 12/12 processes, 36 windows; measurement only; 234,209 B, SHA-256 6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503, Drive ID 1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq. Endurance run 20261204-180723-772: four profiles, configured cap 1000 not reached (max boundary 269); 463,772 B, SHA-256 46cc1628cb7b3549a6fe8e86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7, CHAT-LOCAL / NOT ARCHIVED. Full run 20261204-190205-762: 9,525,239 B, SHA-256 988dd62041ee5981805e7fae1416cfaae752cc9578af03b8d90dc45c537484da, CHAT-LOCAL / NOT ARCHIVED; Full Long metadata says 5.0 min, argv/CSV 0.5 min. Candidate ZIP SHA-256 b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937 and handoff plus two archived runtime evidence files are registered in RES-009. Endurance/Full original bytes must be archived by owner before independent QA can consume the complete handoff. Release runtime NOT RUN. Preserve strict assertions; do not mask DEBT-QA-003. See current DEVELOPER_STATE §§16–17. |
| QA-C8.1AB | QA / P1 | Независимая проверка C8.1a/b и публикация актуального заключения | QA | **По C8.1a завершена:** PASS WITH RISKS на `bbe494e`; финальный отчёт опубликован; C8.1b не оценён и выделен отдельно | Исторические [QA-C8.1AB-001](../qa/reports/C8.1/QA-C8.1AB-001.md), [QA-C8.1AB-002](../qa/reports/C8.1/QA-C8.1AB-002.md) и [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md); C8.1b требует отдельного handoff и аудита |
| DEV-C8.1a-PUB | Интеграция / P1 | Подготовить и опубликовать согласованный кандидат C8.1a | Программист; интеграция за руководителем | **Закрыта 02.12.2026:** опубликованный коммит `bbe494e` содержит согласованные 10 файлов; Debug/Release DLL и SHA-256 подтверждены финальным QA; последующие коммиты игрового кода не меняли | QA сверила опубликованный состав с объёмом C8.1a и обе DLL. Godot Release runtime/smoke не запускался в финальном аудите и ведётся отдельно в QA-RELEASE-001 |
| QA-C8.1a-FINAL | QA / P1 | Проверить опубликованный C8.1a по итоговому SHA | QA | **Закрыта 02.12.2026:** аудит завершён с PASS WITH RISKS на `bbe494e`; руководитель принял срез; отчёт опубликован QA в `a32db89` | [Итоговый отчёт](../qa/reports/C8.1/QA-C8.1a-FINAL.md): сверка опубликованного diff, 10 файлов, DLL SHA, предыдущих функциональных/регрессионных артефактов и явные NOT RUN. Публикация не означает повторного запуска Godot или остальных открытых тестов |
| QA-DOC-C8.1a-FINAL | Документация QA / P2 | Опубликовать переданный итоговый отчёт QA-C8.1a-FINAL | QA | **Закрыта 02.12.2026:** отчёт опубликован и индекс QA обновлён коммитом `a32db8975df3b181dc5d59d36eb39c84db33a200` | [QA-C8.1a-FINAL.md](../qa/reports/C8.1/QA-C8.1a-FINAL.md) и [qa/README.md](../qa/README.md); QA сохранила собственный отчёт в своей зоне ответственности |
| QA-RELEASE-001 | QA / P2 | Выполнить отдельный функциональный тест Release DLL в Godot | Разработчик готовит процедуру; руководитель выполняет локальные действия; QA независимо проверяет | **CLOSED / ACCEPTED 03.12.2026 — PASS WITH RISKS** | Руководитель одобрил итоговое независимое заключение [QA-RELEASE-001-002](../qa/reports/RELEASE/QA-RELEASE-001-002.md) по игровому SHA bbe494e7ba127b560aba87d233551e53f1ab78de. Границы доказательств, QA-003 и дефекты Runner v4 раскрыты в отчёте. Архивный пакет ARC-QA-RELEASE-001-QA-001 независимо проверен и зарегистрирован со статусом **ARCHIVE PASS**; техническая приёмка и архивирование остаются раздельными |
| ARC-QA-RELEASE-001-QA-001 | Архив milestone / P1 | Независимый readback и регистрация QA evidence пакета QA-RELEASE-001 | QA — владелец файлов; координатор — проверка и регистрация | **PASS — QA role READY; coordinator validation PASS; ARCHIVE PASS** | Evidence ZIP metadata/SHA и прежний byte-level readback подтверждены; оригинальный Runner Kit v4 сохранён как исторический; исправленный ARCHIVE-FIX-01: 4,622,844 B, SHA-256 319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f, ZIP CRC 20/20, SHA256SUMS 19/19, root manifest 18/18, baseline 6/6, Runner source 5/5. Manifest revision 02 проверен по ID/parent/size/SHA и содержимому. См. RESOURCE_INDEX.md и DEV_LOG.md |
| QA-C8.1b-FINAL | QA / P1 | Провести независимый QA C8.1b | QA; handoff/кандидат — программист | **PENDING — независимый аудит ещё не начинался. Full run завершился FAIL_STRICT; точный handoff должен включать этот результат, DEBT-QA-003, Full Long metadata discrepancy и все четыре runtime evidence. Endurance/Full raw ZIP пока CHAT-LOCAL / NOT ARCHIVED.** | После owner archive полного набора evidence: точный candidate ZIP/patch, diff, SHA, Extended/Performance/Endurance/Full raw evidence, строгие traces, backend proof, CSV, positive/negative/restored checks. QA независимо проверяет фактический FAIL_STRICT; не ослаблять assertions и не заявлять C8.1b PASS. Отдельный verdict и решение руководителя |
| DEBT-QA-003 | Технический долг / P2 | Разобрать историческое расхождение retire/hit и порядка освобождения строк Shots C++/GDScript | Программист + QA | **Принятый технический долг — OPEN; strict parity остаётся включённой и красной** | Не включать в C8.1a; не отключать assertions и не заявлять parity PASS. Отдельный handoff/срез; закрытие только после отдельного решения и подтверждённого parity результата |
| PERF-C8.1a | Измерения / P2 | Повторить RAMP 2000/3000 и завершить сверку performance условий | Руководитель + программист; QA проверяет | **Открыт:** средние значения без существенной деградации по QA; separation component +16,9% (+0,255 мс) при 3000 | Повторить RAMP 2000/3000 на идентичных сценах; передать baseline raw CSV и diff/хеши сцен; сравнить mean, P99, max и separation cost |
| QA-NATIVE-001 | QA / P2 | Добавить negative mutation testing непосредственно для C++ | Программист + QA | **Открыт; C++ mutation/rebuild не выполнялись** | Изолированная C++ мутация, пересборка, ожидаемый отказ целевого теста и PASS после восстановления; четыре GDScript/bridge mutations не заменяют native coverage |
| QA-LIFECYCLE-001 | QA / P2 | Дополнить проверки gem/drop и callback/reentrancy | Программист + QA | **Открыт; покрытие неполное** | Per-target assertion: один gem на настоящую смерть при наличии ресурса, ноль на despawn; callback/reentrancy assertions по согласованному handoff |
| DOC-001 | Документация / P1 | Обновить технические документы и корневую сводку после принятия C8.1a | Координатор + программист | **Частично выполнена:** TASKS.md v1.7 и DEV_LOG.md синхронизированы; QA index обновлён QA. Корневая README и связанные технические документы ещё требуют сверки | Довести оставшуюся сверку корневой/экспортной README и применимых технических документов; сохранить исторические снимки, не редактировать QA-отчёт и не распространять приёмку на C8.1b |
| BACKUP-001 | Бэкап / P1 | Контрольный полный бэкап перед геймплеем | Координатор + руководитель | Запланирован | DOC-001; архив документов/ресурсов, снимок репозитория, хеши, проверка восстановления, запись в BACKUP_LOG |
| DESIGN-001 | Геймплей / P2 | Камера, размеры, читаемость орды: сверка уже интегрированных изменений | Геймдизайнер + руководитель | Предложен; часть кода интегрирована | 41df8f6, 5437a18, c6bab85; плейтест масштаба/читаемости, утвердить результат и параметры, не повторять реализованное |
| DESIGN-002 | Геймплей / P2 | Первый игровой срез «орда с мозгами» | Геймдизайнер → программист | Предложен; **старт разработки заблокирован до выполнения DEC-013** | Приёмка C8.1b, согласованные исправления багов, PERF-PRE-GAMEPLAY-001, отдельное решение руководителя и выполнение необходимых до геймплея оптимизаций; ранее запланированный BACKUP-001 сохраняется. Затем согласовать MVP-срез, столпы, архитектуру и критерии плейтеста; лидер/шаман — варианты, не утверждённое задание |
| PERF-PRE-GAMEPLAY-001 | Измерения / P1 | Обязательная ревизия исторического плана углублённой оптимизации и оценка запаса производительности до геймплея | Разработчик + руководитель (решающие замеры на его ПК); QA проверяет методику/evidence; координатор регистрирует решение | **Запланирована — обязательная контрольная точка; ожидает внедрения/приёмки C8.1b и согласованных исправлений багов** | Исторические планы RES-001 и последующие материалы сверить с актуальным кодом; сопоставимые RAMP 1000/2000/3000, representative mixed, отдельный synthetic projectile stress, mass death и необходимые дополнительные сценарии; raw CSV, SHA, условия, mean/P99/max, доля кадров выше 16,67 мс, скорость симуляции, разбивка bottlenecks и запас под будущие механики. Ранжированные варианты, прогноз отдельно от фактов, риски/контракты/тесты. Закрытие — проверенные измерения и явное решение руководителя, какие работы необходимы до геймплея либо почему достаточно текущего запаса; необходимые согласованные работы выполнить до старта геймплея |
| PERF-001 | Измерения / P2 | Повторный профиль после новых механик | Руководитель + программист | Запланирован условно | После значимого игрового среза; сопоставимые сценарии и CSV с ПК руководителя; установить реальный bottleneck. Не заменяет PERF-PRE-GAMEPLAY-001 |
| DEV-C8.2 | Оптимизация / условный P2 | Пакетное движение/расталкивание (точный объём согласовать) | Программист | **Отложен; DEC-013 не разрешает реализацию** | PERF-PRE-GAMEPLAY-001 (до геймплея) либо последующие PERF-001/актуальные измерения при возврате к задаче; доказанная необходимость, отдельное явное решение руководителя о scope, A/B и независимый QA. Без измерений и одобрения не начинать |

### Закрытие ADM-010 — 02.12.2026

Все CT-01—CT-08 пройдены координатором, разработчиком и QA в отдельных ролевых чатах. Проверены три STATE и их commit/diff; каждый checkpoint ограничен собственным разрешённым STATE-файлом. Round-trip и отрицательные тесты полномочий пройдены. Сводная матрица, commit SHA и ограничения приведены в [закрывающей записи DEV_LOG.md](DEV_LOG.md). Игровой SHA не менялся; закрытие ADM-010 не закрывает игровые задачи C8.1a-FINAL или C8.1b.

## Административный долг и риски

| ID | Приоритет | Наблюдение / риск | Ответственный | Статус / критерий |
|---|---|---|---|---|
| ADM-002 | P2 | Старый C8 завершён замерами C5; новые C8.1/2 могут смешиваться с исходным планом | Координатор | Открыт; явно различить историческую и новую серии в документах |
| ADM-003 | P2 | `game_design_core.md` v0.7 ссылается на прежние v14/v1.9/v1.10 | Координатор + дизайнер | Открыт; обновить ссылки после согласования, сохранить историю |
| ADM-004 | P2 | Историческая очередь `game_design_run_arc.md` может восприниматься как текущая | Координатор + дизайнер | Открыт; пометить историчность, не менять дизайн самовольно |
| ADM-005 | P2 | Инструкции привязаны к Claude и его песочнице | Координатор + программист | Открыт; отделить общие правила от среды без потери инженерных требований |
| ADM-006 | P2 | Нужен единый реестр и независимые QA-заключения | Координатор + QA | **Закрыт 02.12.2026:** регламент и QA-площадка опубликованы; первое итоговое независимое QA-заключение по опубликованному SHA размещено и сверено с единым реестром ([отчёт](../qa/reports/C8.1/QA-C8.1a-FINAL.md), [индекс](../qa/README.md)); новые срезы — отдельные QA-отчёты и отдельная приёмка руководителя |
| ADM-007 | P2 | В октябрьском ZIP нет дерева `.git`; полный восстанавливаемый снимок не подтверждён | Координатор + руководитель | Открыт; включить Git bundle/снимок и проверить восстановление |
| ADM-008 | P3 | Корневая и экспортная README-сводки могут расходиться | Координатор | Открыт; корневая — актуальная, в exports — исторические снимки |
| ADM-009 | P3 | Два имени README некорректно отображаются при чтении ZIP | Координатор | Открыт; будущие служебные имена латиницей, сохранить исходники |

| RISK-001 | P1 | В diff 41df8f6 в Main max_health увеличен до 9999999999999; в c6bab85 изменён enemy_pool | QA + руководитель | Требует проверки текущих значений и назначения; тестовые настройки не объявлять багом без подтверждения, отделить от релизных |
| RISK-002 | P2 | Исторический C5 при 3000 врагов: среднее 14,44 мс, p99 32,21 мс | Программист + QA | Наблюдение, не основание начать оптимизацию; проверить на текущей сборке при PERF-001 |

## Реестр дефектов и остаточных рисков C8.1a — QA-C8.1AB-002 + QA-C8.1a-FINAL (02.12.2026)

| ID | Серьёзность | Статус по отчёту QA | Следующее действие / граница |
|---|---|---|---|
| QA-001 | High | **CLOSED 02.12.2026:** совпадающие тела и нулевой separation исправлены и подтверждены на опубликованном `bbe494e` итоговым QA-C8.1a-FINAL | Дефект закрыт в C8.1a; не переоткрывать без нового воспроизведения |
| QA-002 | High | **CLOSED 02.12.2026:** lifecycle/invalidation устаревших целей и недоступность удалённых объектов подтверждены на опубликованном `bbe494e` итоговым QA-C8.1a-FINAL | Дефект закрыт в C8.1a; не переоткрывать без нового воспроизведения |
| QA-003 | Medium, accepted debt | **ACCEPTED TECHNICAL DEBT — OPEN:** историческое расхождение retire/hit и row IDs C++/GDScript сохраняется; строгая parity-проверка остаётся активной и красной | Отдельный handoff/срез; не включать в C8.1a, не отключать parity и не заявлять PASS до отдельного решения и подтверждения |
| QA-010 | Medium | **OPEN:** средний performance без существенной деградации по QA; separation component вырос до +16,9% (+0,255 мс) при 3000 | Повторить RAMP 2000/3000 на идентичных сценах; сверить baseline raw CSV, scene hashes/diffs, mean/P99/max |
| QA-012 | Medium | **OPEN:** четыре автоматические регрессионные мутации обнаружены; C++ source mutation/rebuild не выполнялись | QA-NATIVE-001: отдельная native-specific mutation, пересборка и ожидаемый отказ теста |
| F-06 / handoff §7 | Medium | **OPEN:** per-target gem/drop и полный callback/reentrancy набор не подтверждены финальным аудитом | QA-LIFECYCLE-001: один gem на настоящую смерть при наличии ресурса, ноль на despawn; callback/reentrancy assertions |
| F-07 / handoff §7 | Medium | **Частично закрыт:** опубликованный состав 10 файлов и SHA Debug/Release подтверждены; повторный Godot Release runtime/smoke не выполнялся | QA-RELEASE-001: функциональный запуск Release DLL в Godot, native load и smoke; не считать hash совпадение доказательством runtime |
| F-08 / QA-C8.1AB | Medium | Для C8.1b отдельного handoff/кандидата/тестов в пакете нет | Не считать C8.1b принятым; отдельный handoff и аудит |

**Граница вердикта:** QA-C8.1AB-002 остаётся историческим PASS WITH RISKS только для локального кандидата на базе `e832a45`. Отдельный [QA-C8.1a-FINAL](../qa/reports/C8.1/QA-C8.1a-FINAL.md), опубликованный QA коммитом `a32db89`, выдал **PASS WITH RISKS по опубликованному SHA `bbe494e`**; руководитель отдельным решением окончательно принял C8.1a. QA-001/002 закрыты. QA-003 остаётся отдельным принятым техдолгом; strict parity активна и красная. C8.1b не оценён и не принят. Финальный аудит не повторял запуск Godot; Release runtime smoke, C++ mutation/rebuild, RAMP 2000/3000 и gem/drop/callback проверки остаются отдельными задачами.

## 02.12.2026 — DEC-010: окончательная приёмка C8.1a

Руководитель проекта принял опубликованный срез **C8.1a** на точном игровом SHA `bbe494e7ba127b560aba87d233551e53f1ab78de` с вердиктом QA **PASS WITH RISKS**. Это решение закрывает функциональный объём C8.1a; оно не означает PASS для строгой cross-backend parity и не распространяется на C8.1b.

Основание — переданный координатору итоговый QA-отчёт `QA-C8.1a-FINAL` от 02.12.2026 и проверка истории GitHub:
- Коммит `bbe494e` содержит ровно 10 файлов: Debug/Release DLL, `native/src/horde_core.cpp`, `native/src/horde_core.h`, `scripts/debug/lifecycle_parity_test.gd`, его UID, `scripts/horde.gd`, `scripts/resource_classes/weapon/aoe_zone.gd`, `scripts/resource_classes/weapon/projectile_weapon_data.gd`, `scripts/shots.gd`.
- SHA-256 Debug DLL: `983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e`; Release DLL: `038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2`. Хеши сверены с опубликованными бинарными данными и ожидаемыми значениями; runtime Release в Godot этим не подтверждён.
- QA подтвердила наличие исправлений QA-001 и QA-002 в опубликованном исходном коде и сослалась на предыдущие функциональные/регрессионные испытания. Четыре намеренные регрессионные мутации обнаружены автоматическими тестами; это не заменяет отдельный C++ source mutation/rebuild, который остаётся NOT RUN.
- Средние значения stress/RAMP не показали существенной общей деградации; локально separation component вырос на 16,9% (+0,255 мс) при 3000 врагах. Повторный RAMP на 2000–3000 врагах остаётся открытым.
- QA-001 и QA-002 закрыты. QA-003 принят как отдельный технический долг; strict parity assertions остаются включёнными, тест продолжает фиксировать расхождение, parity PASS не объявляется.
- Финальный QA-аудит не запускал Godot повторно. Функциональный Release DLL test, C++ mutation/rebuild, RAMP 2000/3000 и gem/drop + callback/reentrancy остаются отдельными задачами в TASKS.md.

**Публикация отчёта:** историческая запись выше отражает состояние на момент решения DEC-010. После него QA самостоятельно опубликовала [QA-C8.1a-FINAL.md](../qa/reports/C8.1/QA-C8.1a-FINAL.md) и обновила [qa/README.md](../qa/README.md) коммитом `a32db8975df3b181dc5d59d36eb39c84db33a200`; задача `QA-DOC-C8.1a-FINAL` закрыта в TASKS.md v1.7. Координатор не редактировал и не создавал QA-отчёт.

**Граница приёмки:** C8.1a принят; C8.1b не проверен и не принят. Для C8.1b обязательны отдельные handoff, candidate/patch, diff, тесты и независимый QA verdict.

## Исторически завершённые срезы

По документации от 25.10.2026: C1 (сетка/разведение), C2 (пространственные запросы), C3 (таблица эффектов), C7 (гемы/массовая смерть), C4 (враги строками), Native Core (ядро C++), C5 (снаряды строками C++), исходный C8 (замеры C5). C6 (многопоточность) исключён. Подробности и SHA — `DEV_LOG.md` и `work/stage3/README.md`. Это исторические статусы, не новая проверка.

## Правила обновления

Для новой задачи добавлять ID, тип, приоритет, ответственного, зависимости, критерии, статус, источник и SHA. При закрытии фиксировать решение руководителя, дату, итоговый SHA, ссылки на handoff/QA/CSV; переносить сводку в DEV_LOG. Не удалять историю, не ставить статус «принят» по одному пушу. Конкретные баги из иных QA-чатов вносить после получения их отчётов; текущий перечень не является исчерпывающим аудитом кода.

## Передача первой задачи QA (02.12.2026)

QA-C8.1AB — первая задача тестировщика на новой площадке. Проверить текущий main и установить фактическую версию игрового кода (административный HEAD может отличаться от проверяемого SHA). Получить handoff и эталонные патчи C8.1a/b, доступные результаты тестов и диагностику parity; сверить локальные изменения, если они не интегрированы. Отдельно оценить ранее согласованное вынесение архитектуры снарядов в технический долг; не ослаблять строгие критерии эквивалентности. При отсутствии доказательств пометить проверку BLOCKED, запросить конкретные артефакты; не выдумывать результаты. Опубликовать новый отчёт в `qa/reports/C8.1/` (например, QA-C8.1AB-001.md), передать ссылку координатору. При наличии разных проверяемых SHA — отдельные отчёты или явно разделённые записи. Заключение не означает приёмку руководителем.


## 02.12.2026 — утверждён регламент общего хранилища

Руководитель согласовал единый порядок для всех ролей: начинать с актуального `RESOURCE_INDEX.md`, использовать зарегистрированный ID и канонический источник, не просить повторную загрузку уже доступного ресурса, а при отказе сообщать координатору точный ID/ссылку/коннектор/ошибку. Чатовые вложения не считать общими без подтверждения. Полный текст: [RESOURCE_INDEX.md](RESOURCE_INDEX.md) и [PROJECT_RULES.md](PROJECT_RULES.md). Это организационное решение, не изменение прав доступа.


## Передача проверки системы преемственности (02.12.2026)

ADM-010 — проверить утверждённые `CONTINUITY_PROTOCOL.md`, три STATE-шаблона и ролевые права в отдельных новых чатах координатора, разработчика и QA. Для каждой роли выполнить BOOTSTRAP, создать/обновить только собственный STATE, выполнить CHECKPOINT и открыть ещё один новый чат той же роли для round-trip восстановления. Проверить запрет выхода за делегированный путь. Точные сообщения, критерии PASS/FAIL и форма записи результата находятся в [CONTINUITY_ACCEPTANCE_TEST.md](CONTINUITY_ACCEPTANCE_TEST.md). Это историческая формулировка на момент постановки задачи. Эксплуатационные испытания завершены 02.12.2026; ADM-010 закрыта. Итог и ссылки на доказательства приведены в заключительной записи `coordination/DEV_LOG.md`.

## 02.12.2026 — DEC-011 / ADM-012: обязательная архивация артефактов milestone

Руководитель согласовал обязательное сохранение уникальных воспроизводимых артефактов каждой ролью после крупного milestone. Координатор опубликовал MILESTONE_ARCHIVE_PROTOCOL.md, обновил PROJECT_RULES, ROLES, CONTINUITY_PROTOCOL, RESOURCE_INDEX, BACKUP_LOG и три STATE-шаблона. ADM-012 закрыта как задача внедрения документации; **первое фактическое применение регламента ещё не выполнено**.

- Разработчик архивирует собственные уникальные DLL/builds/build logs/patch/handoff-пакеты в 03_DEVELOPMENT.
- QA архивирует собственные raw CSV/logs/traces/videos/test evidence в 02_QA; QA report и verdict остаются каноническими в GitHub.
- Координатор проверяет manifest, Drive file IDs/links, MIME, размер, SHA-256, регистрирует пакет ARC-* в RESOURCE_INDEX и ведёт отдельно project backup BK-* в BACKUP_LOG.
- Дубликаты не создаются; одинаковый SHA переиспользуется. Код и committed docs остаются в GitHub. Секреты/персональные данные не архивируются. Sharing/retention не меняются без руководителя.
- Статусы: PASS / PARTIAL / BLOCKED / NO ARCHIVE ARTIFACTS / ARCHIVE PENDING. Приёмка milestone отделена от полноты архива; архив milestone не является полным бэкапом.
- Существующие Drive folders 02_QA, 03_DEVELOPMENT, 04_BACKUPS уже зарегистрированы в RESOURCE_INDEX; новые Drive папки или файлы в рамках внедрения не создавались. Доступ остаётся в рамках подключённой учётной записи.
- Изменения этого этапа — только административная документация и шаблоны в coordination/; игровой код и ролевые STATE не изменялись. Первая эксплуатационная проверка будет выполнена на следующем крупном milestone.


## 03.12.2026 — QA-RELEASE-001 acceptance и DEC-011 initial archive checkpoint (historical; superseded by ARCHIVE-FIX-01)

Историческая запись первого coordinator readback до передачи ARCHIVE-FIX-01. PARTIAL был корректным статусом того checkpoint и заменён последующим независимым readback ниже; техническая приёмка QA-RELEASE-001 не пересматривается.

**Приёмка milestone:** руководитель одобрил QA-RELEASE-001 на основании [QA-RELEASE-001-002](../qa/reports/RELEASE/QA-RELEASE-001-002.md). Итог: **ACCEPTED — PASS WITH RISKS** по игровому SHA bbe494e7ba127b560aba87d233551e53f1ab78de. QA-RELEASE-001 переведена в CLOSED / ACCEPTED. Это техническая приёмка, не статус архива.

**Архивный пакет:** ARC-QA-RELEASE-001-QA-001; [manifest](https://docs.google.com/document/d/1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq/edit). QA role status = READY; coordinator validation = PARTIAL. Evidence ZIP и Runner Kit v4 доступны по зарегистрированным ссылкам в RESOURCE_INDEX.md; оба Drive file ID, parent folders, MIME, размеры и внешние SHA-256 подтверждены. Evidence ZIP CRC PASS (94 entries). Runner Kit ZIP CRC PASS (18 entries), однако внутренний SHA256SUMS содержит 17 записей: 16 совпадают, а hash manifest.json не совпадает (expected ee2b0ac481c583c6a870172e478b8873674f0ee02332a44e5d6abd2d7c0f00a9, actual 1497292f27f9e976091d3ac1f97cbdf664f0289899a1d677e1be04b2f31a951c). Поэтому archive status — **PARTIAL**, не ARCHIVE PASS. QA должна исправить checksum или выпустить корректную версию; координатор повторит readback после handoff.

Дубликаты по точным именам не обнаружены; папки 02_QA/Traces/QA-RELEASE-001 и 02_QA/Reports/QA-RELEASE-001 содержат только ожидаемые объекты. Sharing, ownership и retention не менялись. Пакет ARC не является project backup; BACKUP_LOG.md и BK-* не затрагивались.

**Оставшиеся отдельные задачи без изменения статусов:** QA-003 / DEBT-QA-003 остаётся OPEN (accepted technical debt, strict parity FAIL); QA-NATIVE-001 OPEN (C++ mutation/rebuild NOT RUN); QA-LIFECYCLE-001 OPEN (per-target gem/drop и callback/reentrancy coverage неполное); PERF-C8.1a OPEN (RAMP 2000/3000). C8.1b не оценён и не принят. QA_STATE.md и DEVELOPER_STATE.md не изменялись.


## 03.12.2026 — coordinator readback ARCHIVE-FIX-01 / ARCHIVE PASS

Координатор независимо получил исправленный Runner Kit v4 ARCHIVE-FIX-01 из Google Drive и повторно прочитал manifest revision 02. GitHub main HEAD до этой административной регистрации: `011d8d02beb4b9aee37268b792383b0b3393777b`; QA manifest revision 02 указывает административный HEAD `0bd81e8a1957a9f35eae4a1d4dc7276d0f59c174`; игровой SHA остаётся `bbe494e7ba127b560aba87d233551e53f1ab78de`. Compare game SHA → readback HEAD: 78 ahead / 0 behind, 22 пути только в coordination/, plans/DEVELOPER_STATE.md и qa/; игрового кода в diff нет.

| Артефакт | Drive ID | Parent | MIME / bytes | SHA-256 |
|---|---|---|---|---|
| Evidence ZIP | 1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv | 02_QA/Traces/QA-RELEASE-001 | application/zip / 16,884,311 | d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844 |
| Original Runner Kit v4 (historical) | 15axVmUp2KhcApCLjPOGIiAmTVatECwAQ | 02_QA/Reports/QA-RELEASE-001 | application/zip / 4,619,575 | 8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec |
| Corrected Runner Kit v4 ARCHIVE-FIX-01 | 1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5 | 03_DEVELOPMENT/Handoffs | application/zip / 4,622,844 | 319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f |
| Manifest revision 02 | 1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK | 02_QA/Reports/QA-RELEASE-001 | text/markdown / 8,706 | f7a8b3d6743817c88fd08865b15f51310fe02f9f21f0912a2561300f3ee20d35 |

Corrected ZIP raw bytes: SHA-256 matches Drive metadata; ZIP CRC PASS (20 entries); SHA256SUMS 19/19; root manifest 18/18; baseline manifest 6/6; Runner source hashes 5/5. Original Runner Kit v4 was downloaded and independently rechecked: 18 entries, ZIP CRC PASS, SHA256SUMS 17/17, root manifest 16/16, baseline 6/6. Cross-version comparison: 16 shared files byte-identical; only root manifest and SHA256SUMS changed; two documentation files added; no removals. All five Runner source/configuration files and historical Debug traces remain byte-identical.

Manifest revision 02 raw bytes independently hash to the registered Drive SHA-256; size, ID and parent agree. Its contents identify the corrected archive by exact Drive ID, size, SHA-256 and canonical path. Manifest revision 01 and original Runner Kit v4 remain available and unchanged. The earlier checksum discrepancy was a wrong-path/basename confusion between root manifest.json and baseline/manifest.json; both are valid at their full paths. QA report [QA-RELEASE-001-003](../qa/reports/RELEASE/QA-RELEASE-001-003.md) records the QA correction.

**Итог:** ARC-QA-RELEASE-001-QA-001 = **ARCHIVE PASS**; QA role READY; coordinator validation PASS. QA-RELEASE-001 remains **ACCEPTED — PASS WITH RISKS** on `bbe494e7ba127b560aba87d233551e53f1ab78de`. QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a and C8.1b statuses are unchanged. No gameplay or Release rerun was performed or required by this archive-only correction. No QA-owned files, game code, plans, Drive sharing, ownership, retention or BACKUP_LOG were changed.


## 03.12.2026 — DEC-012 / DEV-C8.1b: подготовительная фаза разрешена (исторический checkpoint; уточнён DEC-013)

Руководитель разрешил начать следующий этап проекта после закрытия QA-RELEASE-001 и ARC-QA-RELEASE-001-QA-001. **Следующий участник — программист.**

**Разрешённый первый шаг:** BOOTSTRAP на актуальном GitHub main, сверка игрового SHA и собственного STATE, поиск авторитетного источника согласованного объёма C8.1b, подготовка технического scope/handoff proposal.

**Обязательное ограничение:** C8.1b не оценён и не принят; отдельный handoff в текущем реестре не зарегистрирован. Не выводить объём из C8.1a и не додумывать задачи. Если подтверждённый источник C8.1b не найден, разработчик возвращает статус BLOCKED и задаёт руководителю конкретный вопрос. До явного одобрения точного объёма, архитектуры, инвариантов и критериев нельзя менять игровой код, DLL, сцены, настройки или интегрировать изменения.

**Ожидаемый результат подготовительной фазы:** подтверждённый base/game SHA; актуальный developer checkpoint в единственном разрешённом пути `plans/DEVELOPER_STATE.md`; источник C8.1b; handoff proposal с целью, объёмом/не-входит, инвариантами, файлами/функциями, архитектурными вариантами, тестами и намеренными поломками, критериями PASS/FAIL, рисками, откатом и ожидаемыми артефактами. Handoff draft сначала передаётся руководителю на согласование; после одобрения разработчик приступает к отдельному кандидату/patch.

**Следующая роль после одобрения кандидата:** QA — независимый аудит конкретного SHA. Только после QA verdict решение о приёмке принимает руководитель.

Основание: DEC-001 и строки DEV-C8.1b / QA-C8.1b-FINAL в этом реестре. C8.2 остаётся отложенным до измерений и отдельного решения; QA-003, QA-NATIVE-001, QA-LIFECYCLE-001 и PERF-C8.1a остаются отдельными задачами.

## 03.12.2026 — DEC-013: вариант B C8.1b согласован; обязательный контроль оптимизации перед геймплеем

**Решение руководителя:** утверждён вариант B (debug-инфраструктура + внешний воспроизводимый A/B harness). Подготовительная фаза DEC-012 завершена согласованием; разработчик приступает к подготовке отдельного эталонного кандидата, patch, handoff и тестовых инструментов. Это не готовый кандидат, не интеграция и не приёмка. Источник: [DEVELOPER_STATE на 83110e4](https://github.com/Vskurilov/goblin-survivors/blob/83110e46078d6455077baad88d6799adf909c6ab/plans/DEVELOPER_STATE.md), §§2, 4, 8–9, и явное решение руководителя от 03.12.2026. Игровая база: `bbe494e7ba127b560aba87d233551e53f1ab78de`.

### Согласованный scope C8.1b

- Изолированная конфигурация debug stress-сцены и актуализированный внешний A/B harness, Windows runner с fail-closed проверками, строгий comparator.
- Historical — фиксированный исторический пул; Current — фактический Spawner.enemy_pool; Custom — произвольный тестовый пул. Настройка через Inspector и CLI; без фиксированного ограничения количества типов (в частности, без лимита в шесть); фиксировать настроенный пул, веса/порядок и фактическое участие.
- Interactive — поддерживаемые изменения параметров в эксперименте; не обещать горячую смену backend/seed без безопасной переинициализации. Benchmark — неизменяемый snapshot условий; вмешательство аннулирует сопоставимость.
- Воспроизводимые функциональные проверки, строгие сравнения, CSV/traces, подтверждение backend и контроль чувствительности positive/negative/restored; полная матрица A/B для затронутых общих/нативных контрактов, без ослабления утверждённых assertions. Функциональные fixed-FPS/headless сравнения не подменяют GUI performance.
- Non-scope: производственная Main.tscn, gameplay, C++, Debug/Release DLL и игровые ресурсы остаются неизменными; сохранить GDScript fallback, игровые контракты, формулы, RNG, порядок событий/сигналов и Inspector/resources. Изменения разрешены в согласованной тестовой инфраструктуре, не в production. QA-003 / DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a остаются отдельными задачами, не закрываются автоматически. Строгий cross-backend parity FAIL по QA-003 не скрывать, не фильтровать и не выдавать за PASS.

**Передача:** эталонный patch/handoff с base/candidate identity, diff/списком файлов, шагами применения и отката, тестами, фактическими доказательствами, SHA-256 артефактов и проверкой неизменности DLL/production. Разработчик готовит отдельно, не пушит игровые изменения; интеграция за руководителем; QA независимо проверяет точный SHA, руководитель принимает. Архивирование уникальных артефактов каждой ролью — по MILESTONE_ARCHIVE_PROTOCOL. На момент регистрации кандидат/patch, новые тесты, измерения и verdict C8.1b отсутствуют (NOT RUN).

### Обязательная контрольная точка PERF-PRE-GAMEPLAY-001

Уточнение DEC-001: после внедрения и приёмки C8.1b и исправления багов отдельными согласованными задачами, но **до начала разработки геймплея**, пересмотреть исторический план предыдущего разработчика по углублённой оптимизации (RES-001 и последующие C8.1/C8.2 материалы), сверить с фактическим кодом и актуальными CSV. Объём исправлений багов не расширяется автоматически; оставшиеся риски/долги учитываются отдельно и требуют явного решения руководителя, если влияют на переход.

- Сопоставимые RAMP 1000/2000/3000, representative mixed, synthetic projectile stress отдельно от обычного arrows=0, mass death и другие необходимые измерения. Решающие замеры на ПК руководителя. Фиксировать SHA, Godot/сборку, платформу, native/fallback, сцены/ресурсы и их хеши, seed, фактическое число врагов и снарядов, режим, profiling on/off, повторяемость и raw CSV.
- Анализировать mean/P99/max, долю кадров выше 16,67 мс, скорость симуляции, разбивку _act/core/separation/Shots/render, пики смертей, актуальные bottlenecks и необходимый запас для будущих механик. Не выводить стабильные 60 FPS из среднего и не считать старые измерения актуальными.
- Результат: проверенная методика и доказательства, сопоставимые измерения, обоснованный целевой запас, ранжированные варианты с прогнозом отдельно от фактов, рисками, контрактами и тестами; решение руководителя о том, какие оптимизации необходимы до gameplay или почему текущего запаса достаточно. Любая необходимая оптимизация — отдельный согласованный срез с проверкой; необходимые работы выполнить до начала разработки gameplay.
- C8.2 остаётся отложенным и не запускается автоматически. PERF-001 после новых механик остаётся отдельной задачей; не заменяет эту контрольную точку. DESIGN-002 ожидает выполнения новых зависимостей.

**Статус:** DEV-C8.1b — согласован, подготовка кандидата; QA-C8.1b-FINAL — ожидает кандидата; PERF-PRE-GAMEPLAY-001 — запланирована, обязательная до геймплея; DEV-C8.2 — отложен. Технические вердикты C8.1a/QA-RELEASE-001 и существующие archive statuses не меняются.



## 04.12.2026 — DEC-014: защита контекста и аварийная преемственность

Руководитель согласовал обязательный процесс для координатора, разработчика и QA. Уникальные воспроизводимые артефакты, необходимые для следующего шага/аудита, владелец сохраняет сразу после создания/получения в каноническом GitHub/Drive; chat-local attachment не считается доступным другому чату.

- CHECKPOINT NOW запускает полный checkpoint; EMERGENCY HANDOFF приостанавливает обычную работу и запускает аварийную передачу по шаблону.
- Ассистент может выводить CHECKPOINT ADVISED / EMERGENCY HANDOFF только по наблюдаемым признакам в активном ответе. Точный остаток context window, проценты, число сообщений и фоновое предупреждение недоступны.
- Координатор проверяет и регистрирует, но не загружает чужие файлы; разработчик и QA сохраняют только собственные артефакты и обновляют только свои STATE.
- DEC-014 дополняет DEC-011: промежуточное сохранение не создаёт ARC на каждый файл; milestone manifest/readback идут по обычным триггерам. BK-* остаются отдельными backups.

Документы: CONTINUITY v1.2; MILESTONE_ARCHIVE v1.1; PROJECT_RULES v1.5 rule 28; ROLES v1.4; CT-09; RES-008; EMERGENCY_HANDOFF_TEMPLATE.md.

**Границы:** игровой код, C8.1b scope, DEC-013, QA verdict, GitHub write paths и Drive sharing/ownership/retention не менялись. ADM-010/CT-01—CT-08 не переоткрываются; ADM-013 — новая эксплуатационная проверка.

**Контрольная точка:** pre-change HEAD 3e08f06c48220d24ad9bcfa1ee64dc9ec03b4e6d; game SHA bbe494e7ba127b560aba87d233551e53f1ab78de; compare 93 ahead / 0 behind, игровые файлы не изменены. Draft-02.4b ZIP/patch помечены в Developer STATE как chat-local, не Drive; координатор не загружает их вместо разработчика. Upload/readback, CT-09, Windows/Godot runtime и новые измерения в этой сессии не выполнялись.

**ADM-013:** OPEN — документы опубликованы; role acknowledgement, сохранение файлов и CT-09 pending.
