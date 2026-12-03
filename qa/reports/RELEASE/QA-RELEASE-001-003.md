# QA-RELEASE-001-003 — независимый readback исправленного Runner Kit v4

**Дата:** 2026-12-03  
**Роль:** независимый QA  
**Задача:** ARC-QA-RELEASE-001-QA-001 — повторная проверка архивной целостности  
**Предыдущий отчёт:** [QA-RELEASE-001-002](QA-RELEASE-001-002.md)  
**Проверенный игровой SHA:** `bbe494e7ba127b560aba87d233551e53f1ab78de`  
**Административный HEAD до этого checkpoint:** `0bd81e8a1957a9f35eae4a1d4dc7276d0f59c174`  
**Локальные изменения / патч / DLL:** отсутствуют; проверка только архивная  
**Объём:** независимый readback исходного Runner Kit v4 и исправленного ARCHIVE-FIX-01; без повторного запуска Godot/Runner  
**Среда:** скачанные оригинальные ZIP bytes из подключённого Google Drive; Python `zipfile`, CRC, SHA-256 и path-qualified manifest verification. Windows/Godot runtime не запускались.  
**Итоговый verdict:** **PASS** — целостность исправленного архивного пакета подтверждена. Итоговый ARC status остаётся ARCHIVE PENDING до независимой регистрации координатором.

## 1. Резюме руководителю

Независимо проверен исправленный архив:

`QA-RELEASE-001__DEV__RUNNER-KIT-V4__BBE494E__ARCHIVE-FIX-01.zip`

Drive File ID: `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5`.

Размер: **4 622 844 bytes**. SHA-256 скачанных байтов: `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f`, совпадает с Google Drive `sha256Checksum`.

Проверки исправленного пакета: ZIP CRC 20/20 PASS; `SHA256SUMS.txt` 19/19 PASS; корневой `manifest.json` files map 18/18 PASS; `baseline/manifest.json` files map 6/6 PASS; Runner source hashes 5/5 PASS.

Сравнение с первоначальным Runner Kit v4 подтверждает: пять Runner source/configuration файлов побайтно идентичны; все 16 общих файлов, кроме обновлённых корневого manifest и SHA256SUMS, побайтно идентичны; добавлены два архивных документа; исходные записи не удалены.

**Коррекция предыдущего QA-отчёта:** в QA-RELEASE-001-002 было ошибочно записано `SHA256SUMS 18/18 PASS`. В первоначальном ZIP фактически 18 entries, но 17 записей SHA256SUMS (сам список не хеширует себя). Независимая повторная проверка по полным относительным путям подтвердила 17/17 PASS. Корневой manifest — 16/16; исторический baseline manifest — 6/6. Ранее отмеченное несовпадение `ee2...` vs `1497...` возникло из-за сопоставления двух разных файлов `manifest.json` по basename, а не по полному пути. Конкретный инструмент/команда, вызвавшие неверный выбор пути, не установлены.

Техническая приёмка QA-RELEASE-001 **не пересматривается**: руководитель уже одобрил ACCEPTED — PASS WITH RISKS. Этот отчёт относится только к архивной целостности.

## 2. Методика и фактические проверки

| ID | Метод / сценарий | Ожидаемое | Фактическое | Статус | Артефакт |
|---|---|---|---|---|---|
| ARC-001 | Drive metadata + raw download нового ZIP | ID, MIME, size, parent и SHA согласованы | ID `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5`; `application/zip`; 4,622,844 B; parent Handoffs; SHA совпал | PASS | Drive metadata + raw bytes |
| ARC-002 | ZIP inventory / CRC | Все entries читаются, CRC без ошибок | 20 entries; `testzip()` вернул `None` | PASS | ARCHIVE-FIX-01.zip |
| ARC-003 | Внутренний SHA256SUMS по полному относительному пути | Все записи совпадают | 19 записей, 19 совпадений, 0 ошибок | PASS | `SHA256SUMS.txt` |
| ARC-004 | Root manifest files map | Размеры и SHA всех перечисленных payload файлов совпадают | 18/18 | PASS | `manifest.json` |
| ARC-005 | Historical baseline manifest files map | Размеры и SHA baseline файлов совпадают | 6/6 | PASS | `baseline/manifest.json` |
| ARC-006 | Runner source identity | Runner source/configuration не менялись | 5/5 файлов совпадают с оригинальным ZIP побайтно | PASS | `RUNNER-SOURCE-HASHES.txt` |
| ARC-007 | Cross-version archive comparison | Изменения ограничены архивной коррекцией | 16 общих файлов идентичны; изменены только root manifest и SHA256SUMS; добавлены 2 документа; удалений нет | PASS | Original v4 ZIP + ARCHIVE-FIX-01 |
| ARC-008 | Original ZIP path-qualified recheck | Установить причину прежнего mismatch | 18 entries; CRC PASS; SHA256SUMS 17/17; root manifest 16/16; baseline manifest 6/6 | PASS | Original v4 ZIP |

## 3. Измерения

Не применимо: новые игровые или performance измерения не выполнялись. Данный аудит проверяет целостность архивных файлов и неизменность Runner source/configuration.

## 4. Дефекты и риски

| ID | Серьёзность | Ожидание → факт | Воспроизведение / доказательство | Влияние / рекомендация |
|---|---|---|---|---|
| QA-AUDIT-CORRECTION-01 | Low, исправление QA-записи | В QA-RELEASE-001-002 записано SHA256SUMS 18/18 → фактически 17 записей в исходном ZIP и 17/17 PASS | Независимо скачан исходный ZIP; проверены полные пути; root manifest 16/16, baseline manifest 6/6 | Предыдущая запись о 18/18 была ошибочной. Этот отчёт является явной коррекцией; старый отчёт не переписывается |
| ARCHIVE-PATH-01 | Low, неоднозначность basename | Два разных файла `manifest.json` → разные корректные SHA | `manifest.json` 8,283 B / `ee2b...`; `baseline/manifest.json` 4,671 B / `149729...` в исходном ZIP | Проверять только по полному относительному пути. Не считать basename уникальным идентификатором |

Новых дефектов Runner, игровых исходников или DLL в рамках этой проверки не выявлено. Runtime-поведение Runner не тестировалось.

## 5. Доказательная база и ограничения

**Исправленный Runner Kit v4 ARCHIVE-FIX-01**  
[Google Drive](https://drive.google.com/file/d/1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5/view)  
File ID: `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5`  
Size: `4,622,844` bytes  
SHA-256: `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f`  
Location: `03_DEVELOPMENT/Handoffs`.

**Первоначальный Runner Kit v4 — сохранён как историческая версия**  
[Google Drive](https://drive.google.com/file/d/15axVmUp2KhcApCLjPOGIiAmTVatECwAQ/view)  
File ID: `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ`  
Size: `4,619,575` bytes  
SHA-256: `8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec`.

**Evidence ZIP**  
[Google Drive](https://drive.google.com/file/d/1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv/view)  
File ID: `1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv`  
Size: `16,884,311` bytes  
SHA-256: `d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844`.

**Updated QA archive manifest revision 02**  
[Google Drive](https://docs.google.com/document/d/1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK/edit)  
File ID: `1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK`; size `8,706` bytes; SHA-256 `f7a8b3d6743817c88fd08865b15f51310fe02f9f21f0912a2561300f3ee20d35`; parent `02_QA/Reports/QA-RELEASE-001`. Coordinator validation remains pending.

Limitations: no Windows/Godot/Runner runtime was launched; no C++ build or game source was changed; no new trace or performance evidence was generated. QA-003, QA-NATIVE-001, QA-LIFECYCLE-001 and PERF-C8.1a remain separate tasks.

## 6. Заключение и передача

**Verdict: PASS** for the integrity of `ARCHIVE-FIX-01` and the corrected path-qualified archive evidence.

QA role status for `ARC-QA-RELEASE-001-QA-001`: **READY**. Coordinator validation: **PENDING**. QA does not set ARCHIVE PASS on behalf of the coordinator.

The coordinator should independently read back the corrected ZIP by Drive ID, compare its metadata/hash with this report and manifest revision 02, then update RESOURCE_INDEX/TASKS/DEV_LOG/COORDINATOR_STATE. The original archive and original manifest revision remain unchanged as historical records.

The prior technical verdict `QA-RELEASE-001: ACCEPTED — PASS WITH RISKS` remains unchanged. No repeat Release test run is required because the five Runner source/configuration files and historical traces were verified byte-identical; the correction is limited to packaging, manifests and checksum inventory.