# Beard ’n’ Horde — независимая проверка качества

Версия 1.5 | 08.12.2026 | Владелец: QA-инженер.

Площадка утверждена руководителем. Здесь хранятся методики и независимые заключения, привязанные к проверенному SHA. Единый реестр задач и дефектов — [coordination/TASKS.md](../coordination/TASKS.md); общие правила — [PROJECT_RULES.md](../coordination/PROJECT_RULES.md), роли — [ROLES.md](../coordination/ROLES.md).

| Документ | Назначение |
|---|---|
| [QA_RULES.md](QA_RULES.md) | Полномочия, независимость, статусы и публикация |
| [TEST_PLAN.md](TEST_PLAN.md) | Стратегия проверки срезов и критерии |
| [REGRESSION.md](REGRESSION.md) | Каталог регрессионных проверок |
| [REPORT_TEMPLATE.md](REPORT_TEMPLATE.md) | Шаблон заключения |
 
## Публикация отчётов

QA создаёт `reports/<slice>/QA-<slice>-<NNN>.md` или `reports/audits/QA-AUDIT-<NNN>.md` при первой публикации (Git не хранит пустые папки). Обновляет этот индекс ссылкой, датой, проверенным SHA и verdict. Повторная проверка — новый ID. Не заменять прежнее заключение.

| Задача | Отчёт | Статус |
|---|---|---|
| QA-C8.1AB | [QA-C8.1AB-001](reports/C8.1/QA-C8.1AB-001.md), 02.12.2026; код `e832a45`, локальный кандидат C8.1a | FAIL: a — строгая parity; b — BLOCKED |
| QA-C8.1AB | [QA-C8.1AB-002](reports/C8.1/QA-C8.1AB-002.md), 02.12.2026; база кода `e832a45`, локальный кандидат C8.1a | PASS WITH RISKS: функциональный срез a; Release/публикация pending; b не оценён |
| QA-DOC-C8.1a-FINAL | [QA-C8.1a-FINAL](reports/C8.1/QA-C8.1a-FINAL.md), 02.12.2026; опубликованный код `bbe494e7ba127b560aba87d233551e53f1ab78de` | PASS WITH RISKS: C8.1a принят и закрыт руководителем; остаточные задачи Release/runtime, C++ mutation, performance и lifecycle ведутся отдельно; C8.1b не оценён |
| QA-C8.1b-EVIDENCE-001 | [QA-C8.1b-EVIDENCE-001](reports/C8.1/QA-C8.1b-EVIDENCE-001.md), 05.12.2026; game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`; RES-014 | PASS WITH RISKS: scoped verdict for five-minute DEBUG High-Density Endurance evidence only; follow-up 002 corrects the OS description and expands the independent audit |
| QA-C8.1b-EVIDENCE-002 | [QA-C8.1b-EVIDENCE-002](reports/C8.1/QA-C8.1b-EVIDENCE-002.md), 05.12.2026; game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`; RES-014 | PASS WITH RISKS: repeat independent audit, ZIP/SHA/CSV/log/process checks and 70/70 offline rerun; environment corrected to Windows 11 build 22631; full QA-C8.1b-FINAL remains PARTIAL / PENDING / BLOCKED |
| QA-C8.1b-RUNNER-AUDIT-001 | [QA-C8.1b-RUNNER-AUDIT-001](reports/C8.1/QA-C8.1b-RUNNER-AUDIT-001.md), 05.12.2026; Draft-02.4h kit SHA-256 `8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0` | FAIL: Runner as sole automated gate; 70/70 stock tests, 18/18 reproduced counterexamples, 9 additional static observations; RES-014 scoped PASS WITH RISKS preserved; exact 2.4h Extended/Full evidence independently checked, Full FAIL_STRICT known debt; [reproduction ZIP](https://drive.google.com/file/d/1q1i_Z6Vb-_PkWwzUxCLaNzNlTwwYRB-U/view?usp=drivesdk) |
| QA-C8.1b-RH-A-001 | [QA-C8.1b-RH-A-001](reports/C8.1/QA-C8.1b-RH-A-001.md), 06.12.2026; game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`; Runner 02.4i SHA-256 `e6bdd51bb6ef849c3f41620404c397c6aa733eb41c555a38c588f358798ce3f9` | FAIL: mandatory RH-A Runner criteria not met; offline 75/75 PASS, but residual R/S counterexamples and S09 synthetic E2E not implemented; no Windows/Godot runtime |
| QA-C8.1b-RH-A-002 | [QA-C8.1b-RH-A-002](reports/C8.1/QA-C8.1b-RH-A-002.md), 07.12.2026; game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`; Runner 02.4x SHA-256 `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf` | BLOCKED: S09.6 real Godot positive/negative/restored probe NOT RUN; R14/R15 PARTIAL pending fix or owner-approved defer with affected gate BLOCKED; S03/S04/S05/S08 remain scoped PARTIAL limitations; R05 belongs to RH-B. Offline 185/185 and S09.1–S09.5 PASS; RH-A remains OPEN |
| QA-C8.1b-RH-A-003 | [QA-C8.1b-RH-A-003](reports/C8.1/QA-C8.1b-RH-A-003.md), 08.12.2026; game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`; RES-019—021 | BLOCKED overall; S09.6 functional PASS WITH RISKS, raw wrapper BLOCKED_OR_FAILED; TI1 targeted archive/offline PASS; R14/R15 PARTIAL, RH-A OPEN; QA reproduction ARCHIVE PENDING |
| QA-RELEASE-001 | [QA-RELEASE-001-001 — Mixed Native Release](reports/RELEASE/QA-RELEASE-001-001.md), 03.12.2026; игровой SHA `bbe494e7ba127b560aba87d233551e53f1ab78de` | PASS WITH RISKS: только Mixed Native Release trace; остальные пять Release traces и строгие comparisons не выполнены; общая задача OPEN |
| QA-RELEASE-001 | [QA-RELEASE-001-002 — финальный аудит Runner v4](reports/RELEASE/QA-RELEASE-001-002.md), 03.12.2026; игровой SHA `bbe494e7ba127b560aba87d233551e53f1ab78de` | ACCEPTED — PASS WITH RISKS: 6/6 Release traces same-backend byte-identical; Release DLL load and lifecycle confirmed; strict Native/GDScript FAIL = known QA-003; Runner v4 CRLF count defect documented. Архив впоследствии закрыт координатором: ARC ARCHIVE PASS, 04.12.2026 (см. RESOURCE_INDEX/TASKS и QA-RELEASE-001-003) |

RH-A closeout clarification added 07.12.2026: S09.6 is mandatory runtime evidence; R14/R15 require resolution or explicit owner-approved defer with the affected gate disabled/BLOCKED. S03/S04/S05/S08 remain PARTIAL within their documented boundaries; R05 is separate RH-B. This does not close QA-C8.1b-FINAL. Исторические отчёты 001/002 сохранены. Финальный аудит опубликованного C8.1a — [QA-C8.1a-FINAL](reports/C8.1/QA-C8.1a-FINAL.md), verdict PASS WITH RISKS; руководитель принял и закрыл C8.1a 02.12.2026. По C8.1b закрыт только evidence-check RES-014 с PASS WITH RISKS; полный QA-C8.1b-FINAL остаётся PARTIAL / PENDING / BLOCKED. Новые exact-current-candidate Draft-02.4h Extended/Full (§32 Developer STATE) независимо перепроверены в RUNNER-AUDIT-001; замена исторических 2.4e архивов требует согласования. Runner hardening и Performance gate decision остаются открытыми; Full FAIL_STRICT сохраняется.

Репозиторий публичный. Публиковать только разрешённые к раскрытию сведения; крупные/закрытые артефакты хранить отдельно, в отчёте — безопасный идентификатор, хеш и условия доступа без секретов.
| QA-RELEASE-001 | [QA-RELEASE-001-003 — независимый readback исправленного Runner Kit v4](reports/RELEASE/QA-RELEASE-001-003.md), 03.12.2026; игровой SHA `bbe494e7ba127b560aba87d233551e53f1ab78de` | PASS (archive-only): ARCHIVE-FIX-01 ZIP CRC 20 entries; SHA256SUMS 19/19; root manifest 18/18; baseline 6/6; Runner sources 5/5 unchanged. Original archive path-qualified SHA256SUMS 17/17; previous 18/18 QA statement corrected. QA role READY; coordinator validation PASS; ARC ARCHIVE PASS confirmed 04.12.2026 |
