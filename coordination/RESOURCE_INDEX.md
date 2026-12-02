# Beardnhorde — Resource Index

Updated: 2026-12-02. Version: 1.1. Owner: Project Coordinator.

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

## Registered resources

| ID | Resource | Location | Integrity / state |
|---|---|---|---|
| RES-001 | Historical project archive, 25.10.2026 | [ZIP in Drive](https://drive.google.com/file/d/1Ti6WXBs8owaL-mYvWN7fS3FtFDO_IG3Z/view?usp=drivesdk) | 63,921,425 bytes; SHA-256: `249514daa530126996166124c6461343031e8adebd00173b502a72006852828e`; read-only Drive metadata rechecked 02.12.2026 from QA and developer role chats; folder path, size and hash match |
| RES-002 | Current source code | GitHub main | Repository: Vskurilov/goblin-survivors |
| RES-003 | Coordination rules and logs | [coordination/](https://github.com/Vskurilov/goblin-survivors/tree/main/coordination) | Current committed documents |
| RES-004 | QA instructions and reports | [qa/](https://github.com/Vskurilov/goblin-survivors/tree/main/qa) | Current committed documents |
| RES-005 | C8.1a/b test evidence | Google Drive QA folders / GitHub QA reports | Register each artifact with SHA-256 when received |
| RES-006 | Continuity protocol, role STATE templates and acceptance tests | [CONTINUITY_PROTOCOL.md](CONTINUITY_PROTOCOL.md) / [CONTINUITY_ACCEPTANCE_TEST.md](CONTINUITY_ACCEPTANCE_TEST.md) | Approved 02.12.2026; active STATE files are maintained by each role in its delegated path |
| RES-007 | Milestone archive protocol and manifest template | [MILESTONE_ARCHIVE_PROTOCOL.md](MILESTONE_ARCHIVE_PROTOCOL.md) / [manifest template](templates/MILESTONE_ARCHIVE_MANIFEST_TEMPLATE.md) | DEC-011 approved 02.12.2026; role-owned uploads, integrity checks and coordinator registration; first operational use pending |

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
