# QA-C8.1b-EVIDENCE-001

**Дата:** 2026-12-05  
**Роль:** независимый QA  
**Задача:** DEV-C8.1b  
**Область:** пяти­минутный Windows high-density endurance evidence  
**Verdict:** **PASS WITH RISKS**  
**QA evidence-check:** **CLOSED**

## Проверенный срез

- Game/base SHA: `bbe494e7ba127b560aba87d233551e53f1ab78de`
- Evidence: `C8.1b-draft02-evidence.zip`
- Evidence path: `E:\\godot\\QA-Results\\C8.1b\\20261205-111338-747\\C8.1b-draft02-evidence.zip`
- Evidence SHA-256: `941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20`
- Godot: 4.6.3.stable.steam.7d41c59c4
- Runtime environment: Windows 10, Intel i5-9400F, RTX 4060

## Проверки

| Проверка | Результат |
|---|---|
| ZIP CRC | PASS |
| Internal SHA256SUMS | PASS |
| Base/candidate import | PASS |
| Base/candidate parse | PASS |
| Reference byte-exact check | PASS |
| Offline runner tests | PASS |
| Runtime process completion | 4/4 exit code 0 |
| Профили | 4 |
| Окна | 30 на профиль |
| Длительность | 5 минут |
| Target population | exact 1000 |
| Population violations | 0 |
| Target hold | 100% |
| Runtime error markers | не обнаружены |

## Ограничения

Evidence подтверждает debug-editor high-density endurance. Он не является отдельным доказательством Release runtime, natural-spawner endurance или performance certification.

В metadata/report сохранена устаревшая маркировка runner revision one-minute smoke. Это документационный риск происхождения evidence и не меняет фактические результаты CSV/runtime.

Current GDScript имеет высокую нагрузку. Этот архив не устанавливает отдельный PASS/FAIL performance threshold.

## QA-решение

QA evidence-check DEV-C8.1b закрыт со статусом **PASS WITH RISKS** в пределах указанного evidence.

Этот отчёт не принимает milestone вместо руководителя проекта и не изменяет игровой код, `coordination/` или developer STATE.

Следующий владелец административной регистрации — координатор.
