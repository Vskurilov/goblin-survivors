# Beard ’n’ Horde — независимая проверка качества

Версия 1.7 | 09.12.2026 | Владелец: QA. ADM-017 D.6, редактура по прямому поручению руководителя. [v1.6](https://github.com/Vskurilov/goblin-survivors/blob/78661e963a102521ccaa78d8d19cbaee229626ce/qa/README.md).

QA-методика и независимые отчёты точного кандидата; полномочия, verdict и публикация — QA_RULES. Этот индекс не заменяет отчёт, TASKS или решение руководителя.

## Навигация

| Документ | Назначение |
|---|---|
| [QA_STATE.md](QA_STATE.md) | Актуальная рабочая точка QA, ограничения и следующий шаг |
| [QA_RULES.md](QA_RULES.md) | Полномочия, независимость, verdict и публикация |
| [TEST_PLAN.md](TEST_PLAN.md) | Методика проверок; конкретные критерии — утверждённые задачи и контракты |
| [REGRESSION.md](REGRESSION.md) | Каталог регрессионных проверок, не реестр выполненных тестов |
| [REPORT_TEMPLATE.md](REPORT_TEMPLATE.md) | Шаблон заключения, RT-01—09 |
| [TASKS](../coordination/TASKS.md) / [DEV_LOG](../coordination/DEV_LOG.md) | Канонические статусы задач/критерии и решения руководителя |
| [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md) | Идентичность и расположение evidence, архивные статусы и manifest |

Первый вход — [PROJECT_ENTRYPOINT](../coordination/PROJECT_ENTRYPOINT.md); профиль и действующий BOOTSTRAP — QA_RULES. До согласованной активации ADM-017 прежнее чтение и регистрация.

## Текущая навигация

Точные задачи, критерии, ограничения DEC-013/016 и следующий шаг — [QA_STATE](QA_STATE.md), [TASKS — DEC-016](../coordination/TASKS.md#dec-016--решение-руководителя-08122026-2237-0300), [решение DEV_LOG](https://github.com/Vskurilov/goblin-survivors/blob/6d1977e262fcca28ce66e371b55ff68472e0a527/coordination/DEV_LOG.md#L1044-L1055), [RH-A-003](reports/C8.1/QA-C8.1b-RH-A-003.md). Не переносить исторические verdict на новый кандидат. Архивные статусы и открытые обязательства — RESOURCE_INDEX; не смешивать архивную регистрацию с техническим PASS.

## Публикация отчётов

QA создаёт `reports/<slice>/QA-<slice>-<NNN>.md` или `reports/audits/QA-AUDIT-<NNN>.md` при первой публикации (Git не хранит пустые папки). README — только крупные принятые этапы и финальные Release-проверки (ссылка, дата, точный SHA/ID кандидата, verdict). Промежуточные отчёты остаются в reports/ и доступны через QA_STATE. Публикация, повторные проверки, STATE и архивирование — QA_RULES и REPORT_TEMPLATE.

## История крупных этапов и Release-проверок

В текущем README оставлены только итоговые проверки крупных принятых этапов. Ниже — исходные формулировки итоговых записей; их scope не расширяется. C8.1b не включён в историю принятых релизов: полный QA и приёмка ещё не завершены.

| Задача | Отчёт | Статус |
|---|---|---|
| QA-DOC-C8.1a-FINAL | [QA-C8.1a-FINAL](reports/C8.1/QA-C8.1a-FINAL.md), 02.12.2026; опубликованный код `bbe494e7ba127b560aba87d233551e53f1ab78de` | PASS WITH RISKS: C8.1a принят и закрыт руководителем; остаточные задачи Release/runtime, C++ mutation, performance и lifecycle ведутся отдельно; C8.1b не оценён |
| QA-RELEASE-001 | [QA-RELEASE-001-002 — финальный аудит Runner v4](reports/RELEASE/QA-RELEASE-001-002.md), 03.12.2026; игровой SHA `bbe494e7ba127b560aba87d233551e53f1ab78de` | ACCEPTED — PASS WITH RISKS: 6/6 Release traces same-backend byte-identical; Release DLL load and lifecycle confirmed; strict Native/GDScript FAIL = known QA-003; Runner v4 CRLF count defect documented. Архив впоследствии закрыт координатором: ARC ARCHIVE PASS, 04.12.2026 (см. RESOURCE_INDEX/TASKS и QA-RELEASE-001-003) |

Полный исторический индекс всех 12 проверок (включая промежуточные FAIL/BLOCKED, evidence-аудиты и archive-only проверку) сохранён в [точной редакции README v1.5](https://github.com/Vskurilov/goblin-survivors/blob/6bc0c84a4f546405a2010b893ebd93f3db933a17/qa/README.md). Все отчёты остаются неизменными в [reports/](https://github.com/Vskurilov/goblin-survivors/tree/6bc0c84a4f546405a2010b893ebd93f3db933a17/qa/reports); актуальная навигация, ограничения и последний независимый verdict — [QA_STATE](QA_STATE.md). Исторические результаты не удаляются и не пересматриваются; новые заключения публикуются отдельными отчётами.
