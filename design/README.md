# Beard ’n’ Horde — геймдизайн

Версия 1.2 | 08.12.2026 | Основание: DEC-015, ADM-017 / C.3  
Владелец: ассистент геймдизайнера.

Площадка RES-018 для документации роли и единственного рабочего STATE. Публикация фиксирует версию документа, но не утверждает игровое решение.

## Состав и вход в работу

| Документ | Назначение |
|---|---|
| [DESIGN_RULES.md](DESIGN_RULES.md) | Профильные обязанности, полномочия, BOOTSTRAP, пять столпов, ограничения и gates |
| `design/DESIGNER_STATE.md` | Единственный живой STATE; наличие проверить на закреплённом HEAD. При отсутствии фиксировать факт; создаёт владелец при отдельном ADM-015 |
| [DESIGNER_STATE_TEMPLATE.md](../coordination/templates/DESIGNER_STATE_TEMPLATE.md) | Утверждённый шаблон собственного STATE |

Начинать с [PROJECT_ENTRYPOINT.md](../coordination/PROJECT_ENTRYPOINT.md), затем следовать DESIGN_RULES и [CONTINUITY_PROTOCOL.md](../coordination/CONTINUITY_PROTOCOL.md) §4. До согласованной активации ADM-017 сохранять прежний обязательный объём чтения, включая полный DEV_LOG; после активации — A/B/C/D по этим регламентам. Эта редакция не активирует новый режим.

## Канонические источники

| Вопрос | Источник |
|---|---|
| Общие правила, полномочия, handoff | [PROJECT_RULES](../coordination/PROJECT_RULES.md), [ROLES](../coordination/ROLES.md) |
| Активные задачи, критерии и зависимости | [TASKS](../coordination/TASKS.md): DESIGN-001/002, PERF-PRE-GAMEPLAY-001, BACKUP-001, ADM-015/017 |
| Утверждённые решения и история | [DEV_LOG](../coordination/DEV_LOG.md): DEC-013, DEC-015, DEC-016 и CO-01—30 |
| Ресурсы, версии, архивные статусы | [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md): RES-001/017/018 |
| Технические verdict | [QA](../qa/README.md) и соответствующие первичные отчёты |
| Преемственность и испытания | [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md), [CONTINUITY_ACCEPTANCE_TEST](../coordination/CONTINUITY_ACCEPTANCE_TEST.md) |
| Архивирование и бэкап | [MILESTONE_ARCHIVE_PROTOCOL](../coordination/MILESTONE_ARCHIVE_PROTOCOL.md), [BACKUP_LOG](../coordination/BACKUP_LOG.md) |

RES-001 (25.10.2026) содержит GDD v1.11, game_design_core.md v0.7 и game_design_run_arc.md v0.4: исторические дизайн-источники, не автоматически действующий roadmap. Утверждённые последующие решения и зависимости сверять по канону. Не переносить GDD в design/ без решения.

Собственные уникальные материалы — 05_DESIGN (RES-017), по архивному протоколу; committed Markdown не дублировать.

## Границы

DEC-015 и текущие игровые gates — в DESIGN_RULES; подготовка роли и административная оптимизация не разрешают запуск DESIGN-002. ADM-015 и ADM-017 имеют самостоятельные критерии; READY и закрытие определяются только после предусмотренных проверок и решения руководителя.
