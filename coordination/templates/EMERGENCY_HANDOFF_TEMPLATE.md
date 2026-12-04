# Beard ’n’ Horde — EMERGENCY HANDOFF TEMPLATE

**Тип:** CHECKPOINT NOW / EMERGENCY HANDOFF  
**Дата/время (ISO 8601 + timezone):**  
**Роль / владелец / чат:**  
**Задача / milestone:**  
**Статус:** PASS / PARTIAL / BLOCKED  
**Причина checkpoint:**  

## 1. Контрольная точка Git
- Repository / branch:
- Current main HEAD (full SHA):
- Game/source SHA (full SHA):
- Base SHA / candidate SHA:
- Patch SHA-256:
- Debug DLL SHA-256:
- Release DLL SHA-256:
- Последний собственный STATE path / commit / blob SHA:
- Commit SHA этого checkpoint:

## 2. Локальное состояние
- Рабочая папка / environment:
- Branch:
- Результат git status --short:
- Полный diff / patch location:
- Новые / изменённые / удалённые файлы:
- Dirty working tree:
- Пользовательские изменения, которые нельзя сбрасывать:
- Не выполнять reset/clean/revert без отдельного разрешения.

## 3. Вложения и артефакты
Перечислить каждый уникальный файл после последнего checkpoint. Chat-local attachment не считается доступным новому чату.

| Файл / версия | Владелец | Размер bytes | Source SHA-256 | Канонический URL / Drive file ID / GitHub path | Uploaded SHA-256 | MIME / parent | Статус / способ проверки |
|---|---|---:|---|---|---|---|---|
| | | | | | | | |

Статусы: VERIFIED / CHAT-LOCAL / LOCAL-ONLY / BLOCKED / N/A. Идентичный ресурс переиспользовать по SHA-256; не создавать дубликат.

## 4. Фактически выполненные проверки
| Проверка | SHA / окружение / run ID | PASS / FAIL / BLOCKED / NOT RUN | Evidence URL / ID |
|---|---|---|---|
| | | | |

Не выдавать static/offline checks за runtime.

## 5. Решения и полномочия
- Последние решения руководителя и ссылки:
- Согласованный scope / non-scope:
- Игровые контракты / формулы / порядок событий, которые нельзя менять:
- Открытые дефекты и долги:
- Разрешённый путь записи STATE:
- Запрещённые этой роли действия:

## 6. Блокеры и незавершённая работа
| Пункт | Фактическое состояние | Что требуется | Ответственный |
|---|---|---|---|
| | | | |

## 7. Следующий шаг
Исполнитель:
Точное действие:
Предусловие:
Ожидаемый результат:
Критерий завершения:

## 8. Bootstrap нового чата
Текст должен требовать:
1. Прочитать актуальные PROJECT_RULES, ROLES, CONTINUITY_PROTOCOL, RESOURCE_INDEX, TASKS, DEV_LOG и собственный STATE.
2. Получить свежий main HEAD и отдельно игровой SHA.
3. Открыть канонические артефакты и сверить file ID / SHA-256.
4. Проверить CHAT-LOCAL/LOCAL-ONLY/BLOCKED элементы.
5. Не повторять завершённые действия и не начинать работу до перечисления расхождений/блокеров.
6. Подтвердить роль, полномочия, задачу и точный следующий шаг.

## 9. Итог
- Checkpoint complete: YES / NO
- Canonical artifacts verified: YES / PARTIAL / NO
- STATE published and read back: YES / NO
- New-chat bootstrap prepared: YES / NO
- Overall handoff: PASS / PARTIAL / BLOCKED

**Ограничение:** шаблон не подтверждает фактическую загрузку файлов, тестирование, интеграцию или приёмку.