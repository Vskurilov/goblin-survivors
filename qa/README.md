# Beard ’n’ Horde — независимая проверка качества

Версия 1.6 | 09.12.2026 | Владелец: QA-инженер. Основание: ADM-017 / C.2, CO-04/22–24/27–30, DEC-016. [Предыдущая редакция v1.5](https://github.com/Vskurilov/goblin-survivors/blob/6bc0c84a4f546405a2010b893ebd93f3db933a17/qa/README.md).

Площадка утверждена руководителем. Здесь хранятся методики и независимые заключения, привязанные к точной проверенной версии. QA рекомендует verdict; интеграция и окончательная приёмка — за руководителем. Этот индекс не заменяет QA-отчёт, реестр задач или решение руководителя.

## Навигация

| Документ | Назначение |
|---|---|
| [QA_STATE.md](QA_STATE.md) | Актуальная рабочая точка QA, ограничения и следующий шаг |
| [QA_RULES.md](QA_RULES.md) | Полномочия, независимость, verdict и публикация |
| [TEST_PLAN.md](TEST_PLAN.md) | Методика проверок; конкретные критерии — утверждённые задачи и контракты |
| [REGRESSION.md](REGRESSION.md) | Каталог регрессионных проверок, не реестр выполненных тестов |
| [REPORT_TEMPLATE.md](REPORT_TEMPLATE.md) | Шаблон заключения; синхронизация — отдельный этап D ADM-017 |
| [TASKS](../coordination/TASKS.md) / [DEV_LOG](../coordination/DEV_LOG.md) | Канонические статусы задач/критерии и решения руководителя |
| [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md) | Идентичность и расположение evidence, архивные статусы и manifest |

Первый вход — [PROJECT_ENTRYPOINT](../coordination/PROJECT_ENTRYPOINT.md), затем BOOTSTRAP по [CONTINUITY_PROTOCOL v1.7](../coordination/CONTINUITY_PROTOCOL.md) §4 и QA_RULES. Действуют [PROJECT_RULES v2.0](../coordination/PROJECT_RULES.md) (29 правил), [ROLES v2.0](../coordination/ROLES.md), [CONTINUITY_ACCEPTANCE_TEST v1.6](../coordination/CONTINUITY_ACCEPTANCE_TEST.md) и [MILESTONE_ARCHIVE_PROTOCOL v1.4](../coordination/MILESTONE_ARCHIVE_PROTOCOL.md). До общей согласованной активации ADM-017 прежний обязательный объём чтения и порядок архивной регистрации сохраняются; DEV_LOG INDEX по DL-11. Новые CT не выполнены этой редакцией.

## Текущая навигация по C8.1b

На дату редакции: [QA_STATE](QA_STATE.md), [TASKS — DEC-016](../coordination/TASKS.md#dec-016--решение-руководителя-08122026-2237-0300), [точное решение в DEV_LOG](https://github.com/Vskurilov/goblin-survivors/blob/6d1977e262fcca28ce66e371b55ff68472e0a527/coordination/DEV_LOG.md#L1044-L1055). Перед действием сверить свежий HEAD и канонические источники.

- RH-A-003 остаётся BLOCKED. DEC-016 принял функциональную достаточность S09.6 только для exact frozen 02.4x с документированной variance, не strict PASS и не Performance PASS. Raw BLOCKED_OR_FAILED и Developer PASS_WITH_ENVIRONMENT_VARIANCE сохранены. TI1 — targeted PASS, не замена Runner.
- R14/R15 PARTIAL: разрешена подготовка контрактов и тест-матрицы, не реализация и не defer. Следующий технический шаг QA — независимое review проекта контрактов/матрицы после handoff Developer (DEV-C8.1b-RH-A-R14R15-PLAN); точная Performance boundary требует отдельного утверждения. Прежний критерий QA-C8.1b-FINAL действует до него. Full FAIL_STRICT / DEBT-QA-003 не отменены. S03/S04/S05/S08 остаются PARTIAL; R05/RH-B отдельно; замена исторических 02.4e evidence и Release/natural-spawner требуют отдельного решения. C8.1b не принят и кандидат не интегрирован. Полные ограничения — TASKS и QA_STATE.
- Архивная регистрация ARC-C8.1b-DEV-001, ARC-C8.1b-TI1-DEV-001 и ARC-C8.1b-RH-A-003-QA-001 завершена: ARCHIVE PASS по RESOURCE_INDEX и TASKS. Это не технический PASS; исторические отметки ARCHIVE PENDING в отчётах относятся к моменту публикации. Остальные архивные ограничения — RESOURCE_INDEX; новые загрузки не требуются для этих зарегистрированных пакетов.

## Публикация отчётов

QA создаёт `reports/<slice>/QA-<slice>-<NNN>.md` или `reports/audits/QA-AUDIT-<NNN>.md` при первой публикации (Git не хранит пустые папки). Ведёт компактную историю крупных принятых этапов и финальных Release-проверок в этом индексе (ссылка, дата, точный SHA/идентификатор кандидата, verdict); промежуточные отчёты доступны в reports/ и через QA_STATE. Собственный STATE обновляет по протоколу. Повторная проверка или содержательное исправление заключения — новый связанный ID, не замена прежнего verdict. Безопасная публикация, проверка commit/diff/blob/readback и передача — QA_RULES и правило 16 PROJECT_RULES. Уникальные QA evidence сохраняются в 02_QA по архивному протоколу; не дублировать чужие артефакты и не менять доступы. Публичный GitHub: секреты, персональные данные, закрытые логи, непубличные планы и тяжёлые архивы не публиковать.

## История крупных этапов и Release-проверок

В текущем README оставлены только итоговые проверки крупных принятых этапов. Ниже — исходные формулировки итоговых записей; их scope не расширяется. C8.1b не включён в историю принятых релизов: полный QA и приёмка ещё не завершены.

| Задача | Отчёт | Статус |
|---|---|---|
| QA-DOC-C8.1a-FINAL | [QA-C8.1a-FINAL](reports/C8.1/QA-C8.1a-FINAL.md), 02.12.2026; опубликованный код `bbe494e7ba127b560aba87d233551e53f1ab78de` | PASS WITH RISKS: C8.1a принят и закрыт руководителем; остаточные задачи Release/runtime, C++ mutation, performance и lifecycle ведутся отдельно; C8.1b не оценён |
| QA-RELEASE-001 | [QA-RELEASE-001-002 — финальный аудит Runner v4](reports/RELEASE/QA-RELEASE-001-002.md), 03.12.2026; игровой SHA `bbe494e7ba127b560aba87d233551e53f1ab78de` | ACCEPTED — PASS WITH RISKS: 6/6 Release traces same-backend byte-identical; Release DLL load and lifecycle confirmed; strict Native/GDScript FAIL = known QA-003; Runner v4 CRLF count defect documented. Архив впоследствии закрыт координатором: ARC ARCHIVE PASS, 04.12.2026 (см. RESOURCE_INDEX/TASKS и QA-RELEASE-001-003) |

Полный исторический индекс всех 12 проверок (включая промежуточные FAIL/BLOCKED, evidence-аудиты и archive-only проверку) сохранён в [точной редакции README v1.5](https://github.com/Vskurilov/goblin-survivors/blob/6bc0c84a4f546405a2010b893ebd93f3db933a17/qa/README.md). Все отчёты остаются неизменными в [reports/](https://github.com/Vskurilov/goblin-survivors/tree/6bc0c84a4f546405a2010b893ebd93f3db933a17/qa/reports); актуальная навигация, ограничения и последний независимый verdict — [QA_STATE](QA_STATE.md). Исторические результаты не удаляются и не пересматриваются; новые заключения публикуются отдельными отчётами.
