# Beardnhorde — Resource Index

Version: 3.8 (ADM-017 activation) | 09.12.2026 | Владелец: координатор. INDEX_END_LINE=51.
<!-- BOOTSTRAP INDEX BEGIN -->

## Навигация и канонические источники

GitHub main — опубликованный код и документы ([репозиторий](https://github.com/Vskurilov/goblin-survivors)); Drive — уникальные внешние артефакты. Project Files — статическое зеркало; чат/Library не доказывают общий доступ. Полный каталог и метаданные ниже. A/B/C/D и порядок регистрации §6 архивного протокола активны с решения руководителя 09.12.2026 (TASKS/DEV_LOG).

## Google Drive roots

Canonical: [Beardnhorde](https://drive.google.com/drive/folders/1JpnUg3d332bwSVJeX0Bc5a016KB1pbOO), ID `1JpnUg3d332bwSVJeX0Bc5a016KB1pbOO`. Non-canonical same-name root: [inspection only](https://drive.google.com/drive/folders/13hy89Cx_w9DBRJwYiwa9IRUmZpt01xpQ), ID `13hy89Cx_w9DBRJwYiwa9IRUmZpt01xpQ`; 18 folders including root, no files observed after retry of transient 404 for Current_Builds. Do not select by name, upload, move or delete there. Both roots reported shared=false; only connected account access checked.

| ID | Назначение / где искать подробную запись |
|---|---|
| RES-002—008, 010 | Код, координация, QA, преемственность, архивирование, входная инструкция — [каноническая навигация](#canonical-stores-and-current-navigation) |
| RES-017/018 | Папка и workspace геймдизайнера — там же |
| RES-019/026 | S09.6, frozen Runner 02.4x, handoff и manifest — [рабочие ресурсы](#current-working-resources--rh-a-follow-up--ti1) |
| RES-020/021 | TI1 kit и evidence; диагностический overlay, не замена Runner — там же |
| RES-025 | QA reproduction, включая RH-A-003 — [исторические ресурсы и дополнительные записи](#additional-historical-resources-res-022025) |
| RES-001, 009, 011—016, 022—024 | [Исторические и заменённые ресурсы](#historical-and-superseded-resources--not-current-launch-instructions); применять по задаче, не как команды запуска |
| ARC-C8.1b-DEV-001, ARC-C8.1b-TI1-DEV-001, ARC-C8.1b-RH-A-003-QA-001, ARC-C8.1A-QA-001, ARC-QA-RELEASE-001-QA-001 | [Зарегистрированные пакеты](#registered-milestone-packages-arc): статус, manifest, состав, проверки; не техническая приёмка |
| BK / BACKUP-001 | [BACKUP_LOG](BACKUP_LOG.md), отдельная процедура |

Категории Drive: 01_ARCHIVES — история, 02_QA — доказательства QA, 03_DEVELOPMENT — патчи/DLL/handoff, 04_BACKUPS — бэкапы, 05_DESIGN — дизайн; 00_CURRENT — историческая навигация, не текущий код. Точные ссылки и parent IDs в [структуре Drive](#google-drive-structure).

## Open resource blockers and owner actions

| Resource | Owner | Current condition / next step |
|---|---|---|
| Draft-02.4d Full 20261204-194837-110 / Endurance 20261204-200714-787 | Developer | No corresponding Drive objects; original hashes in RES-009. Confirm need, preserve exact originals where required |
| Draft-02.4h one-minute smoke 20261205-103628-048 | Developer | Not in canonical Drive; historical local 153611 B and hash in RES-013; confirm requirement |
| Draft-02.4e Extended 20261204-211448-237 / Full 20261204-212142-064 | Developer | Not found. RES-023 02.4h distinct; QA/leader evaluate explicit substitution; preserve FAIL_STRICT |
| C8.1a baseline/reproducibility material | QA | ARC-C8.1A-QA-001 PARTIAL; exact required original bytes or documented accepted limitation |
| BACKUP-001 | Coordinator + leader | Full/Incremental folders empty; no backup/restore test claimed. See BACKUP_LOG |
| RES-024 final revision-fix | Developer + QA | Точное наличие оригинала UNKNOWN; не путать с зарегистрированным 02.4i. Подробности в записи RES-024. |
| RH-A-002 QA-run / Transfer | QA; владелец Transfer уточняется | Регистрация оригиналов не подтверждена; проверить происхождение, доступность и принадлежность. Подробности в историческом разделе. |

Технические ограничения и следующие действия по S09.6/R14/R15, ADM-015/017 — TASKS и DEV_LOG; архивная регистрация отдельно.

## Operating rules — discovery, preservation and updates

1. Read PROJECT_ENTRYPOINT first, pin main HEAD, open canonical resources by stable ID, verify relevant diff and consistent revisions per CONTINUITY_PROTOCOL §4; do not request reattachment when accessible.
2. Check exact root/parent/file IDs, size and SHA-256; reuse verified identical bytes, new ID for changed bytes. No name-only selection or blind retry. On access failure report role/chat, canonical ID/URL, connector, exact error, owner, unblock condition.
3. Owner preserves own unique necessary artifacts immediately; coordinator verifies and registers. Distinguish creator, test operator, owner and verifier in manifest. GitHub committed text canonical; Drive large artifacts; Library/chat-local not proof of shared availability.
4. Normative archive workflow, identity, manifest revisions, checksum/ZIP/inventory checks and status: MILESTONE_ARCHIVE_PROTOCOL §§2–12. Ready owner package awaiting registration = ARCHIVE PENDING; partial/blocked not PASS; NO ARCHIVE ARTIFACTS must be justified and confirmed. No ARC per file; BK separate. CT/archive PASS not technical QA or leader acceptance.
5. On uncertain write/upload reconcile actual GitHub commit/diff/readback or Drive ID/parent/hash before repeat (CONTINUITY_PROTOCOL §13.4 and archive §12). No overwrites/deletion/moves/sharing changes/secret publication under this index.
6. Coordinator records stable ID, owner, version/run/candidate, canonical path/parent, MIME, bytes, SHA-256, method/date, supersedes, archive status and limits. Full run/environment and provenance in manifest. Safe GitHub write per rule 16. Inventory on request/handoff/milestone, not background monitoring. Remove obsolete links from active startup navigation, preserve required historical evidence.

Искать по точному RES/ARC ID в подробном реестре на закреплённом SHA; при неоднозначности — проверять все строки ID, manifest, file ID и версию. Если граница неверна, найти конечный маркер ограниченными диапазонами; при противоречии проверить первичную запись и решение. Обязательное неизвестно — BLOCKED. [Предыдущая точная редакция v3.3](https://github.com/Vskurilov/goblin-survivors/blob/3f7c7d5a9d47be48f56f7572bf7bf273eb369cb7/coordination/RESOURCE_INDEX.md).
<!-- BOOTSTRAP INDEX END -->
Current navigation and resource inventory. GitHub is canonical for published code and committed documents; Drive for unique binary/evidence packages. The index is not a second TASKS, DEV_LOG, QA report or STATE. Normative procedures: [PROJECT_RULES](PROJECT_RULES.md) v2.0, [ROLES](ROLES.md) v2.0, [CONTINUITY_PROTOCOL](CONTINUITY_PROTOCOL.md) v1.6, [CONTINUITY_ACCEPTANCE_TEST](CONTINUITY_ACCEPTANCE_TEST.md) v1.5, [MILESTONE_ARCHIVE_PROTOCOL](MILESTONE_ARCHIVE_PROTOCOL.md) v1.3. [Previous exact v2.10 record](https://github.com/Vskurilov/goblin-survivors/blob/eaea13245a467955393ebfb129d9019e2eb04e03/coordination/RESOURCE_INDEX.md) preserves historical source checkpoints and detailed verification. This detailed inventory is preserved; use canonical current rules and the transition reading mode above.

## Canonical stores and current navigation

| ID | Resource | Location | Integrity / state |
|---|---|---|---|
| RES-002 | Current source code | GitHub main | Repository: Vskurilov/goblin-survivors |
| RES-003 | Coordination rules and logs | [coordination/](https://github.com/Vskurilov/goblin-survivors/tree/main/coordination) | Current committed documents |
| RES-004 | QA instructions and reports | [qa/](https://github.com/Vskurilov/goblin-survivors/tree/main/qa) | Current committed documents |
| RES-005 | C8.1a/b test evidence | Google Drive QA folders / GitHub QA reports | Register each artifact with SHA-256 when received |
| RES-006 | Continuity | [CONTINUITY_PROTOCOL](CONTINUITY_PROTOCOL.md) / [CT](CONTINUITY_ACCEPTANCE_TEST.md) / [templates](templates/) | v1.6 / v1.5; four roles, ADM-015 separate |
| RES-007 | Archive rules | [Protocol](MILESTONE_ARCHIVE_PROTOCOL.md) / [manifest template](templates/MILESTONE_ARCHIVE_MANIFEST_TEMPLATE.md) | v1.3; supplement existing template with §7 fields |
| RES-008 | Context Guard / Emergency Handoff | CONTINUITY_PROTOCOL §§12–13, CT-09 (current v1.5; historical scope unchanged), [template](templates/EMERGENCY_HANDOFF_TEMPLATE.md) | ADM-013 CLOSED 04.12 — PASS WITH RISKS for three historic roles only; [original scope and evidence](https://github.com/Vskurilov/goblin-survivors/blob/eaea13245a467955393ebfb129d9019e2eb04e03/coordination/RESOURCE_INDEX.md); use current protocol over stale template |
| RES-010 | Project entrypoint / role bootstrap | PROJECT_ENTRYPOINT.md | Canonical coordinator-maintained first-read instruction for all roles; [version 2.6 published 08.12.2026](https://github.com/Vskurilov/goblin-survivors/blob/8cdbd7fbbe19c49005fe55e5f4fb5af4e8832481/coordination/PROJECT_ENTRYPOINT.md), blob `dbd7072b5de1f9550061c514b816066a79478169`; leader confirmed replacement 08.12.2026; coordinator verified accessible Project Files copy byte-for-byte, 16579 B, SHA-256 `fbedc4d3d994a33e5f0d1cf958acd8e63a1b40a14341bac1ab10375410c3f237`, matching Git blob — PASS; new clean-chat CT NOT RUN (ADM-017). ChatGPT Project Files copy is a static mirror and must be replaced manually by the leader. |
| RES-017 | Designer archive folder | [05_DESIGN in Google Drive](https://drive.google.com/drive/folders/1Wriw3babpsT6ZMCLmFzmLhKfOLrDFUfv) | Folder ID `1Wriw3babpsT6ZMCLmFzmLhKfOLrDFUfv`; parent Beardnhorde root `1JpnUg3d332bwSVJeX0Bc5a016KB1pbOO`; MIME `application/vnd.google-apps.folder`; created 2026-12-07; empty at verification; `shared=false`. No sharing/ownership/retention changes. |
| RES-018 | Designer GitHub workspace | [design/](https://github.com/Vskurilov/goblin-survivors/tree/main/design) | DEC-015 workspace; README.md and DESIGN_RULES.md published; DESIGNER_STATE.md is intentionally owner-created during first BOOTSTRAP. No GDD migration or additional design subfolders approved. |

Four owner STATE paths: [Coordinator](COORDINATOR_STATE.md), [Developer](../plans/DEVELOPER_STATE.md), [QA](../qa/QA_STATE.md), Designer: `design/DESIGNER_STATE.md` (owner-created during ADM-015; not yet present). Owner updates own STATE. Developer's permanent write scope limited to this one file; other boundaries per ROLES §3. Project Files are static shared context, not authoritative; leader replaces entrypoint mirror manually. Chat-local and personal Library do not prove cross-role canonical access.

## Google Drive structure

- [00_CURRENT](https://drive.google.com/drive/folders/1hDnv28qofcJKOVzH4vb8k-VOYvxdbyOq) — existing legacy navigation; currently empty, not authoritative code.
  - [Current_Builds](https://drive.google.com/drive/folders/1WhqlmcITDQG7bDUrv68lzeE9uikudvAE)
  - [Current_Status](https://drive.google.com/drive/folders/11O7AC9BHo9LjQG7sx7XVe2UgFTPM6Jx3)
- [01_ARCHIVES](https://drive.google.com/drive/folders/1BaOe-CjkF3uvu__Fxon8GJ99ej3KGsog) — historical archives and releases.
  - [Historical](https://drive.google.com/drive/folders/1XvkBa4XswmdnVLcYq550kOqK5tIcc2vq)
  - [Releases](https://drive.google.com/drive/folders/1u6uPW55y06IFoawHuXugETMVcbPzBew8)
- [02_QA](https://drive.google.com/drive/folders/1dp7_1X-TpykjF9f2PAHd7HxV4C89XLcL) — QA evidence.
  - [CSV](https://drive.google.com/drive/folders/1S4troO6WCvaVlFqJ-JPUxQcsGUzvvtO2)
  - [Logs](https://drive.google.com/drive/folders/1LV3I7DYBwD-ktftUqiT8FzkPR-zXYrA6)
  - [Traces](https://drive.google.com/drive/folders/1Vc4wbqPwmrsaWd8WkbuLLbV9FnIGi_Vw)
  - [Videos](https://drive.google.com/drive/folders/18pnQ2jV2Z7f67-YdApCHvlQPH48TXMv_)
  - [Reports](https://drive.google.com/drive/folders/1O0ZF0awHObIgt4Xv9ROQ8CWHg4bv6O5R)
- [03_DEVELOPMENT](https://drive.google.com/drive/folders/1D-gxbLw0mjD9RqjQcPPVplscAM2H32dJ) — patches, DLLs and handoffs.
  - [Patches](https://drive.google.com/drive/folders/1cu80UXUyC4CmGuwsKHzR3Weihtmiqcfx)
  - [DLL](https://drive.google.com/drive/folders/1ZlsJcDb7JgU4O4wcdam5u4KPO0EPWz6H)
  - [Handoffs](https://drive.google.com/drive/folders/1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d)
- [04_BACKUPS](https://drive.google.com/drive/folders/1lr6k035ne0HnrYfJFYuTyNQpVYb7lg5M) — full and incremental backups.
  - [Full](https://drive.google.com/drive/folders/1F8qRk4Yn4HWt5Axm8iHg_X-WzJuDEqGT)
  - [Incremental](https://drive.google.com/drive/folders/1gtnq6sp-c_OwwjAJotSOxLSGEiK-WwHY)
- [05_DESIGN](https://drive.google.com/drive/folders/1Wriw3babpsT6ZMCLmFzmLhKfOLrDFUfv) — designer-owned unique design artifacts; no subfolder structure is currently approved.

### Existing milestone subfolders

| Parent | Folder ID |
|---|---|
| 02_QA/Reports/C8.1b | `1zPmJN5fIhotya3ALGVcF9QSi8nmH2vBj` |
| 02_QA/Reports/QA-RELEASE-001 | `1XzZvkMKcLwd9L-l0Jd-AxPLSxLrSfFjt` |
| 02_QA/Reports/C8.1a | `1Rj_11RVBM27_PbhoqWXUH8PTC77fzkTc` |
| 02_QA/Traces/QA-RELEASE-001 | `1D9YVuqqx4KjZCv_ZD1JtrHvTF83y7nlf` |
| 02_QA/Traces/C8.1a | `14Gvjs5EN5FOMoDfy91CuFxftJesQMxJ9` |
| 02_QA/Logs/C8.1a | `1pnfwDboWbqqRxecl0f0VTZZ9883cxBTw` |
| 02_QA/CSV/C8.1a | `17yrsenAbLtSiy-P8BKjlC_yVnMlMmi1b` |

## Current working resources — RH-A follow-up / TI1

Owner Developer. Frozen diagnostic Runner 02.4x DRAFT-02.4x-RH-A-S09-RESTORE-E2E (exact Runner ZIP SHA-256 `70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf`) is contained in RES-019. Game/base `bbe494e7ba127b560aba87d233551e53f1ab78de`; candidate source `39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403`; patch `13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90`; only target scripts/debug/stress_test.gd, not integrated. TI1 is targeted overlay/diagnostic run TI1-20261207-204409-86519fa5, not a general replacement Runner or Performance certificate.

| ID | Resource | Location | Integrity / state |
|---|---|---|---|
| RES-019 | S09.6 final Developer handoff | [C8.1b-RH-A-S09-FINAL-DEVELOPER-HANDOFF.zip](https://drive.google.com/file/d/1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q/view) | Developer; parent Handoffs `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d`; MIME `application/x-zip-compressed`; 6,630,579 B; SHA-256 `9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8`; independent Drive bytes SHA/CRC PASS; 10/10 outer; 1,147/1,147 nested checksum records (includes preserved copies) PASS; see prior v2.10 readback; metadata refreshed 08.12. |
| RES-020 | TI1 kit | [C8.1b-Telemetry-Integrity-TI1-Kit.zip](https://drive.google.com/file/d/1rBTVfiY8zA04mzspHfCYcEVlGcGX88Lp/view) | Developer; parent Handoffs `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d`; MIME `application/x-zip-compressed`; 5,211,789 B; SHA-256 `d73a11dc6511da0019df9039e8ab6c7407145836fa0a7422921162bcccc00282`; independent Drive bytes SHA/CRC PASS; 8/8 outer; 548/548 nested Runner PASS; see prior v2.10 readback; metadata refreshed 08.12. |
| RES-021 | TI1 runtime evidence | [Telemetry-Integrity-TI1-Evidence.zip](https://drive.google.com/file/d/1SHvkGHiVgrE9ZvixU3jVP3Zd84VgS4py/view) | Developer; parent Handoffs `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d`; MIME `application/zip`; 1,188,514 B; SHA-256 `765acdd68eff17769d7bb2bfa6447b0c86e168274bbdfc9de263f5061cd1612b`; independent Drive bytes SHA/CRC PASS; 13/13 outer; 352/352 across eight nested evidence ZIPs PASS; see prior v2.10 readback; metadata refreshed 08.12. |

| ID | File | Drive ID | Parent ID | MIME | Bytes | SHA-256 | Verification |
|---|---|---|---|---|---:|---|---|
| RES-026 | [S09.6 handoff Doc](https://docs.google.com/document/d/1ium7y1korqmAqTEUSjCRoaSQSWNPXI5A5IXwPROjJPs/edit) | `1ium7y1korqmAqTEUSjCRoaSQSWNPXI5A5IXwPROjJPs` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/vnd.google-apps.document | 5000 | N/A native document | Content + metadata readback |
| RES-026 | [S09.6 original manifest (historical REV-01, superseded in archive metadata only)](https://docs.google.com/document/d/15a018_Hyqj-xZst9y0vZP22C18gCy8j-0F57dHL7gvg/edit) | `15a018_Hyqj-xZst9y0vZP22C18gCy8j-0F57dHL7gvg` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/vnd.google-apps.document | 3649 | N/A native document | Content + metadata readback |
| RES-026 | [S09.6 manifest REV-02](https://docs.google.com/document/d/1HpYTlgk8FRhq-KZ3W2rQE8FjiSOFXFkrdBZgj0HNGBg/edit) | `1HpYTlgk8FRhq-KZ3W2rQE8FjiSOFXFkrdBZgj0HNGBg` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/vnd.google-apps.document | 5017 | N/A native document | Coordinator content + metadata readback 08.12 |
| RES-020/021 | [TI1 manifest REV-01](https://docs.google.com/document/d/1-ASY6iJ3YlHlk7_xAjAi7jupNXSQiGkNs52AchGrrWU/edit) | `1-ASY6iJ3YlHlk7_xAjAi7jupNXSQiGkNs52AchGrrWU` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/vnd.google-apps.document | 4611 | N/A native document | Coordinator content + metadata readback 08.12 |

RES-026 owner Developer; native Docs revision at readback: handoff `AHj4eMQer9_1RvZ-__tZG3SwQcWEhW5pxdePztsWGQb22DQ82rGJzFMdYj6loioxrdHUO7YSaS1tgoBusOKTAGo2eJyb-wMh_cbHoN28oA`, original manifest `AHj4eMRD1uxHG-Lq1-AsHtsULTqdDXjT_7Xj8Y2TtdbcATItaQTNsOmfwOcYAhWBIteHmectUQQlMFacBlOBVrFb8ikR1RTv6o4NrQONdw`. Native Docs sizes provider-reported; binary checksum N/A. Original manifest upload NOT DONE historical, superseded by verified RES-019–021 binary availability; REV-02 now registered; REV-01 retained. Standalone Markdown hash `1b1ba8d3eeb11848b4a6e7fbfebbe3964848c3e20b0e90f9b9f0a4ff658e2d33` included in RES-019, reused in REV-02; no duplicate. No new Library verification.

Developer reports S09.6 completed (restored PASS_WITH_ENVIRONMENT_VARIANCE; raw wrapper BLOCKED_OR_FAILED due driver change, preserved), TI1 PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY. [historical Developer STATE §§63–64](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1922-L1942). Historical [RH-A-002](../qa/reports/C8.1/QA-C8.1b-RH-A-002.md) BLOCKED / RH-A OPEN; follow-up [RH-A-003](../qa/reports/C8.1/QA-C8.1b-RH-A-003.md) completed, independent verdict BLOCKED. DEC-016 implications — TASKS; full QA-C8.1b-FINAL PARTIAL / PENDING / BLOCKED; DEV-C8.1b OPEN / NOT ACCEPTED. No Performance/Release, R14/R15 closure, strict parity, DEBT-QA-003 closure, integration or owner acceptance inferred.

## Historical and superseded resources — not current launch instructions

Remove obsolete runner/document versions from active navigation. Historical exact links remain here only where needed for audit, rollback, reproducibility, or approved inventory. Old Runner 02.4c–02.4i, old handoff/patch/plan, original Kit v4 and manifest rev01 are not current launch instructions. They retain unique evidence, so no physical deletion, no removal of required identity references. Current GitHub documents supersede older copies; no stale rules in current navigation. No deletion of Drive objects or other GitHub files under RI-01—10.

| ID | Resource | Location | Integrity / state |
|---|---|---|---|
| RES-001 | Historical project archive, 25.10.2026 | [ZIP in Drive](https://drive.google.com/file/d/1Ti6WXBs8owaL-mYvWN7fS3FtFDO_IG3Z/view?usp=drivesdk) | 63,921,425 bytes; SHA-256: `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e`; read-only Drive metadata rechecked 02.12.2026 from QA and developer role chats; folder path, size and hash match |
| RES-009 | C8.1b Draft-02.4c developer interim preservation and runtime evidence | Candidate ZIP: https://drive.google.com/file/d/1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q/view / Handoff: https://docs.google.com/document/d/1vLlGVluvIsylQnl0HoouK8guN3vAm4ln/edit / Extended: https://drive.google.com/file/d/1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9/view / Performance: https://drive.google.com/file/d/1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq/view / Endurance: https://drive.google.com/file/d/1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz/view / Full: https://drive.google.com/file/d/1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53/view | Owner: developer; game base SHA bbe494e7ba127b560aba87d233551e53f1ab78de. Candidate ZIP ID 1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q: 4,685,096 B, SHA-256 b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937. Handoff ID 1vLlGVluvIsylQnl0HoouK8guN3vAm4ln: 4,719 B, SHA-256 f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd. Extended run 20261204-133751-065: 198,700 B, SHA-256 992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b, Drive ID 1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9. Performance run 20261204-140328-230: 234,209 B, SHA-256 6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503, Drive ID 1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq. Endurance run 20261204-180723-772: 463,772 B, SHA-256 46cc1628cb7b3549a6fe8c86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7, Drive ID 1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz; raw Drive readback exact, ZIP CRC PASS, SHA256SUMS 61/61 PASS. Full run 20261204-190205-762: 9,525,239 B, SHA-256 988dd62041ee5981805e7fae1416cfaae752cc9578af03b8d90dc45c537484da, Drive ID 1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53; raw Drive readback exact, ZIP CRC PASS, SHA256SUMS 250/250 PASS. Both new items are in 03_DEVELOPMENT/Handoffs, parent folder verified. Full result remains FAIL_STRICT (same-backend Base/Candidate PASS; strict Native/GDScript parity FAIL, DEBT-QA-003); Full Long metadata says 5.0 min while argv/CSV say 0.5 min. These technical results are recorded as-is; archive verification is not C8.1b acceptance and does not gate ADM-013. Later Draft-02.4d Full run 20261204-194837-110 (SHA-256 b6c05798f1e410e0f837c89b3863d38f93fc81e571defa3af0f541739946feca) and Endurance run 20261204-200714-787 (465,309 B; SHA-256 3496761dd0b0786e27de9cab4750dd3fe7d93805f45d7b8a8a41f0aac35a50a7) are separate from the six-item Draft-02.4c CT-09 set, remain CHAT-LOCAL / NOT ARCHIVED with no Drive IDs, and must be preserved before their own technical QA handoff; they are not ADM-013 blockers. Formal ARC for C8.1b remains separate. |
| RES-011 | C8.1b Draft-02.4f High-Density Endurance runtime evidence — run 20261204-233110-239 | [Evidence ZIP in Drive](https://drive.google.com/file/d/1k4OpZX7qVqtGfvJ7r1tMTITn_Jcg50R-/view?usp=drivesdk) | Project lead supplied the original run archive; coordinator uploaded it unchanged to 03_DEVELOPMENT/Handoffs. 410,349 bytes; SHA-256 `80c3f3bfcc1db481a782ca9e47828350331718fa56fc5caab853f4bf85cbe99f`; Drive metadata confirms `application/zip`, exact size and SHA. ZIP 62 entries / CRC PASS; `SHA256SUMS.txt` 61/61 PASS. Game base `bbe494e7ba127b560aba87d233551e53f1ab78de`; Runner `DRAFT-02.4f-HIGH-DENSITY-REPORT-FIX`. Runtime report `BLOCKED_OR_FAILED` due aggregate long-fight duration tolerance conflict; all four raw CSVs exist and all hold exactly 1000 alive per recorded tick, but current-GDScript aggregate duration 300.085s exceeds the Runner's 0.06s total tolerance despite each 10s window being allowed 600–601 ticks. Three profiles validate; current-GDScript summary aborts before top-level `high_density_endurance` is written. Not an engineering acceptance. |
| RES-012 | C8.1b Draft-02.4g Runner kit — Long Fight physics-tick accounting | [Developer kit in Drive](https://drive.google.com/file/d/1WiFUz6ykJiFdS_d4mh8tRW3c1MZWmcQG/view) | Developer-owned kit in `03_DEVELOPMENT/Handoffs`; Drive ID `1WiFUz6ykJiFdS_d4mh8tRW3c1MZWmcQG`, `application/zip`, 4,727,952 bytes, SHA-256 `694870bff184d02d1731e722cdd1a6227f0f3156944f7ec0df3cd2477cba56bd`. Coordinator metadata readback confirms MIME, size, SHA and Handoffs parent; Developer reports ZIP CRC PASS, manifest 50/50, SHA256SUMS 51/51 and offline 62/62 PASS. Windows run 20261205-093216-913 passed all four per-profile validators but overall report assembly is `BLOCKED_OR_FAILED` because orchestration keys do not match canonical report keys. Not an endurance/report PASS or acceptance. |
| RES-013 | C8.1b Draft-02.4h Runner kit — one-minute High-Density smoke | [Developer kit in Drive](https://drive.google.com/file/d/1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8/view) | Developer-owned kit in `03_DEVELOPMENT/Handoffs`; Drive ID `1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8`, `application/zip`, 4,740,226 bytes, SHA-256 `8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0`. Coordinator metadata readback confirms MIME, size, SHA and Handoffs parent; Developer reports ZIP CRC PASS, SHA256SUMS 54/54, manifest inventory 53/53, fresh extraction verification PASS and offline 70/70 PASS. One-minute Windows smoke run 20261205-103628-048 is `PASS_HIGH_DENSITY_SMOKE_ONLY`; related evidence ZIP (153,611 bytes, SHA-256 `fa5dc27653c60dd4a385331f877e84b89afe560ce0464cc352fda49907d4c196`) remains CHAT-LOCAL / NOT ARCHIVED, with no Drive ID. Five-minute Endurance, Release, Performance, independent QA and acceptance remain NOT RUN / NOT DONE. |
| RES-014 | C8.1b Draft-02.4h five-minute High-Density Endurance evidence — run `20261205-111338-747` | [Evidence ZIP in Drive](https://drive.google.com/file/d/1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f/view) | Developer-owned evidence in `03_DEVELOPMENT/Handoffs`; Drive ID `1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f`, `application/zip`, 403,926 bytes, SHA-256 `941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20`. Coordinator downloaded the exact Drive bytes and independently verified size/SHA, ZIP CRC (64 entries) and `SHA256SUMS.txt` 63/63; patch SHA-256 `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`. Source inventory: 255 Base / 255 Candidate paths; only changed path `scripts/debug/stress_test.gd`, candidate source SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`. Four profiles × 30 complete CSV rows; exact 1,000 alive, zero violations, 100% hold; Current GDScript 18,007 samples (23×600 + 7×601). Report `PASS_HIGH_DENSITY_ENDURANCE_ONLY`; DEBUG only, not Release/performance or full-suite PASS. `same_backend`, `strict_cross_backend` and `known_baseline_exact` are NOT RUN. The package's `runner_revision` string retains the `ONE-MINUTE-HIGH-DENSITY-SMOKE` label while report suite/contract identify 5-minute `endurance-density`; QA should verify this provenance/label discrepancy. Independent QA reports [EVIDENCE-001](https://github.com/Vskurilov/goblin-survivors/blob/main/qa/reports/C8.1/QA-C8.1b-EVIDENCE-001.md) and follow-up [EVIDENCE-002](https://github.com/Vskurilov/goblin-survivors/blob/main/qa/reports/C8.1/QA-C8.1b-EVIDENCE-002.md) record PASS WITH RISKS / QA evidence-check CLOSED for this exact archive only. EVIDENCE-002 corrects the environment to Windows 11 build 22631. Full C8.1b milestone verdict and owner acceptance remain open. |
| RES-015 | C8.1b five-minute High-Density Endurance independent QA evidence verdict | [QA-C8.1b-EVIDENCE-001 in GitHub](https://github.com/Vskurilov/goblin-survivors/blob/main/qa/reports/C8.1/QA-C8.1b-EVIDENCE-001.md) | QA report committed 05.12.2026; verdict PASS WITH RISKS; QA evidence-check CLOSED, scoped only to RES-014 and game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`. Does not certify Release runtime, natural-spawner endurance, performance, full C8.1b, integration or owner acceptance. Historical EVIDENCE-001 reported Windows 10; follow-up EVIDENCE-002 corrects this to Windows 11 build 22631 based on metadata/CSV runtime headers and Developer/Coordinator records. |
| RES-016 | C8.1b five-minute High-Density Endurance follow-up independent QA report | [QA-C8.1b-EVIDENCE-002 in GitHub](https://github.com/Vskurilov/goblin-survivors/blob/main/qa/reports/C8.1/QA-C8.1b-EVIDENCE-002.md) | QA report committed 05.12.2026 (`5497a1940c79599876523d93cabd6891354aa4df`); verdict PASS WITH RISKS for RES-014 only. Re-audits raw archive, SHA/CRC/internal sums, source inventory, byte-exact candidate, 4 profiles × 30 windows, CSV/process/logs and offline 70/70. Corrects runtime environment to Windows 11 build 22631. Does not close full QA-C8.1b-FINAL or certify Release/Performance/natural-spawner/integration/owner acceptance. |

The rows above preserve historical findings (including missing evidence and past NOT RUN observations), not an assertion that the latest candidate remains in those historical states. Historical Draft-02.4h embedded handoff is supplemented by [historical Developer STATE §32](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1467-L1518), not a current instruction. RES-014 and RES-015/016 scoped result unchanged.

### Additional historical resources (RES-022—025)

Owner Developer: RES-022 historical 02.4d–4f kits; RES-023 exact 02.4h runtime evidence and FINAL summary; RES-024 historical RH-A plan and 02.4i kit/patch/handoff. Owner QA: RES-025 independent reproduction packages. All new binary/text rows below have current Drive metadata readback; not new independent byte rehash. RES-023 Extended PASS_EXTENDED_INTERACTIVE_SMOKE_ONLY, Full FAIL_STRICT; candidate source `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`, patch `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`; [historical Developer STATE §32](https://github.com/Vskurilov/goblin-survivors/blob/adcd2389ea2b066d968e18f3c07a6178dfc0358a/plans/DEVELOPER_STATE.md#L1467-L1518). Not automatic replacement for missing 02.4e raw evidence. RES-025 linked reports: [RUNNER-AUDIT-001](../qa/reports/C8.1/QA-C8.1b-RUNNER-AUDIT-001.md) FAIL for 02.4h, [RH-A-001](../qa/reports/C8.1/QA-C8.1b-RH-A-001.md) FAIL for 02.4i. No technical verdict changed.

| ID | File | Drive ID | Parent ID | MIME | Bytes | SHA-256 | Verification |
|---|---|---|---|---|---:|---|---|
| RES-022 | [Draft-02.4d kit](https://drive.google.com/file/d/1tfSi0YxKG6ydAbBYGo0m1MmArjC3ylOI/view) | `1tfSi0YxKG6ydAbBYGo0m1MmArjC3ylOI` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 4696907 | `ebd40a251384afd0e80d950c17a7643593f1b0ceec72594b5f49ad0d99170b2a` | Metadata readback |
| RES-022 | [Draft-02.4e kit](https://drive.google.com/file/d/1cXaNY4bpFriA3BYrvoe8xQugsK8704eo/view) | `1cXaNY4bpFriA3BYrvoe8xQugsK8704eo` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 4709978 | `8d23829bebfa1b540e965ac08394ea69f1d4daedea21ce5afb07308bd0768f3d` | Metadata readback |
| RES-022 | [Draft-02.4f kit](https://drive.google.com/file/d/1GN75CR3moilcqkSUoSakBMg0U7D9m3Xs/view) | `1GN75CR3moilcqkSUoSakBMg0U7D9m3Xs` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 4719583 | `bc7235a2425cb41be2974841706732e23bb452ab87442f87586b47a75c307461` | Metadata readback |
| RES-023 | [02.4h Extended 20261205-163827-409](https://drive.google.com/file/d/1zMYVM16LG86cfTIRezcXzTuPX4zZt7GO/view) | `1zMYVM16LG86cfTIRezcXzTuPX4zZt7GO` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 205212 | `f490d861ac1be7d05135259a499306d487cc5ec0760936d0f2e055f0f309045a` | Metadata readback |
| RES-023 | [02.4h Full 20261205-164414-288](https://drive.google.com/file/d/1ZiUCe_-6BYQtjAdwf7-BinAv-2J3iBoL/view) | `1ZiUCe_-6BYQtjAdwf7-BinAv-2J3iBoL` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 9532071 | `67eeef1c60913fbf1d53d5f5cfdee37f74612ec9998d648d2f929a061f9c0fec` | Metadata readback |
| RES-023 | [FINAL 20261205-163826](https://drive.google.com/file/d/1dPLzGWnddFHA2BSG70wtR3TmEDrpJH6V/view) | `1dPLzGWnddFHA2BSG70wtR3TmEDrpJH6V` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 2324 | `40e06ea9ba872e00ce42ded0ff23ee0c10b1bd03b3e0e91e5108c56b1901f772` | Metadata readback |
| RES-024 | [DEV-C8.1b-RUNNER-HARDENING-PLAN-001.md](https://drive.google.com/file/d/1AB1Ik7R2MPAf07uYu9KHTa_jFqwrFvpl/view) | `1AB1Ik7R2MPAf07uYu9KHTa_jFqwrFvpl` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | text/markdown | 30698 | `0ad889eb49de317592db2b62f5250f901c1fb994034cd3e9b649bf448bbdd66e` | Metadata readback |
| RES-024 | [Original Runner 02.4i (one RH-A-001 revision; not final revision-fix)](https://drive.google.com/file/d/1qEoF7Slh0Spw6yAYd6C5mKZ6xTE69u5B/view) | `1qEoF7Slh0Spw6yAYd6C5mKZ6xTE69u5B` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 4836933 | `79a3bfa544855aaccbe6d4c0e593b03668164ce49e609d61fa252df8a6bdc119` | Metadata readback |
| RES-024 | [HANDOFF-DRAFT-02-4I-RH-A-RU.md](https://drive.google.com/file/d/16siAQhmwYdUQL4QhU89e9OmWK3rI44Yz/view) | `16siAQhmwYdUQL4QhU89e9OmWK3rI44Yz` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | text/markdown | 1028 | `af8c2ae632bef1687a05e98c8ba2b240209c5cd10ff50426c7a9a5c8a2671303` | Metadata readback |
| RES-024 | [C8.1b-RH-A.patch (historical)](https://drive.google.com/file/d/1c-rW9pmeJ-g_huRXLyY7mqXPSg482zMq/view) | `1c-rW9pmeJ-g_huRXLyY7mqXPSg482zMq` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | text/plain | 35760 | `9507d5dd13b12501d6a547f292c01dfc3ec273baa19a3eb7628078700cbb6ce8` | Metadata readback |

**SY-04 identity clarification (08.12):** RES-024 original 02.4i SHA `79a3bfa544855aaccbe6d4c0e593b03668164ce49e609d61fa252df8a6bdc119` is not final RH-A-001 ROUNDING-FIX-REVISION-FIX SHA `e6bdd51bb6ef849c3f41620404c397c6aa733eb41c555a38c588f358798ce3f9`. Final exact original availability/registration UNKNOWN; QA/Developer confirm provenance and preserve original if available; no invented Drive ID. [QA owner checkpoint](https://github.com/Vskurilov/goblin-survivors/blob/56b9abe54b1dbd44082071d01702a1f4c9b596ae/qa/QA_STATE.md). Historical FAIL unchanged.

**RH-A-002 outstanding archive action (not new RES/ARC ID):** QA-run archive 1,436,904 B, SHA `801023ef48149d09bd2eb058c664c1e5a3d7024efa246ef32ce32b1399e501ae`, previously 1140/1140 inner sums; Transfer ZIP 8,890,594 B, SHA `ba4786f3d153c3d6b4f08b8a18e13ab41a7684b59868663c5f568ef6f35dc7c2`. Registration not confirmed; QA confirms exact original availability and QA ownership, Transfer ownership to be established. Absence of registration is not proof of absence from Drive. Owner manifest/verification and coordinator registration separately. No fresh Drive access in SYNC-01.
| RES-025 | [QA-C8.1b-RUNNER-AUDIT-001-repro.zip](https://drive.google.com/file/d/1q1i_Z6Vb-_PkWwzUxCLaNzNlTwwYRB-U/view) | `1q1i_Z6Vb-_PkWwzUxCLaNzNlTwwYRB-U` | `1zPmJN5fIhotya3ALGVcF9QSi8nmH2vBj` | application/zip | 38067 | `cb77fe33927ab6c75f87aee3c71c8038f0ecef5964d37a1ba0b645f5c2d9d4fb` | Metadata readback |
| RES-025 | [QA-C8.1b-RH-A-001-repro.zip](https://drive.google.com/file/d/10qyqwr2yRmv4zrwiHj2dnCqhpCsCX_JB/view) | `10qyqwr2yRmv4zrwiHj2dnCqhpCsCX_JB` | `1zPmJN5fIhotya3ALGVcF9QSi8nmH2vBj` | application/zip | 16854 | `3e6fbdcec5558cf010f00f0558b71b6d28d87a39ef66ed56abe01a8ba8d59560` | Metadata readback |
| RES-025 | [QA-C8.1b-RH-A-003-reproduction.zip](https://drive.google.com/file/d/1pF6VXYv6JRlhFyU1GWpHBwVftUHjEdDd/view) | `1pF6VXYv6JRlhFyU1GWpHBwVftUHjEdDd` | `1zPmJN5fIhotya3ALGVcF9QSi8nmH2vBj` | application/zip | 15742 | `075fb853f51968efa12b3d5e64de918e8e4eeeb5f7f63f994f7c1d1c42565088` | Coordinator metadata SHA-256 match; QA source/readback CRC and 10/10 sums in RH-A-003 §7 |

### Existing-file metadata normalization and RES-009 checksum correction

Historical/current records retained above are supplemented by the following uniform physical metadata. Verification date 08.12.2026: M = provider metadata (size, SHA-256, parent/MIME); B = documented previous independent downloaded-bytes readback corroborated by current metadata, or explicitly fresh rehash below. Source-match and CRC/inventory checks as documented in the historical records; no new tests claimed. For native Docs use revision/content readback rather than hash of an export. Repeated links refer to the same physical object, not additional files.

| ID | Drive file ID | Parent ID | MIME | Bytes | SHA-256 | Verification |
|---|---|---|---|---:|---|---|
| RES-001 | `1Ti6WXBs8owaL-mYvWN7fS3FtFDO_IG3Z` | `1XvkBa4XswmdnVLcYq550kOqK5tIcc2vq` | application/zip | 63921425 | `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e` | M |
| RES-009 | `1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 4685096 | `b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937` | M |
| RES-009 | `1vLlGVluvIsylQnl0HoouK8guN3vAm4ln` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | text/markdown | 4719 | `f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd` | M |
| RES-009 | `1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 198700 | `992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b` | M |
| RES-009 | `1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 234209 | `6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503` | M |
| RES-009 | `1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 463772 | `46cc1628cb7b3549a6fe8c86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7` | B (fresh) |
| RES-009 | `1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 9525239 | `988dd62041ee5981805e7fae1416cfaae752cc9578af03b8d90dc45c537484da` | B |
| RES-011 | `1k4OpZX7qVqtGfvJ7r1tMTITn_Jcg50R-` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 410349 | `80c3f3bfcc1db481a782ca9e47828350331718fa56fc5caab853f4bf85cbe99f` | M |
| RES-012 | `1WiFUz6ykJiFdS_d4mh8tRW3c1MZWmcQG` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 4727952 | `694870bff184d02d1731e722cdd1a6227f0f3156944f7ec0df3cd2477cba56bd` | M |
| RES-013 | `1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 4740226 | `8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0` | M |
| RES-014 | `1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 403926 | `941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20` | B |
| RES-019 | `1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/x-zip-compressed | 6630579 | `9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8` | B |
| RES-020 | `1rBTVfiY8zA04mzspHfCYcEVlGcGX88Lp` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/x-zip-compressed | 5211789 | `d73a11dc6511da0019df9039e8ab6c7407145836fa0a7422921162bcccc00282` | B |
| RES-021 | `1SHvkGHiVgrE9ZvixU3jVP3Zd84VgS4py` | `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d` | application/zip | 1188514 | `765acdd68eff17769d7bb2bfa6447b0c86e168274bbdfc9de263f5061cd1612b` | B |

08.12.2026 fresh read-only download RES-009 Endurance: 463772 B, recomputed SHA-256 `46cc1628cb7b3549a6fe8c86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7`, 62 ZIP entries, CRC PASS, SHA256SUMS 61/61 PASS. Matches Drive and early Developer STATE. Erroneous old checksum (one character e instead of c) preserved only in [previous Git version](https://github.com/Vskurilov/goblin-survivors/blob/eaea13245a467955393ebfb129d9019e2eb04e03/coordination/RESOURCE_INDEX.md); current record corrected. Later Developer STATE and DEV_LOG occurrences to be corrected separately by owner / append-only correction. No archive bytes changed. RES-001 original Project ZIP independently hashed on 02.12, metadata matched; current Drive metadata matches; no fresh Drive byte rehash or proof of restoreability.

## Registered milestone packages (ARC)

| Package | Owner / resources | Archive status / next step |
|---|---|---|
| ARC-C8.1A-QA-001 | QA; 11 files below | PARTIAL — [historical QA_STATE §10](https://github.com/Vskurilov/goblin-survivors/blob/f1777032e1056c8c691e7f3f52b40d1a9b46105c/qa/QA_STATE.md#L149-L222) identifies unavailable baseline raw CSV and reproducibility kit/scripts; observed files registered, missing evidence retained |
| ARC-QA-RELEASE-001-QA-001 | QA; corrected kit Developer-owned | PASS — historical coordinator readback and registration preserved; metadata agrees |
| ARC-C8.1b-DEV-001 | Developer; RES-019/026; [REV-02](https://docs.google.com/document/d/1HpYTlgk8FRhq-KZ3W2rQE8FjiSOFXFkrdBZgj0HNGBg/edit) | PASS (archive only, subject to completed registry readback); 2 reused payload objects, 6630579 binary B + 5000 B native Doc provider size; original REV-01 preserved. Coordinator content/metadata readback, prior exact-byte CRC/sums, QA RH-A-003 rehash of RES-019. No new upload. |
| ARC-C8.1b-TI1-DEV-001 | Developer; RES-020/021; [REV-01](https://docs.google.com/document/d/1-ASY6iJ3YlHlk7_xAjAi7jupNXSQiGkNs52AchGrrWU/edit) | PASS (archive only, subject to completed registry readback); ID assigned by coordinator after collision check per manifest; 2 reused ZIPs, 6400303 B; coordinator content/metadata readback and prior exact-byte checks, independent RH-A-003 rehash. No new upload. |
| ARC-C8.1b-RH-A-003-QA-001 | QA; RES-025 RH-A-003 reproduction; [REV-01 canonical GitHub manifest](https://github.com/Vskurilov/goblin-survivors/blob/d089529457fd631296b7dd44f91c8de1b8cdee13/qa/reports/C8.1/QA-C8.1b-RH-A-003.md#7-qa-owned-archive-manifest--rev-01) | PASS (archive only, subject to completed registry readback); 1 ZIP 15742 B; proposed ID confirmed unique; coordinator metadata SHA-256 and canonical parent/readback, QA source/upload/readback CRC 11 entries / 10/10 sums; no fresh coordinator bytes rehash. Technical verdict BLOCKED. |

| ID | File | Drive ID | Parent ID | MIME | Bytes | SHA-256 | Verification |
|---|---|---|---|---|---:|---|---|
| ARC-C8.1A-QA-001 | [manifest](https://drive.google.com/file/d/1DmCXNSeO4373RtLHdDSSSUSulVuFAzRG/view) | `1DmCXNSeO4373RtLHdDSSSUSulVuFAzRG` | `1Rj_11RVBM27_PbhoqWXUH8PTC77fzkTc` | text/markdown | 15080 | `d20043633ba083ba43b33ea90ff47de34241528880a6be6fdb1a7f619269069d` | Metadata readback |
| ARC-C8.1A-QA-001 | [RAMP RUN-01.csv](https://drive.google.com/file/d/1UGKoEzEDkvk83zVDcuzjwg8A-JPpsqxy/view) | `1UGKoEzEDkvk83zVDcuzjwg8A-JPpsqxy` | `1S4troO6WCvaVlFqJ-JPUxQcsGUzvvtO2` | text/csv | 4044 | `9202fd1d95256b659dbe464496f94706bf4c2fa0a9c6d6d8437ead8b9c278574` | Metadata readback |
| ARC-C8.1A-QA-001 | [PROJECTILES RUN-02.csv](https://drive.google.com/file/d/1xfMC7jS6DBMg_DkfJGyUbMoKAbFxFc7r/view) | `1xfMC7jS6DBMg_DkfJGyUbMoKAbFxFc7r` | `17yrsenAbLtSiy-P8BKjlC_yVnMlMmi1b` | text/csv | 3305 | `18963543714308e4041754249c34e30a8bfe7f48af5024841caf25711e56c47b` | Metadata readback |
| ARC-C8.1A-QA-001 | [DEATH-NATIVE RUN-03.csv](https://drive.google.com/file/d/1fdsrRoVcsX84FkT5QedIQBQfE1qUDMHT/view) | `1fdsrRoVcsX84FkT5QedIQBQfE1qUDMHT` | `17yrsenAbLtSiy-P8BKjlC_yVnMlMmi1b` | text/csv | 3769 | `14f455dd11f663abf67101222502b0c9c14bf037587114023a0e769e0dfff369` | Metadata readback |
| ARC-C8.1A-QA-001 | [DEATH-GDSCRIPT RUN-04.csv](https://drive.google.com/file/d/1efzHWSfNitKf2v-GOxjR7PuvXaTmsIr7/view) | `1efzHWSfNitKf2v-GOxjR7PuvXaTmsIr7` | `17yrsenAbLtSiy-P8BKjlC_yVnMlMmi1b` | text/csv | 3704 | `5012a4546cf24360443dcdbbb41254811f10c9e16b985965c8da247c5786143b` | Metadata readback |
| ARC-C8.1A-QA-001 | [DEATH-NATIVE RUN-05.csv](https://drive.google.com/file/d/1wdNCnHaFvvc1VKoXy9bnw8qJXcB_8UOZ/view) | `1wdNCnHaFvvc1VKoXy9bnw8qJXcB_8UOZ` | `17yrsenAbLtSiy-P8BKjlC_yVnMlMmi1b` | text/csv | 3770 | `9514a8b48e059551d3b4b8a8375d4b405a9323caa6248fb07c5c02fabd6977c3` | Metadata readback |
| ARC-C8.1A-QA-001 | [DEATH-NATIVE RUN-06.csv](https://drive.google.com/file/d/1MqMPoCjDuD50sYt-K8iWP3B86hH5ouRu/view) | `1MqMPoCjDuD50sYt-K8iWP3B86hH5ouRu` | `17yrsenAbLtSiy-P8BKjlC_yVnMlMmi1b` | text/csv | 3767 | `a32df18db7c8d8f8212ccab6feced734df0fe50176107c5f5cad9a697a6b24fd` | Metadata readback |
| ARC-C8.1A-QA-001 | [SMOKE-LOGS RUN-01.zip](https://drive.google.com/file/d/18bCyHaeCWtaBXP2ELZoDarA10_jYHYje/view) | `18bCyHaeCWtaBXP2ELZoDarA10_jYHYje` | `1pnfwDboWbqqRxecl0f0VTZZ9883cxBTw` | application/zip | 5600 | `7cdc8672d082f44920a99bb7a1bd85dd5fbac439f00afcf2b07fa5beb69d34d2` | Metadata readback |
| ARC-C8.1A-QA-001 | [AUDIT-EVIDENCE RUN-02.zip](https://drive.google.com/file/d/1Wq-Xb4EprNMB0nK7eXDGuGy4BGqFZ9Xn/view) | `1Wq-Xb4EprNMB0nK7eXDGuGy4BGqFZ9Xn` | `14Gvjs5EN5FOMoDfy91CuFxftJesQMxJ9` | application/zip | 2774459 | `825cbe9a36fa826134f83c354f161f6150e01e646cebe0ff115b84e4e505d355` | Metadata readback |
| ARC-C8.1A-QA-001 | [PARITY-DIAGNOSTIC RUN-03.zip](https://drive.google.com/file/d/1xldWTE-YjSNt7mvI2GAnXJBrnRlOL5dN/view) | `1xldWTE-YjSNt7mvI2GAnXJBrnRlOL5dN` | `14Gvjs5EN5FOMoDfy91CuFxftJesQMxJ9` | application/zip | 3783482 | `9aae896a61b4181211a7e5c973e9227df087a5bfe7cf06c79997a85fe3ab0584` | Metadata readback |
| ARC-C8.1A-QA-001 | [PARITY-REMAINING RUN-04.zip](https://drive.google.com/file/d/1JL6yG0zz_07CK5yjtAFbHuh8s5MmCLxq/view) | `1JL6yG0zz_07CK5yjtAFbHuh8s5MmCLxq` | `14Gvjs5EN5FOMoDfy91CuFxftJesQMxJ9` | application/zip | 5549578 | `92cf153ae6bf5eba042b3988b83efbbeeebbd7f5ea9bbb070f3fdd5f7fe7a618` | Metadata readback |

### QA-RELEASE-001 historical archive verification

**Current archive status: ARCHIVE PASS.** QA role status = READY; coordinator validation = PASS. This coordinator readback and registration supersede the initial PARTIAL checkpoint recorded in the historical log.

- **Source checkpoint:** game SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`; administrative HEAD recorded in manifest revision 02: `0bd81e8a1957a9f35eae4a1d4dc7276d0f59c174`; GitHub main HEAD before coordinator registration: `011d8d02beb4b9aee37268b792383b0b3393777b`. Compare from the game SHA: 78 ahead / 0 behind, 22 changed paths limited to `coordination/`, `plans/DEVELOPER_STATE.md` and `qa/`; no game source files changed. Compare from the manifest administrative HEAD to the coordinator readback HEAD: 2 commits, limited to QA state/index/report documentation.
- **Canonical archive manifest — revision 02:** [ARC-QA-RELEASE-001-QA-001__MANIFEST-REV-02.md](https://docs.google.com/document/d/1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK/edit), Drive ID `1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK`, MIME `text/markdown`, 8,706 bytes, SHA-256 `f7a8b3d6743817c88fd08865b15f51310fe02f9f21f0912a2561300f3ee20d35`, parent `02_QA/Reports/QA-RELEASE-001` (`1XzZvkMKcLwd9L-l0Jd-AxPLSxLrSfFjt`). Raw bytes independently downloaded and hashed; Drive metadata, size and SHA agree.
- **Historical manifest — revision 01:** [original manifest](https://docs.google.com/document/d/1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq/edit), Drive ID `1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq`, 7,763 bytes, SHA-256 `ded2b8674e68f7d40e9d3e9c1318edd6b1742bcf064ce560cd642f6b378e22b3`; still present and unchanged.
- **Evidence ZIP:** [Drive file](https://drive.google.com/file/d/1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv/view), ID `1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv`, `application/zip`, 16,884,311 bytes, SHA-256 `d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844`; parent `02_QA/Traces/QA-RELEASE-001`. Metadata remains consistent with the earlier independent byte-level readback.
- **Historical Runner Kit v4:** [original Drive file](https://drive.google.com/file/d/15axVmUp2KhcApCLjPOGIiAmTVatECwAQ/view), ID `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ`, `application/zip`, 4,619,575 bytes, SHA-256 `8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec`; retained unchanged in `02_QA/Reports/QA-RELEASE-001`.
- **Corrected historical Runner Kit v4 — ARCHIVE-FIX-01 (archive only):** [developer-owned Drive file](https://drive.google.com/file/d/1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5/view), ID `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5`, `application/zip`, 4,622,844 bytes, SHA-256 `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f`; parent `03_DEVELOPMENT/Handoffs` (`1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d)). Raw downloaded bytes independently hashed; Drive metadata and manifest revision 02 agree.

| Artifact | Drive file ID | Canonical parent | MIME / size | SHA-256 |
|---|---|---|---|---|
| Evidence ZIP | `1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv` | `02_QA/Traces/QA-RELEASE-001` | `application/zip` / 16,884,311 B | `d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844` |
| Original Runner Kit v4 (historical) | `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ` | `02_QA/Reports/QA-RELEASE-001` | `application/zip` / 4,619,575 B | `8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec` |
| Corrected Runner Kit v4 ARCHIVE-FIX-01 | `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5` | `03_DEVELOPMENT/Handoffs` | `application/zip` / 4,622,844 B | `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f` |
| Manifest revision 02 | `1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK` | `02_QA/Reports/QA-RELEASE-001` | `text/markdown` / 8,706 B | `f7a8b3d6743817c88fd08865b15f51310fe02f9f21f0912a2561300f3ee20d35` |

### Independent integrity readback

- Corrected ZIP: 20 entries; ZIP CRC PASS; downloaded byte count and SHA-256 match Drive metadata.
- `SHA256SUMS.txt`: 19/19 PASS, with all entries resolved by full package-root-relative path.
- Root `manifest.json`: 18/18 file size and SHA-256 entries PASS.
- Historical `baseline/manifest.json`: 6/6 file size and SHA-256 entries PASS.
- `RUNNER-SOURCE-HASHES.txt`: 5/5 source/configuration files match the original Runner Kit v4 byte-for-byte.
- Original Runner Kit v4 independently re-read: 18 entries, ZIP CRC PASS, SHA256SUMS 17/17 PASS, root manifest 16/16 PASS, baseline manifest 6/6 PASS.
- Cross-version comparison: 16 common files unchanged; only root `manifest.json` and `SHA256SUMS.txt` changed; two documentation files added; no original files removed. Historical Debug traces and all Runner source/configuration files are unchanged.
- The former mismatch was a path-selection error: root `manifest.json` and `baseline/manifest.json` share a basename but are distinct files with different valid hashes. Full relative paths pass in both versions. QA-RELEASE-001-003 also corrects the earlier erroneous 18/18 statement for the original archive to 17/17 actual checksum records.
- Handoffs folder listing contains the single expected ARCHIVE-FIX-01 object. No duplicate copy was uploaded. Original Runner Kit v4 and manifest revision 01 remain unchanged.
- No Drive sharing, ownership, retention, move or deletion changes were made.

**Registration decision:** ARC-QA-RELEASE-001-QA-001 = **ARCHIVE PASS**. QA role status = READY; coordinator validation = PASS. Technical milestone acceptance remains **QA-RELEASE-001 — ACCEPTED / PASS WITH RISKS** on game SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`; archive completion does not broaden that acceptance or close separate QA/performance debts.

This ARC package is not a full/incremental project backup. `BACKUP_LOG.md` and BK-* were not changed.

Current metadata rechecked on 08.12 for all five package files. Previous byte-level verification documented above; no new download for this package. The initial internal-hash issue was path selection, not corrupted payload. Manifest rev01 and original kit are historical proof, not current work inputs. No archive or technical result broadened.

**08.12 coordinator validation — RH-A-003 / Developer manifests.** Both native manifests and handoff content opened via Drive fetch (Docs API 429 recovered); live metadata matches exact IDs, canonical parents, MIME, ZIP sizes/SHA-256 of RES-019—021 and QA reproduction (4/4). Parent chains to Beardnhorde root verified, Handoffs and QA C8.1b folder listings checked (no same-name duplicate in these folders). Native manifest current provider sizes 5017/4611 B, not the earlier 1024 B in Developer checkpoint; content and IDs checked, no binary SHA for Docs. QA report independently rehashed 22 unique nested ZIP identities and 1191/1191 deduplicated sums; earlier coordinator counts include duplicates and are not additive. QA reproduction CRC/sums verified by QA on exact SHA, coordinator reused reported checks plus fresh metadata SHA-256; no fresh coordinator download/rehash or runtime. Access through connected account; separate permissions not inferred; QA actually fetched RES-019—021 per published report. Historical RH-A-002 archive remains separate. Archive PASS does not change any technical verdict. All Drive objects unchanged.


## Границы использования и связанные задачи (на дату B.2)

| Resource | Owner | Current condition / next step |
|---|---|---|
| S09.6 strict environment | Руководитель + QA | REV-02 зарегистрирована; DEC-016: функциональная достаточность exact frozen 02.4x принята, strict environment не выполнен. Raw BLOCKED_OR_FAILED сохранён; применимость к новому кандидату — QA по правилу 8. |
| TI1 / R14/R15 | Developer + QA + руководитель | REV-01 зарегистрирована; R14/R15 PARTIAL. DEC-016: утверждена подготовка контрактов и плана, не реализация и не defer; точная Performance boundary ожидает отдельного утверждения. См. TASKS. |
| ADM-015 | Designer + coordinator + leader | 05_DESIGN empty; owner STATE/CT-01—09 and round-trip NOT RUN per TASKS |
| Older templates | Координатор / владельцы | ADM-017 IN PROGRESS; актуальный статус и следующие действия — TASKS. |

## Completed resource corrections

| RES-009 historical checksum error | Developer / coordinator | Correction complete in index, Developer STATE and DEV_LOG; historical incorrect text retained |

## ADM-017 C — документарное сохранение без внешних артефактов

09.12.2026, проверенный HEAD `82cfdc5b922af684f90c844e765b584920e3b387`: C.1 Developer, C.2 QA, C.3 Designer — owner обоснования отсутствия новых уникальных внешних raw/binary материалов; [фактический GitHub diff](https://github.com/Vskurilov/goblin-survivors/compare/112db9cf6e2d8112bd9c220c9d735e29a4ab7c15...82cfdc5b922af684f90c844e765b584920e3b387) подтверждает только согласованные Markdown-документы. C.4 — собственный Markdown STATE и записи координатора. Координатор подтверждает NO ARCHIVE ARTIFACTS для этих документарных пакетов по §11 архивного протокола; канон GitHub, новые ARC/RES и пустые архивы не создаются. Связанные TASKS/DEV_LOG зарегистрированы; это не подтверждение отсутствия произвольных локальных файлов или новая инвентаризация Drive, не архивный/технический PASS других этапов или ADM-015. Исторические ARC/RES и открытые обязательства без изменений.

## ADM-017 D — NO ARCHIVE ARTIFACTS

09.12.2026, HEAD `6e4bd307a9471f77ae16e6b6a08e08657027b66d`: D.1—D.7 — документарные шаблоны, примеры, QA-методика (по явному поручению руководителя), административные записи. [Совокупный GitHub diff](https://github.com/Vskurilov/goblin-survivors/compare/409d9674048d8c952164078eeabcfc8b2d7b1c61...6e4bd307a9471f77ae16e6b6a08e08657027b66d) подтверждает 15 Markdown-путей; новых уникальных внешних raw/binary материалов в этой работе не создавалось. Координатор подтверждает NO ARCHIVE ARTIFACTS в данном scope по §11; канон GitHub, TASKS/DEV_LOG, новые ARC/RES/пустые ZIP не создаются. Это не инвентаризация Drive/локального ПК, не технический/CT PASS и не архивное закрытие ADM-015 или иных этапов.

## ADM-017 E — NO ARCHIVE ARTIFACTS

09.12.2026, HEAD `56ef302b2577a2e0fddd469b6b41e93f1aab433c`: канонический PROJECT_ENTRYPOINT v3.0 и точное зеркало Project Files, 7069 bytes, SHA-256 `43dda703bd8f6ea4594ddb8d169fa627543c2633e648a506d809f96e621885d6`, Git blob `4516f1f3f9c2ad6a177357f01b00dc2b4d38f03d`. Ручная замена руководителем подтверждена фактическим списком Project Files и проверкой bytes. Только Markdown и идентичная копия, новых уникальных внешних материалов нет; координатор подтверждает NO ARCHIVE ARTIFACTS в документарном scope. Новые ARC/RES/пустые ZIP не создаются; Drive не перепроверялся. Активация и CT — отдельные условия, см. TASKS/DEV_LOG.

## Inventory checkpoint and revision basis

08.12.2026 pre-write administrative HEAD `eaea13245a467955393ebfb129d9019e2eb04e03`. Initial recursive audit on 0e09d1dc3b6d270d40aacc32b90aea9b75d50523: 41 files / 16 directly registered by ID. v2.10 added 3 binary objects and already mentioned both S09.6 Docs. Refreshed Handoffs listing and metadata confirm all three newly uploaded binaries; other branches use earlier same-day recursive inventory, not a second complete fresh scan. Total observed: canonical root 28 folders including root and 44 files; alternate root 18 folders including root and zero files; 46 folders / 44 files = 90 objects. Canonical files: 01_ARCHIVES 1, 02_QA 17, 03_DEVELOPMENT 26, other categories zero. 42 binary/text SHA-256 metadata values distinct, 2 native Docs without comparable binary hash. Before v3.0: 21/44 IDs present including 2 already mentioned Docs. v3.0 covers all 44 observed files: 23 new physical IDs and 2 formerly mentioned Docs formalized among the 25 approved records. Preserve RES-001—021; new RES-022—026 and existing ARC-C8.1A-QA-001 avoid collisions. No universal cross-account access or semantic duplicate claim. Fresh binary rehash only RES-009 Endurance; earlier byte checks retained with provenance. No new runtime tests, no Drive writes.

Leader approved RI-01—RI-10 plus review of obsolete versions. Obsolete runner versions, superseded documents and historic patches removed from current launch navigation. Minimal necessary historical references retained for approved registration and QA traceability. Old duplicate procedural text removed, exact Git history preserved; physical removal and deletion of still-needed evidence require separate retention/dependency decision. No other GitHub files changed by this revision. Record approval in DEV_LOG at separate review.

