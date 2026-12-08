# Beardnhorde — Resource Index

Updated: 2026-12-08. Version: 2.10. Owner: Project Coordinator.

This index is the navigation point for shared project resources. GitHub remains the source of truth for current code and engineering documentation. Google Drive stores large artifacts and backups. ChatGPT Project provides shared working context; chat-local attachments are not assumed to be available across chats.

## Canonical stores

| Store | Purpose | Entry point |
|---|---|---|
| GitHub | Code, coordination, QA reports, patches that are committed | https://github.com/Vskurilov/goblin-survivors |
| Google Drive | Historical ZIPs, large QA artifacts, logs, traces, builds and backups | [Beardnhorde Drive](https://drive.google.com/drive/folders/1JpnUg3d332bwSVJeX0Bc5a016KB1pbOO) |
| ChatGPT Project | Shared instructions and project sources | Beardnhorde project Sources |

## Google Drive structure

- [00_CURRENT](https://drive.google.com/drive/folders/1hDnv28qofcJKOVzH4vb8k-VOYvxdbyOq) — current status and builds.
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

## Registered resources

| ID | Resource | Location | Integrity / state |
|---|---|---|---|
| RES-001 | Historical project archive, 25.10.2026 | [ZIP in Drive](https://drive.google.com/file/d/1Ti6WXBs8owaL-mYvWN7fS3FtFDO_IG3Z/view?usp=drivesdk) | 63,921,425 bytes; SHA-256: `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e`; read-only Drive metadata rechecked 02.12.2026 from QA and developer role chats; folder path, size and hash match |
| RES-002 | Current source code | GitHub main | Repository: Vskurilov/goblin-survivors |
| RES-003 | Coordination rules and logs | [coordination/](https://github.com/Vskurilov/goblin-survivors/tree/main/coordination) | Current committed documents |
| RES-004 | QA instructions and reports | [qa/](https://github.com/Vskurilov/goblin-survivors/tree/main/qa) | Current committed documents |
| RES-005 | C8.1a/b test evidence | Google Drive QA folders / GitHub QA reports | Register each artifact with SHA-256 when received |
| RES-006 | Continuity protocol, role STATE templates and acceptance tests | [CONTINUITY_PROTOCOL.md](CONTINUITY_PROTOCOL.md) / [CONTINUITY_ACCEPTANCE_TEST.md](CONTINUITY_ACCEPTANCE_TEST.md) | DEC-009/DEC-014/DEC-015; CONTINUITY v1.4 and CT v1.3; designer connects separately under ADM-015; historical ADM-010/ADM-013 results for the three previous roles are not reopened |
| RES-007 | Milestone archive protocol and manifest template | [MILESTONE_ARCHIVE_PROTOCOL.md](MILESTONE_ARCHIVE_PROTOCOL.md) / [manifest template](templates/MILESTONE_ARCHIVE_MANIFEST_TEMPLATE.md) | DEC-011 approved 02.12.2026; v1.2 applies owner-based archive rules to designer artifacts in 05_DESIGN under DEC-015 |
| RES-008 | Context Guard / Emergency Handoff protocol and template | CONTINUITY_PROTOCOL.md §§12–13, ROLES.md, CONTINUITY_ACCEPTANCE_TEST.md CT-09 v1.2, templates/EMERGENCY_HANDOFF_TEMPLATE.md | **ADM-013 CLOSED 04.12.2026 — PASS WITH RISKS.** Coordinator PASS; QA PASS WITH RISKS; Developer PASS WITH RISKS. All three role-specific checkpoints/clean-chat round-trips verified; owner STATE commits/diffs/readback and write boundaries checked. Developer owner commit 6a3379d288f5b2ab9985bfcaa8050cddc6df0542 is STATE-only (plans/DEVELOPER_STATE.md); six-item developer artifact set is canonical in RES-009. Endurance/Full raw Drive bytes independently verified: exact source SHA-256, size, ZIP CRC and internal SHA256SUMS PASS. Residual non-blocking risks: historical platform incident details NOT CAPTURED; current Windows checkout not freshly inspected and last-known dirty paths are not claimed as current. C8.1b Full FAIL_STRICT / DEBT-QA-003 / Release / independent QA / integration are separate engineering gates and do not block ADM-013. Separate Draft-02.4d Full and Endurance evidence remain CHAT-LOCAL / NOT ARCHIVED for later technical QA handoff; they are outside ADM-013's six-item preservation set. Latest developer technical STATE commit 015e233 is separate from the CT-09 owner checkpoint and does not change the ADM-013 verdict. |
| RES-009 | C8.1b Draft-02.4c developer interim preservation and runtime evidence | Candidate ZIP: https://drive.google.com/file/d/1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q/view / Handoff: https://docs.google.com/document/d/1vLlGVluvIsylQnl0HoouK8guN3vAm4ln/edit / Extended: https://drive.google.com/file/d/1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9/view / Performance: https://drive.google.com/file/d/1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq/view / Endurance: https://drive.google.com/file/d/1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz/view / Full: https://drive.google.com/file/d/1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53/view | Owner: developer; game base SHA bbe494e7ba127b560aba87d233551e53f1ab78de. Candidate ZIP ID 1tIQInTzSwnDQDgHh3nrB6vWg_OVJn3-Q: 4,685,096 B, SHA-256 b1320bea9ce1039f2c37abfdc902e307b9744f9729822302a6ce765cf9279937. Handoff ID 1vLlGVluvIsylQnl0HoouK8guN3vAm4ln: 4,719 B, SHA-256 f67a3b108c55d02af9ce39c2493398fd017a3f2c3c1ad078210fff183634dcfd. Extended run 20261204-133751-065: 198,700 B, SHA-256 992625084928a3e07b14e8a685c5c34b68f067e41e159cd0532f9cda1ac1269b, Drive ID 1mmD9HcQ6TUOk_PugnzMrMOv3-iL72EA9. Performance run 20261204-140328-230: 234,209 B, SHA-256 6fe067790d17f6b212954ea747965c281a85df2c1fb549d2014c806581e2a503, Drive ID 1fIEaal6dkJSLAYTL_wQ3u2SzbeCjP8sq. Endurance run 20261204-180723-772: 463,772 B, SHA-256 46cc1628cb7b3549a6fe8e86ed0ef7bcb4128a9a968fe8a5b61d2cf8f3a9cab7, Drive ID 1juELPBhgUnMPh6bI_FKwCgwVxGfPvKHz; raw Drive readback exact, ZIP CRC PASS, SHA256SUMS 61/61 PASS. Full run 20261204-190205-762: 9,525,239 B, SHA-256 988dd62041ee5981805e7fae1416cfaae752cc9578af03b8d90dc45c537484da, Drive ID 1DgD8jnL1wpXuED6z2W6lnU99ZRadwK53; raw Drive readback exact, ZIP CRC PASS, SHA256SUMS 250/250 PASS. Both new items are in 03_DEVELOPMENT/Handoffs, parent folder verified. Full result remains FAIL_STRICT (same-backend Base/Candidate PASS; strict Native/GDScript parity FAIL, DEBT-QA-003); Full Long metadata says 5.0 min while argv/CSV say 0.5 min. These technical results are recorded as-is; archive verification is not C8.1b acceptance and does not gate ADM-013. Later Draft-02.4d Full run 20261204-194837-110 (SHA-256 b6c05798f1e410e0f837c89b3863d38f93fc81e571defa3af0f541739946feca) and Endurance run 20261204-200714-787 (465,309 B; SHA-256 3496761dd0b0786e27de9cab4750dd3fe7d93805f45d7b8a8a41f0aac35a50a7) are separate from the six-item Draft-02.4c CT-09 set, remain CHAT-LOCAL / NOT ARCHIVED with no Drive IDs, and must be preserved before their own technical QA handoff; they are not ADM-013 blockers. Formal ARC for C8.1b remains separate. |
| RES-010 | Project entrypoint / role bootstrap | PROJECT_ENTRYPOINT.md | Canonical coordinator-maintained first-read instruction for all roles; version 2.4 published 07.12.2026. ChatGPT Project Files copy is a static mirror and must be replaced manually by the leader. |
| RES-011 | C8.1b Draft-02.4f High-Density Endurance runtime evidence — run 20261204-233110-239 | [Evidence ZIP in Drive](https://drive.google.com/file/d/1k4OpZX7qVqtGfvJ7r1tMTITn_Jcg50R-/view?usp=drivesdk) | Project lead supplied the original run archive; coordinator uploaded it unchanged to 03_DEVELOPMENT/Handoffs. 410,349 bytes; SHA-256 `80c3f3bfcc1db481a782ca9e47828350331718fa56fc5caab853f4bf85cbe99f`; Drive metadata confirms `application/zip`, exact size and SHA. ZIP 62 entries / CRC PASS; `SHA256SUMS.txt` 61/61 PASS. Game base `bbe494e7ba127b560aba87d233551e53f1ab78de`; Runner `DRAFT-02.4f-HIGH-DENSITY-REPORT-FIX`. Runtime report `BLOCKED_OR_FAILED` due aggregate long-fight duration tolerance conflict; all four raw CSVs exist and all hold exactly 1000 alive per recorded tick, but current-GDScript aggregate duration 300.085s exceeds the Runner's 0.06s total tolerance despite each 10s window being allowed 600–601 ticks. Three profiles validate; current-GDScript summary aborts before top-level `high_density_endurance` is written. Not an engineering acceptance. |
| RES-012 | C8.1b Draft-02.4g Runner kit — Long Fight physics-tick accounting | [Developer kit in Drive](https://drive.google.com/file/d/1WiFUz6ykJiFdS_d4mh8tRW3c1MZWmcQG/view) | Developer-owned kit in `03_DEVELOPMENT/Handoffs`; Drive ID `1WiFUz6ykJiFdS_d4mh8tRW3c1MZWmcQG`, `application/zip`, 4,727,952 bytes, SHA-256 `694870bff184d02d1731e722cdd1a6227f0f3156944f7ec0df3cd2477cba56bd`. Coordinator metadata readback confirms MIME, size, SHA and Handoffs parent; Developer reports ZIP CRC PASS, manifest 50/50, SHA256SUMS 51/51 and offline 62/62 PASS. Windows run 20261205-093216-913 passed all four per-profile validators but overall report assembly is `BLOCKED_OR_FAILED` because orchestration keys do not match canonical report keys. Not an endurance/report PASS or acceptance. |
| RES-013 | C8.1b Draft-02.4h Runner kit — one-minute High-Density smoke | [Developer kit in Drive](https://drive.google.com/file/d/1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8/view) | Developer-owned kit in `03_DEVELOPMENT/Handoffs`; Drive ID `1lJx6pz-o79_UJKZodXgNqqTwPZWqOvk8`, `application/zip`, 4,740,226 bytes, SHA-256 `8d8efcff2505052f6e5ee72177389cef5296c31d141209ed6b029c79eef373d0`. Coordinator metadata readback confirms MIME, size, SHA and Handoffs parent; Developer reports ZIP CRC PASS, SHA256SUMS 54/54, manifest inventory 53/53, fresh extraction verification PASS and offline 70/70 PASS. One-minute Windows smoke run 20261205-103628-048 is `PASS_HIGH_DENSITY_SMOKE_ONLY`; related evidence ZIP (153,611 bytes, SHA-256 `fa5dc27653c60dd4a385331f877e84b89afe560ce0464cc352fda49907d4c196`) remains CHAT-LOCAL / NOT ARCHIVED, with no Drive ID. Five-minute Endurance, Release, Performance, independent QA and acceptance remain NOT RUN / NOT DONE. |
| RES-014 | C8.1b Draft-02.4h five-minute High-Density Endurance evidence — run `20261205-111338-747` | [Evidence ZIP in Drive](https://drive.google.com/file/d/1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f/view) | Developer-owned evidence in `03_DEVELOPMENT/Handoffs`; Drive ID `1RJKW429xOJ_NcR7K6roSAdRqK4w6Ef7f`, `application/zip`, 403,926 bytes, SHA-256 `941c565678f8c9cec64e3caea5a753cca6c19431c8eb2bafd571262d3acc3b20`. Coordinator downloaded the exact Drive bytes and independently verified size/SHA, ZIP CRC (64 entries) and `SHA256SUMS.txt` 63/63; patch SHA-256 `67dcb4b0a759ddf4c5c47a485ccb38b3e62a14a8489bd6485e41ee054d8198f0`. Source inventory: 255 Base / 255 Candidate paths; only changed path `scripts/debug/stress_test.gd`, candidate source SHA-256 `1330729aff564ca68a8a21e6662ca1ea14d9f34fa09d66a66deb6ed0f8ce7f72`. Four profiles × 30 complete CSV rows; exact 1,000 alive, zero violations, 100% hold; Current GDScript 18,007 samples (23×600 + 7×601). Report `PASS_HIGH_DENSITY_ENDURANCE_ONLY`; DEBUG only, not Release/performance or full-suite PASS. `same_backend`, `strict_cross_backend` and `known_baseline_exact` are NOT RUN. The package's `runner_revision` string retains the `ONE-MINUTE-HIGH-DENSITY-SMOKE` label while report suite/contract identify 5-minute `endurance-density`; QA should verify this provenance/label discrepancy. Independent QA reports [EVIDENCE-001](https://github.com/Vskurilov/goblin-survivors/blob/main/qa/reports/C8.1/QA-C8.1b-EVIDENCE-001.md) and follow-up [EVIDENCE-002](https://github.com/Vskurilov/goblin-survivors/blob/main/qa/reports/C8.1/QA-C8.1b-EVIDENCE-002.md) record PASS WITH RISKS / QA evidence-check CLOSED for this exact archive only. EVIDENCE-002 corrects the environment to Windows 11 build 22631. Full C8.1b milestone verdict and owner acceptance remain open. |
| RES-015 | C8.1b five-minute High-Density Endurance independent QA evidence verdict | [QA-C8.1b-EVIDENCE-001 in GitHub](https://github.com/Vskurilov/goblin-survivors/blob/main/qa/reports/C8.1/QA-C8.1b-EVIDENCE-001.md) | QA report committed 05.12.2026; verdict PASS WITH RISKS; QA evidence-check CLOSED, scoped only to RES-014 and game/base SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`. Does not certify Release runtime, natural-spawner endurance, performance, full C8.1b, integration or owner acceptance. Historical EVIDENCE-001 reported Windows 10; follow-up EVIDENCE-002 corrects this to Windows 11 build 22631 based on metadata/CSV runtime headers and Developer/Coordinator records. |
| RES-016 | C8.1b five-minute High-Density Endurance follow-up independent QA report | [QA-C8.1b-EVIDENCE-002 in GitHub](https://github.com/Vskurilov/goblin-survivors/blob/main/qa/reports/C8.1/QA-C8.1b-EVIDENCE-002.md) | QA report committed 05.12.2026 (`5497a1940c79599876523d93cabd6891354aa4df`); verdict PASS WITH RISKS for RES-014 only. Re-audits raw archive, SHA/CRC/internal sums, source inventory, byte-exact candidate, 4 profiles × 30 windows, CSV/process/logs and offline 70/70. Corrects runtime environment to Windows 11 build 22631. Does not close full QA-C8.1b-FINAL or certify Release/Performance/natural-spawner/integration/owner acceptance. |
| ARC-QA-RELEASE-001-QA-001 | QA-RELEASE-001 evidence package (Evidence ZIP, historical Runner Kit v4, corrected ARCHIVE-FIX-01, manifest revisions 01/02) | [Manifest rev02](https://docs.google.com/document/d/1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK/edit); [Evidence ZIP](https://drive.google.com/file/d/1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv/view); [historical Runner Kit v4](https://drive.google.com/file/d/15axVmUp2KhcApCLjPOGIiAmTVatECwAQ/view); [corrected Runner Kit ARCHIVE-FIX-01](https://drive.google.com/file/d/1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5/view); 02_QA/Traces/QA-RELEASE-001 + 02_QA/Reports/QA-RELEASE-001 + 03_DEVELOPMENT/Handoffs | **ARCHIVE PASS** — coordinator readback and registration complete; ZIP CRC 20/20, SHA256SUMS 19/19, root manifest 18/18, baseline manifest 6/6, Runner source hashes 5/5. Game SHA bbe494e; no game-code changes. |

| RES-017 | Designer archive folder | [05_DESIGN in Google Drive](https://drive.google.com/drive/folders/1Wriw3babpsT6ZMCLmFzmLhKfOLrDFUfv) | Folder ID `1Wriw3babpsT6ZMCLmFzmLhKfOLrDFUfv`; parent Beardnhorde root `1JpnUg3d332bwSVJeX0Bc5a016KB1pbOO`; MIME `application/vnd.google-apps.folder`; created 2026-12-07; empty at verification; `shared=false`. No sharing/ownership/retention changes. |
| RES-018 | Designer GitHub workspace | [design/](https://github.com/Vskurilov/goblin-survivors/tree/main/design) | DEC-015 workspace; README.md and DESIGN_RULES.md published; DESIGNER_STATE.md is intentionally owner-created during first BOOTSTRAP. No GDD migration or additional design subfolders approved. |

| RES-019 | S09.6 final Developer handoff | [C8.1b-RH-A-S09-FINAL-DEVELOPER-HANDOFF.zip](https://drive.google.com/file/d/1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q/view) | Developer; parent Handoffs `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d`; MIME `application/x-zip-compressed`; 6,630,579 B; SHA-256 `9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8`; independent Drive bytes SHA/CRC PASS; 10/10 outer; 1,147/1,147 nested checksum records (includes preserved copies) PASS; see 08.12 readback below. |
| RES-020 | TI1 kit | [C8.1b-Telemetry-Integrity-TI1-Kit.zip](https://drive.google.com/file/d/1rBTVfiY8zA04mzspHfCYcEVlGcGX88Lp/view) | Developer; parent Handoffs `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d`; MIME `application/x-zip-compressed`; 5,211,789 B; SHA-256 `d73a11dc6511da0019df9039e8ab6c7407145836fa0a7422921162bcccc00282`; independent Drive bytes SHA/CRC PASS; 8/8 outer; 548/548 nested Runner PASS; see 08.12 readback below. |
| RES-021 | TI1 runtime evidence | [Telemetry-Integrity-TI1-Evidence.zip](https://drive.google.com/file/d/1SHvkGHiVgrE9ZvixU3jVP3Zd84VgS4py/view) | Developer; parent Handoffs `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d`; MIME `application/zip`; 1,188,514 B; SHA-256 `765acdd68eff17769d7bb2bfa6447b0c86e168274bbdfc9de263f5061cd1612b`; independent Drive bytes SHA/CRC PASS; 13/13 outer; 352/352 across eight nested evidence ZIPs PASS; see 08.12 readback below. |

## Operating rules

1. Register new large artifacts here with a stable Drive URL, owner, date, and SHA-256 where available.
2. Keep code and committed engineering documentation in GitHub; do not treat Drive copies as authoritative code.
3. Store large CSV, logs, traces, video and ZIP artifacts in Drive; reports should link to them rather than embed large binaries.
4. Do not assume chat-local attachments are shared between chats. Prefer GitHub/Drive links and project-level sources.
5. The Drive root is currently private to the connected Google account; sharing with other humans or accounts requires an explicit permissions decision.
6. Never place secrets, personal data or confidential artifacts in the public GitHub repository.
7. For every full/incremental project backup, record creation date, source commit, archive checksum, size, and restore test status in BACKUP_LOG.md.
8. After each major milestone, each producing role archives its own unique reproducibility artifacts in the role's approved Drive folder and supplies a manifest. First check this index and Drive for an existing identical artifact.
9. Register milestone packages here with stable ID ARC-<MILESTONE>-<ROLE>-NNN, canonical Drive folder/file links, owner, milestone, source code SHA, admin HEAD, size, SHA-256, and verification state. The manifest lists every file.
10. A role verifies the uploaded file after upload (metadata and, where possible, uploaded bytes). If SHA-256 cannot be independently checked, record that limitation and mark the package PARTIAL/BLOCKED, never PASS.
11. Do not alter Drive sharing, ownership, retention or delete/overwrite existing artifacts without explicit approval from the project lead.
12. Under DEC-014, preserve unique reproducible chat artifacts needed for the next step as soon as created/received; owner uploads own files, checks source/upload SHA-256, and reports CHAT-LOCAL/LOCAL-ONLY/BLOCKED if unavailable. This interim preservation does not create an ARC package per file.

## Approved cross-role resource workflow (02.12.2026)

Approved by the project lead. This procedure applies to the coordinator, QA, developer and other project roles when using shared project resources.

1. At the start of work, open this `RESOURCE_INDEX.md` from the current GitHub `main`.
2. Find the resource by its stable ID and use the registered canonical location/link and integrity metadata.
3. Open the original resource in its canonical store (GitHub or Google Drive); do not rely on a chat-local copy when a registered shared source exists.
4. Do not ask the project lead to reattach or re-upload a resource that is already registered and accessible through the connected integrations.
5. If access fails, report the role/chat, resource ID and canonical link, connector used, and exact error. Do not silently create a duplicate or replace the registered resource.
6. Treat chat-local attachments as local unless their availability through a shared source is explicitly confirmed.

Scope: this workflow standardizes discovery and access; it does not grant Google Drive permissions or imply access by other Google accounts. The current Drive root remains private to the connected account unless separately shared. Keep GitHub authoritative for code and committed engineering documentation; keep large binaries and evidence in their registered Drive locations.

## Access validation

On 2026-12-02, read-only Google Drive metadata access to RES-001 was reported independently from both QA and developer role chats. Both reports identify the same file ID, MIME type, size and SHA-256; QA additionally confirms the parent chain `Historical` → `01_ARCHIVES` → `Beardnhorde`, while the developer report confirms the file's parent is Historical. This confirms Google Drive connector access from these two role chats under the connected account. Drive reports `shared=false` (developer also reports `drive_id=null` and `source_visibility_status=not_shared`), so access by other Google accounts is not established. These checks were metadata-only: the archive was not downloaded or modified, and the SHA-256 was read from Drive metadata rather than recomputed from the bytes in these sessions. This does not independently prove availability through ChatGPT Project Sources or in role chats not yet tested.


## Approved role continuity workflow (02.12.2026)

Use `CONTINUITY_PROTOCOL.md` as the mandatory BOOTSTRAP/CHECKPOINT procedure and `CONTINUITY_ACCEPTANCE_TEST.md` for first-run validation in each role chat. The approved STATE paths are:
- Coordinator: `coordination/COORDINATOR_STATE.md`
- Developer: `plans/DEVELOPER_STATE.md` (developer's write permission is limited to this one file)
- QA: `qa/QA_STATE.md`

The role owner creates and updates their own STATE. Do not write another role's STATE. STATE files are navigation snapshots, not replacements for the task registry, decision log, technical handoff or QA report.

## Coordinator verification — RES-001 (02.12.2026)

The original project ZIP in the current project container was independently hashed by the coordinator: 63,921,425 bytes, SHA-256 `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e`. Google Drive metadata for RES-001 returned the identical size and SHA-256, parent Historical (ID `1XvkBa4XswmdnVLcYq550kOqK5tIcc2vq`), shared=false. Existing canonical file retained; no duplicate, move, replacement or sharing change. Drive bytes were not downloaded or independently rehashed. Historical reference only; current code is GitHub main.

## Approved milestone archive workflow — DEC-011 (02.12.2026)

The project lead approved mandatory role-owned archiving after every major milestone. The detailed normative procedure is [MILESTONE_ARCHIVE_PROTOCOL.md](MILESTONE_ARCHIVE_PROTOCOL.md); manifest: [MILESTONE_ARCHIVE_MANIFEST_TEMPLATE.md](templates/MILESTONE_ARCHIVE_MANIFEST_TEMPLATE.md).

### Canonical Drive destinations

- Developer: [Patches](https://drive.google.com/drive/folders/1cu80UXUyC4CmGuwsKHzR3Weihtmiqcfx), [DLL](https://drive.google.com/drive/folders/1ZlsJcDb7JgU4O4wcdam5u4KPO0EPWz6H), [Handoffs](https://drive.google.com/drive/folders/1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d) under 03_DEVELOPMENT.
- QA: [CSV](https://drive.google.com/drive/folders/1S4troO6WCvaVlFqJ-JPUxQcsGUzvvtO2), [Logs](https://drive.google.com/drive/folders/1LV3I7DYBwD-ktftUqiT8FzkPR-zXYrA6), [Traces](https://drive.google.com/drive/folders/1Vc4wbqPwmrsaWd8WkbuLLbV9FnIGi_Vw), [Videos](https://drive.google.com/drive/folders/18pnQ2jV2Z7f67-YdApCHvlQPH48TXMv_), [Reports](https://drive.google.com/drive/folders/1O0ZF0awHObIgt4Xv9ROQ8CWHg4bv6O5R) under 02_QA.
- Coordinator: [Full backups](https://drive.google.com/drive/folders/1F8qRk4Yn4HWt5Axm8iHg_X-WzJuDEqGT) and [Incremental backups](https://drive.google.com/drive/folders/1gtnq6sp-c_OwwjAJotSOxLSGEiK-WwHY) under 04_BACKUPS; separate project backup process, not the role-artifact upload destination.

Use existing category folders and create a milestone subfolder only if needed. The current folder tree is already registered above; this documentation change did not create or move Drive files. Keep the Drive root private to the connected account unless the project lead explicitly approves a permissions change.

### Package identity and verification

- Stable package ID: ARC-<MILESTONE>-<ROLE>-NNN, e.g. ARC-C8.1A-QA-001.
- Suggested filename: <MILESTONE>__<ROLE>__<ARTIFACT>__<CODE-SHA7>__RUN-<NN>.<ext>.
- One manifest per role/package; list every file, purpose, source SHA-256, uploaded Drive file ID and URL, MIME, size in bytes, upload date, integrity-check method/result, source SHA/test run and limitations.
- Reuse an existing file when its content hash matches. Never upload duplicate copies just to satisfy the process.
- GitHub remains canonical for source code, committed text documentation, TASKS, DEV_LOG, STATE and QA verdicts. Drive stores large/binary/run artifacts and immutable reproducibility packages not already available in GitHub.

### Archive states

- PASS: all required unique files uploaded or validly reused, links and metadata verified, file integrity verified, manifest registered by coordinator.
- PARTIAL: some artifacts uploaded, or integrity/access verification incomplete; missing items listed.
- BLOCKED: upload/access is unavailable or a required artifact cannot be obtained; exact error and owner recorded.
- NO ARCHIVE ARTIFACTS: role produced no unique external artifact; reason recorded and coordinator confirms.
- ARCHIVE PENDING: role submitted a package, but coordinator readback/registration is not complete.

Milestone acceptance and archive status are independent. An accepted milestone may remain ARCHIVE PENDING, but it is not called fully archived until coordinator verification. A milestone archive is not a full project backup.


## Registered milestone package — ARC-QA-RELEASE-001-QA-001

**Current archive status: ARCHIVE PASS.** QA role status = READY; coordinator validation = PASS. This coordinator readback and registration supersede the initial PARTIAL checkpoint recorded in the historical log.

- **Source checkpoint:** game SHA `bbe494e7ba127b560aba87d233551e53f1ab78de`; administrative HEAD recorded in manifest revision 02: `0bd81e8a1957a9f35eae4a1d4dc7276d0f59c174`; GitHub main HEAD before coordinator registration: `011d8d02beb4b9aee37268b792383b0b3393777b`. Compare from the game SHA: 78 ahead / 0 behind, 22 changed paths limited to `coordination/`, `plans/DEVELOPER_STATE.md` and `qa/`; no game source files changed. Compare from the manifest administrative HEAD to the coordinator readback HEAD: 2 commits, limited to QA state/index/report documentation.
- **Current manifest — revision 02:** [ARC-QA-RELEASE-001-QA-001__MANIFEST-REV-02.md](https://docs.google.com/document/d/1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK/edit), Drive ID `1EsT-O1sKuC-pbUFBg0_huu3zcPTU-LHK`, MIME `text/markdown`, 8,706 bytes, SHA-256 `f7a8b3d6743817c88fd08865b15f51310fe02f9f21f0912a2561300f3ee20d35`, parent `02_QA/Reports/QA-RELEASE-001` (`1XzZvkMKcLwd9L-l0Jd-AxPLSxLrSfFjt`). Raw bytes independently downloaded and hashed; Drive metadata, size and SHA agree.
- **Historical manifest — revision 01:** [original manifest](https://docs.google.com/document/d/1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq/edit), Drive ID `1q2Nq562PmSPF5Huj0w-M1ALaibpD7osq`, 7,763 bytes, SHA-256 `ded2b8674e68f7d40e9d3e9c1318edd6b1742bcf064ce560cd642f6b378e22b3`; still present and unchanged.
- **Evidence ZIP:** [Drive file](https://drive.google.com/file/d/1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv/view), ID `1dZkQXa6C5VcxtOJO6FExwsyL-7AskoOv`, `application/zip`, 16,884,311 bytes, SHA-256 `d5ce29a1c9ce33d32a24fa6e48dceddcc26c45ce8155648d39e433bd5a13e844`; parent `02_QA/Traces/QA-RELEASE-001`. Metadata remains consistent with the earlier independent byte-level readback.
- **Historical Runner Kit v4:** [original Drive file](https://drive.google.com/file/d/15axVmUp2KhcApCLjPOGIiAmTVatECwAQ/view), ID `15axVmUp2KhcApCLjPOGIiAmTVatECwAQ`, `application/zip`, 4,619,575 bytes, SHA-256 `8f51edc6cd38c856f09506dbfcc68c5d8e0ab5b2d28911be6c295452897395ec`; retained unchanged in `02_QA/Reports/QA-RELEASE-001`.
- **Current corrected Runner Kit v4 — ARCHIVE-FIX-01:** [developer-owned Drive file](https://drive.google.com/file/d/1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5/view), ID `1q7UHnBhxRptNLidJe6Fkh8DTwulkWPI5`, `application/zip`, 4,622,844 bytes, SHA-256 `319488a43fdfe6549e4a6c570365e0e6270d660401004cbcd47369291c8f482f`; parent `03_DEVELOPMENT/Handoffs` (`1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d)). Raw downloaded bytes independently hashed; Drive metadata and manifest revision 02 agree.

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


## 08.12.2026 — S09.6 / TI1 canonical Drive readback

Pre-write main HEAD `0e09d1dc3b6d270d40aacc32b90aea9b75d50523`; game/base `bbe494e7ba127b560aba87d233551e53f1ab78de` (compare 272 ahead / 0 behind, documentation only). Developer STATE §§63–64 and QA STATE checked. Owner-uploaded binaries now exist in canonical `03_DEVELOPMENT/Handoffs` (parent `1vH3jaedfSMX-PEI-yc-ecx2y0nC2KV6d`). All three downloaded raw ZIPs independently rehashed: exact size and SHA-256 match Developer STATE and Drive metadata; recursive ZIP CRC and SHA256SUMS verification PASS, no mismatches. Missing-binary blocker superseded. No new runtime tests.

- RES-019 — [C8.1b-RH-A-S09-FINAL-DEVELOPER-HANDOFF.zip](https://drive.google.com/file/d/1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q/view), 6,630,579 B, SHA-256 `9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8`; 10/10 outer; 1,147/1,147 nested checksum records (includes preserved copies).
- RES-020 — [C8.1b-Telemetry-Integrity-TI1-Kit.zip](https://drive.google.com/file/d/1rBTVfiY8zA04mzspHfCYcEVlGcGX88Lp/view), 5,211,789 B, SHA-256 `d73a11dc6511da0019df9039e8ab6c7407145836fa0a7422921162bcccc00282`; 8/8 outer; 548/548 nested Runner.
- RES-021 — [Telemetry-Integrity-TI1-Evidence.zip](https://drive.google.com/file/d/1SHvkGHiVgrE9ZvixU3jVP3Zd84VgS4py/view), 1,188,514 B, SHA-256 `765acdd68eff17769d7bb2bfa6447b0c86e168274bbdfc9de263f5061cd1612b`; 13/13 outer; 352/352 across eight nested evidence ZIPs.

**ARC-C8.1b-DEV-001 / S09.6: PARTIAL — binary integrity PASS and resource registration complete; package closure pending owner manifest revision.** [Original manifest](https://docs.google.com/document/d/15a018_Hyqj-xZst9y0vZP22C18gCy8j-0F57dHL7gvg/edit) still states Drive upload NOT DONE (historical as of 07.12); [handoff Doc](https://docs.google.com/document/d/1ium7y1korqmAqTEUSjCRoaSQSWNPXI5A5IXwPROjJPs/edit) remains in Handoffs. Standalone Markdown is included inside RES-019 with exact hash `1b1ba8d3eeb11848b4a6e7fbfebbe3964848c3e20b0e90f9b9f0a4ff658e2d33`; separate Library readback not repeated. Owner to publish manifest revision with Drive IDs and reconcile standalone report reuse. TI1 binary integrity PASS; package-level manifest/registration closure pending owner. Do not equate archive integrity with technical QA.

Developer reports S09.6 completion with restored `PASS_WITH_ENVIRONMENT_VARIANCE` (raw wrapper `BLOCKED_OR_FAILED` due driver change); TI1 `PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY`. Independent QA-C8.1b-RH-A-002 remains BLOCKED / RH-A OPEN pending follow-up; full QA-C8.1b-FINAL PARTIAL / PENDING / BLOCKED; DEV-C8.1b OPEN / NOT ACCEPTED. R14/R15, DEBT-QA-003, Performance/Release, integration and owner acceptance not closed by this registration. No game code, other-role STATE, Drive sharing, ownership, retention or files changed.
