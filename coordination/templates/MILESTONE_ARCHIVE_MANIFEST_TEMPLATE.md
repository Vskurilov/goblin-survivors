# Milestone Archive Manifest

**Редакция:** ADM-017 D / 09.12.2026 (CO-25), MILESTONE_ARCHIVE_PROTOCOL §§6–12.
**Package ID:** ARC-<MILESTONE>-<ROLE>-NNN  
**Manifest revision:** <REV-NN, ссылка на предыдущую ревизию/superseded package при наличии>
**Milestone / Task ID:** <ID and name>  
**Role / owner:** <role>
**Creator / actual test executor / preservation owner / integrity reviewer:** <separate, provenance>  
**Checkpoint date:** <ISO 8601 with timezone>  
**Owner readiness:** READY / PARTIAL / BLOCKED / обоснование NO ARCHIVE ARTIFACTS  
**Coordinator validation:** PENDING / PASS / PARTIAL / BLOCKED
**Final archive status:** ARCHIVE PENDING / PASS / PARTIAL / BLOCKED / NO ARCHIVE ARTIFACTS (PASS или NO ARCHIVE ARTIFACTS подтверждает координатор после регистрации)
**Technical result / QA verdict / integration / leader acceptance:** <separate, links or N/A>

## 1. Source checkpoint

- Published game SHA: <full SHA or N/A with reason>
- Base SHA / exact candidate ID or SHA / local vs integrated: <separate; external version/source/patch/archive/DLL SHA-256 Debug/Release, no invented Git SHA>
- Administrative GitHub HEAD: <full SHA>
- Relevant GitHub commit / handoff / report / TASKS links:
- Runner revision / scenario / run ID / date: <if applicable>
- Environment: <OS, Godot/compiler/toolchain, build, backend, config, parameters, seed; or N/A>

## 2. Destination

- Google Drive folder path:
- Folder ID / URL / verified parent chain:
- Milestone subfolder created: YES / NO (only authorized category/parent; no extra 05_DESIGN subfolders)
- Existing package/resource reused: <ID and URL or NONE>

## 3. Archived files

| # | File name | Purpose / provenance / owner | MIME | Size bytes | Source SHA-256 | Drive file ID / URL | Parent / modified time | Uploaded SHA-256 | Verification method / result | CRC / internal SHA256SUMS / inventory (if applicable) |
|---|---|---|---|---:|---|---|---|---|---|---|
| 1 | ... | ... | ... | ... | ... | ... | ... | ... | ... | ... |

- Logical unique file IDs / count / total bytes:
- Reused IDs / bytes (not new uploads):
- Newly uploaded count / bytes:

## 4. Exclusions and deduplication

- Existing identical files reused:
- Files intentionally not uploaded because canonical in GitHub:
- Excluded temporary/cache files:
- Security sanitization performed (provenance, changes, distinct original/sanitized hashes; never publish unsafe original):
- Missing mandatory material / owner / reason / unblock condition:
- Secrets / personal data check: PASS / FAIL

## 5. Integrity and access checks

- Metadata readback: PASS / FAIL / NOT RUN
- Parent folder confirmed: PASS / FAIL / NOT RUN
- Size and MIME confirmed: PASS / FAIL / NOT RUN
- Uploaded SHA-256: PASS / FAIL / NOT RUN / N/A with reason; trusted Drive metadata SHA-256 match OR downloaded-bytes rehash (specify method, do not call metadata rehash)
- ZIP CRC all entries / internal SHA256SUMS / manifest inventory: exact archive SHA-256, result/evidence, N/A only with reason
- Link opened through connected account: PASS / FAIL / NOT RUN
- Access by next role / limitation / connector / exact error / owner / unblock condition:
- Sharing/ownership/retention/parent/permissions changed: NO (unless explicitly approved)
- Interrupted operations: verify actual IDs/parent/size/SHA-256 and Git commit/diff/blob/readback before retry; unknown — BLOCKED per §12.

## 6. Coordinator registration

- RESOURCE_INDEX entry / stable ID:
- Coordinator independent validation / method / evidence / readback date:
- Coordinator verdict: PASS / PARTIAL / BLOCKED / NO ARCHIVE ARTIFACTS
- TASKS / DEV_LOG links (before activation previous order; after activation action status / significant event when applicable, justify no change):
- GitHub registration commit / diff / blob / readback:
- Remaining action / owner:

## 7. Role handoff

- What is reproducible from this package:
- What is not included / known limitations:
- Next owner / exact next step / precondition / expected result:


Rules: N/A with reason; UNKNOWN/BLOCKED with exact limitation; no fabricated hashes for native Docs, names/size/MD5 not SHA-256 proof. READY is not ARCHIVE PASS. For confirmed NO ARCHIVE ARTIFACTS use a short owner explanation per §11, not a fake manifest/ZIP. Revision rules §7: same ARC for manifest-only revision with previous link; changed bytes new file ID; superseding technical package new ARC. Keep originals, no overwrite/delete, no duplicate upload. Archive PASS does not imply technical QA, CT, acceptance or full backup. Before ADM-017 activation preserve the existing reading/registration requirements; afterwards follow §6.
