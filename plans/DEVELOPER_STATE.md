# DEVELOPER_STATE — рабочее состояние разработчика

**Дата checkpoint:** 2026-12-04T09:00:31+03:00  
**Роль:** программист и соавтор  
**Владелец:** разработчик  
**Последний проверенный main HEAD до STATE-коммита:** `a65a7ef7adab319d724f9303e2e2613a89fee336`  
**Базовый SHA игрового кода C8.1b:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**Локальный кандидат:** Draft-02.4c, не commit. Candidate blob `scripts/debug/stress_test.gd`: `3d15f182ad03b9b3763fa3f517bbceff67519a43`. Source SHA-256: `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048`. Patch SHA-256: `39043cedcb666f3186059ec4095b4fc41cb5a6e367826aeb36bb2c8a9cbbfbfb`.

> Это актуальный краткий снимок. Предыдущий подробный STATE сохранён в Git history: [checkpoint до Draft-02.4c](https://github.com/Vskurilov/goblin-survivors/blob/3e08f06c48220d24ad9bcfa1ee64dc9ec03b4e6d/plans/DEVELOPER_STATE.md), blob `2b7532b95f477934517fe5ff1553250600f931eb`. Исторические детали и предыдущие ревизии не удалены из Git.

## 1. Текущая позиция

- **Активный срез:** DEV-C8.1b / P1, согласованный вариант B по DEC-013.
- **Стадия:** локальная реализация и offline validation; Draft-02.4c подготовлен и передан руководителю для Windows/Godot retest. Не QA READY, не интегрирован, не принят.
- **Согласованный scope:** Debug stress infrastructure + внешний воспроизводимый A/B harness; Historical / Current / Custom без фиксированного лимита типов; Inspector/CLI; Interactive/Benchmark; функциональные проверки, строгие сравнения, CSV/traces и sensitivity controls.
- **Non-scope:** production gameplay, Main.tscn, игровые ресурсы/формулы/контракты, C++, Debug/Release DLL, QA assertions. GDScript fallback сохраняется.
- **Текущий следующий gate:** только Windows/Godot `extended` для точного Draft-02.4c. Performance/endurance/full запрещены до PASS Interactive Native и GDScript.

## 2. Активная задача

- **ID:** DEV-C8.1b из [TASKS.md v2.5](../coordination/TASKS.md).
- **Цель/критерии:** выполнить согласованный вариант B; сохранить строгую функциональную проверку и reproducibility; получить корректные Native и GDScript Interactive evidence; затем отдельные performance, endurance и full прогоны, handoff и независимый QA.
- **Согласование:** руководитель, 03.12.2026, DEC-013; вариант B.
- **Зависимости:** Windows/Godot runtime на ПК руководителя; после runtime — независимая QA на точном candidate/evidence SHA; интеграция только руководителем.
- **Открытая задача не меняет:** DEBT-QA-003, QA-NATIVE-001, QA-LIFECYCLE-001, PERF-C8.1a; C8.2 отложен.

## 3. Последняя завершённая контрольная точка

### Draft-02.4b runtime — BLOCKED

Руководитель передал `C8.1b-draft02-evidence(2).zip`, размер 184,747 B, SHA-256 `7e274b3bab0a10fadb85fae6518596c45e5cc02cc80780651dbbc8c43a51f932`. ZIP CRC PASS; внутренний SHA256SUMS 156/156 PASS.

- 25 extended stress checks PASS; 4 negative setup cases EXPECTED_FAIL_CLEAN; reference byte-exact PASS; `extended-restored` PASS.
- Interactive Native Runner validation BLOCKED из-за Godot errors; Interactive GDScript NOT RUN.
- Установлены три дефекта: внешний `--script` probe не назначал `SceneTree.current_scene`; PASS marker использовал `%d` с Boolean; raw sidecar записал 30 кадров с временным seed 999 вместо run seed 7 (268 других кадров имели seed 7). Анализатор правильно отверг mixed-seed sidecar.
- Подробный разбор: `DRAFT-02-4B-RUNTIME-ANALYSIS-RU.md` внутри Draft-02.4c ZIP.

### Draft-02.4c — подготовлен

- Interactive probe назначает `current_scene = _scene` после добавления stress scene в root и до первого frame wait; это воспроизводит штатный F6-контекст stress_test.tscn. Production `AoeWeaponData` не менялся.
- PASS marker преобразует Boolean через `int(_native)`.
- `stress_test.gd` фиксирует immutable `_run_seed` при старте; CSV header и raw tick-frame sidecar используют этот snapshot.
- Runner запрещает bytecode writes до локальных импортов и в offline test subprocesses; version-specific `__pycache__/*.pyc` исключены из пакета.
- Единственный игровой patch target: `scripts/debug/stress_test.gd`. Изменение относительно 02.4b — только immutable run-seed snapshot (четыре строки diff); остальные изменения относятся к внешнему Runner/probe/docs.
- GitHub game code не изменён; patch не интегрирован; C++, DLL, Main.tscn и production gameplay не затронуты.

## 4. Архитектура и контракты

- Historical — фиксированный исторический пул; Current — фактический Spawner pool; Custom — произвольный упорядоченный пул, включая повторные entries/weights, без лимита шести типов.
- Benchmark — immutable snapshot; live changes в нём запрещены. Interactive изменения применяются между sample windows. Backend/seed/scenario требуют нового запуска.
- Уменьшение толпы использует Horde.remove без смерти/kill/XP/gem. Строгие comparator/assertions и GDScript fallback сохраняются.
- `current_scene` изменён только во внешнем probe; игровая функция создания AoE не менялась.
- `_run_seed` — debug evidence metadata snapshot; RNG и игровая логика не менялись.
- Не менять порядок событий/сигналов, формулы, RNG, native/fallback контракты, Inspector/resources или production scenes без отдельного согласования.

## 5. Техническая база и артефакты

| Артефакт | Полный SHA / версия | Статус | Ссылка / расположение |
|---|---|---|---|
| Git main | `a65a7ef7adab319d724f9303e2e2613a89fee336` | Проверен до STATE-коммита | [main](https://github.com/Vskurilov/goblin-survivors/commit/a65a7ef7adab319d724f9303e2e2613a89fee336) |
| Game base | `bbe494e7ba127b560aba87d233551e53f1ab78de` | Подтверждён; остаётся базой | [game commit](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) |
| Base stress blob | `bb498b066460372f720a61d1509d71d62459d6b9` | Проверен | Git base |
| Candidate stress blob | `3d15f182ad03b9b3763fa3f517bbceff67519a43` | Локальный Draft-02.4c | Внутри ZIP |
| Candidate source | 75,449 B; SHA-256 `eeac51f742771eacba35c36b35b6506e2160b4a911d8e46feb8d3354405e8048` | Проверен | `reference/stress_test.gd` |
| Patch | 46,465 B; SHA-256 `39043cedcb666f3186059ec4095b4fc41cb5a6e367826aeb36bb2c8a9cbbfbfb` | Exact-base apply/reverse PASS; не интегрирован | Внутри ZIP; локальная копия `/mnt/data/C8.1b-Draft-02-4c-Standalone.patch` |
| Candidate ZIP | 4,685,096 B; SHA-256 `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937` | ZIP CRC PASS; manifest 35 files; SHA256SUMS 36/36; 37 entries; pycache отсутствует | [Drive Handoffs](https://drive.google.com/file/d/1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q/view); file ID `1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q`; parent `03_DEVELOPMENT/Handoffs` |
| Handoff | 4,719 B; SHA-256 `f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd` | Uploaded; raw readback matched | [Drive Handoff](https://docs.google.com/document/d/1vLlGVluvIsylQnl0HoouK8guN3vAm4ln/edit); file ID `1vLlGVluvIsylQnl0HoouK8guN3vAm4ln` |
| Debug / Release DLL | N/A new build | Не пересобирались; не изменялись | C8.1b non-scope |

Drive metadata for ZIP and handoff confirms correct parent folder, MIME, size and SHA-256. Both files were fetched back as raw bytes; byte count and SHA-256 match local originals. ZIP readback additionally passed CRC and SHA256SUMS 36/36. Drive sharing не менялось; файлы остаются приватными для подключённой учётной записи. Patch входит в ZIP; отдельная загрузка raw patch в Patches не выполнена.

## 6. Проверки и измерения

| Проверка | Где / окружение | SHA | Фактический результат | Артефакт |
|---|---|---|---|---|
| Draft-02.4b extended | Windows 11 / Godot 4.6.3 Steam / ПК руководителя | base `bbe494e`, evidence SHA `7e274b3...` | 25 PASS; 4 EXPECTED_FAIL_CLEAN; reference PASS; Interactive Native BLOCKED by Godot errors | Evidence ZIP выше |
| Draft-02.4b Interactive GDScript | Windows/Godot | 02.4b | NOT RUN | Native остановил gate |
| Draft-02.4c selftest | Linux / Python 3.13 | Candidate package SHA выше | 12/12 PASS | `tools/selftest.py` |
| Draft-02.4c extended offline | Linux / Python 3.13 | Candidate package SHA выше | 6/6 PASS | `tools/test_extended.py` |
| Draft-02.4c analysis offline | Linux / Python 3.13 | Candidate package SHA выше | 6/6 PASS | `tools/test_analysis.py` |
| Draft-02.4c interactive offline | Linux / Python 3.13 | Candidate package SHA выше | 15/15 PASS | `tools/test_interactive.py` |
| Offline total | Linux / Python 3.13 | Candidate package SHA выше | 39/39 PASS | Draft-02.4c ZIP |
| Python compile / Runner --help | Linux / Python 3.13 | Candidate package SHA выше | PASS / PASS; Runner не создаёт pycache | Draft-02.4c ZIP |
| Patch apply/reverse | Exact base blob `bb498b0...` | Patch SHA выше | PASS; resulting blob `3d15f182ad03b9b3763fa3f517bbceff67519a43` | Patch in ZIP |
| ZIP/manifest/checksums | Local + Drive raw readback | ZIP SHA выше | CRC PASS; manifest 35/35; SHA256SUMS 36/36 | Drive ZIP |
| Windows/Godot import/parse/runtime 02.4c | ПК руководителя | Draft-02.4c | NOT RUN | Ожидается |
| Interactive Native/GDScript 02.4c | ПК руководителя | Draft-02.4c | NOT RUN | Ожидается |
| Performance/endurance/full/Release | — | — | NOT RUN | Не запускать до Extended PASS |
| Независимый QA C8.1b | — | — | NOT RUN | После точного runtime candidate/evidence |

Diagnostic-only re-analysis Draft-02.4b sidecar after normalizing the 30 known contaminated seed labels produced 298 frames and exact quantiles, but this is not accepted evidence or a performance result: original sidecar is invalid and Godot logged errors. No performance conclusions are drawn.

## 7. Открытые вопросы, дефекты и технический долг

| ID | Состояние | Факт / ограничение | Требуемое действие |
|---|---|---|---|
| DEV-C8.1b | IN PROGRESS / runtime gate pending | Draft-02.4c offline PASS; Windows runtime NOT RUN | Руководитель запускает extended; затем разбор evidence |
| QA-C8.1b-FINAL | PENDING | Независимый аудит не начинался | QA проверяет точный кандидат и evidence после runtime |
| DEBT-QA-003 | OPEN / strict parity FAIL | Не закрывается этим срезом | Отдельное решение; assertions не ослаблять |
| QA-NATIVE-001 | OPEN | C++ mutation/rebuild NOT RUN | Отдельная задача |
| QA-LIFECYCLE-001 | OPEN | Per-target/callback покрытие неполное | Отдельная задача |
| PERF-C8.1a | OPEN | Сопоставимые RAMP 2000/3000 данные ожидаются | Не выдавать smoke за performance |
| PERF-PRE-GAMEPLAY-001 | REQUIRED / planned | Обязательная контрольная точка после C8.1b и согласованных bugfix, до gameplay | Пересмотреть исторический план и выполнить сопоставимые измерения; решение руководителя |
| DEV-C8.2 | DEFERRED | Не запускать автоматически | Только после PERF-PRE-GAMEPLAY-001 и отдельного решения |

## 8. Зависимости и передача

- **От руководителя:** выполнить Windows/Godot Extended на точном ZIP Draft-02.4c; передать evidence ZIP.
- **От QA:** после подготовки точного runtime candidate/evidence выполнить независимый аудит; не считать offline tests runtime.
- **От координатора:** зарегистрировать будущий milestone archive после обычного триггера; не загружать мои файлы вместо меня.
- **Передано:** ZIP и handoff сохранены в 03_DEVELOPMENT/Handoffs; raw readback проверен. Patch содержится в ZIP.
- **Блокер:** в текущем окружении разработчика нет Windows/Godot runtime; решающий запуск выполняется на ПК руководителя.

## 9. Точный следующий шаг

**Действие:** распаковать Draft-02.4c в новую папку `E:\godot\C8.1b-Developer-Draft-02-4c-INTERACTIVE-CONTEXT-SEED-FIX` и выполнить только `-Mode extended`:

```powershell
cd E:\godot\C8.1b-Developer-Draft-02-4c-INTERACTIVE-CONTEXT-SEED-FIX
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

.\Run-C8.1b-Draft.ps1 `
  -Repository 'C:\Users\Виталий\Documents\goblin-survivors-main-(2)' `
  -GodotExe 'E:\SteamLibrary\steamapps\common\Godot Engine\godot.windows.opt.tools.64.exe' `
  -Mode extended
```

**Исполнитель:** руководитель на своём Windows/Godot ПК.  
**Предусловие:** использовать точный ZIP SHA-256 `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937`; не распаковывать поверх предыдущих ревизий. Дополнительная переменная `PYTHONDONTWRITEBYTECODE` не требуется.  
**Ожидаемый результат:** `PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY`; runner revision `DRAFT-02.4c-INTERACTIVE-CONTEXT-SEED-FIX`; Interactive Native PASS и GDScript PASS; оба CSV и оба sidecar; единый исходный seed в каждом sidecar; семь валидных live updates; restart-only seed/backend rejection; отсутствие Godot errors и profiling errors.  
**Критерий завершения:** полный evidence ZIP получен, его SHA/manifest проверены, отчёт и логи проанализированы. При любом FAIL сохранить evidence и остановиться для анализа. До Extended PASS не запускать performance, endurance или full.

## 10. Границы полномочий и предупреждения

- Единственный разрешённый GitHub write path разработчика: `plans/DEVELOPER_STATE.md`.
- Не изменять coordination/, qa/, другие plans/, игровой C++, DLL, Main.tscn, stress_test.tscn, ресурсы, gameplay, формулы, сигналы/порядок событий или QA assertions.
- Не интегрировать патч в main, не force-push, не объявлять собственный срез принятым.
- Не менять Drive sharing/ownership/retention; не перезаписывать и не удалять существующие артефакты.
- Любые новые runtime findings фиксировать как факты только по evidence; статические проверки не подменяют запуск.

## 11. Milestone archive checkpoint

- **Milestone:** DEV-C8.1b, не завершён; **formal ARC status: ARCHIVE PENDING** до завершения/принятия milestone.
- **DEC-014 interim preservation:** выполнено немедленное сохранение уникальных файлов разработчика в уже утверждённую папку `03_DEVELOPMENT/Handoffs`.
- **ZIP:** Drive ID `1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q`, 4,685,096 B, SHA-256 `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937`; metadata и raw byte readback совпали; ZIP CRC PASS, SHA256SUMS 36/36.
- **Handoff:** Drive ID `1vLlGVluvIsylQnl0HoouK8guN3vAm4ln`, 4,719 B, SHA-256 `f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd`; metadata и raw byte readback совпали.
- **Patch:** включён в ZIP, SHA-256 указан в §5; отдельная raw patch upload не выполнена.
- **Coordinator registration:** PENDING; координатору передаются file IDs/links и integrity results. ARC manifest не создаётся на каждый промежуточный файл; оформить по DEC-011 при обычном milestone trigger.
- Drive sharing/ownership/retention не менялись.

## 12. Источники, проверенные при checkpoint

| Источник | Что проверено | Полная ссылка / SHA |
|---|---|---|
| PROJECT_RULES / ROLES | PROJECT_RULES v1.5 / ROLES v1.4; DEC-014, права и owner-based preservation | [PROJECT_RULES](../coordination/PROJECT_RULES.md), blob `8ccd29bc77fdf815e2662ef393814fc85e8dee12`; [ROLES](../coordination/ROLES.md), blob `438ed1430a537b0bdac2a9536477991489e6105c` |
| CONTINUITY / archive protocol | CONTINUITY v1.2 / MILESTONE_ARCHIVE v1.1; §12 DEC-014 | [CONTINUITY_PROTOCOL](../coordination/CONTINUITY_PROTOCOL.md), blob `b02eade8023317bb00e15aa178248a4970e08252`; [MILESTONE_ARCHIVE_PROTOCOL](../coordination/MILESTONE_ARCHIVE_PROTOCOL.md), blob `3bc41dcceaf73dd6602278721d4aa98d71c4a50a` |
| TASKS / DEV_LOG | TASKS v2.5, DEV-C8.1b P1, ADM-013 pending | [TASKS](../coordination/TASKS.md), blob `2870940a0917bf356bfd021191c901faeff1ca9b`; [DEV_LOG](../coordination/DEV_LOG.md), blob `5962d27fe3b8644740a27d90f7b6dc0dfaba89bd` |
| RESOURCE_INDEX | Canonical Drive folders, RES/ARC records, DEC-014 | [RESOURCE_INDEX](../coordination/RESOURCE_INDEX.md), blob `60d552223982c5d013cb757cd4da46eb097588a2` |
| STATE template | Required 12-section checkpoint structure | [DEVELOPER_STATE_TEMPLATE](../coordination/templates/DEVELOPER_STATE_TEMPLATE.md), blob `9359038bec6a38075f5232643db75b6434423cba` |
| Git history | HEAD and game base compared separately; no game paths changed | [main HEAD](https://github.com/Vskurilov/goblin-survivors/commit/a65a7ef7adab319d724f9303e2e2613a89fee336), [game base](https://github.com/Vskurilov/goblin-survivors/commit/bbe494e7ba127b560aba87d233551e53f1ab78de) |
| Runtime evidence | Draft-02.4b evidence inspected and hashed | `7e274b3bab0a10fadb85fae6518596c45e5cc02cc80780651dbbc8c43a51f932` |
| Candidate / handoff | Draft-02.4c package and Drive raw readback verified | ZIP `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937`; handoff `f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd` |

**Недоступные/непроверенные источники:** Windows/Godot runtime Draft-02.4c; Interactive Native/GDScript 02.4c; performance/endurance/full/Release; независимый QA; финальная приёмка руководителем. Эти проверки остаются NOT RUN.
