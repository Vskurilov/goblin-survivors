# QA-C8.1b-RH-A-003 — независимый follow-up S09.6 / TI1

08.12.2026 | Independent QA | P1 | Audit performed, overall verdict **BLOCKED** (RH-A OPEN). Предыдущий [RH-A-002](QA-C8.1b-RH-A-002.md) неизменён. ID 003 подтверждён: отсутствовал в каталоге и README, предложен в TASKS. Не новый Godot runtime.

## 1. BOOTSTRAP и scope

PROJECT_ENTRYPOINT v2.6: canonical blob dbd7072b5de1f9550061c514b816066a79478169; Project Files mirror 16579 B / SHA-256 fbedc4d3d994a33e5f0d1cf958acd8e63a1b40a14341bac1ab10375410c3f237 совпадает. Audit-start main 306868523cf7c17acdf97448df2e6ae520639a2a; publication parent 4ac8470b189284b672247cffaef359d01c081963: +1 commit, only plans/DEVELOPER_STATE.md (archive manifests; no changes to evidence/game). Game/base bbe494e7ba127b560aba87d233551e53f1ab78de; initial compare +296/-0, 32 documentation paths only. Candidate external, NOT INTEGRATED. Canonical PROJECT_RULES v1.9, ROLES v1.8, CONTINUITY_PROTOCOL v1.6, TASKS v3.16, RESOURCE_INDEX v3.2, DEV_LOG v1.22 index lines 1–49, QA_STATE, QA_RULES v1.0, TEST_PLAN, REGRESSION, QA README, RH-A-002, Developer STATE §§3,5,6 and applicable archive protocol v1.3 reviewed for task; not a new exhaustive audit of administrative documents. ADM-016 CLOSED/ACCEPTED; ADM-017 open, revised CT NOT RUN. Scope only archived evidence, isolated static patch replay and offline checks. No independent live Windows/Godot, PowerShell, C++ build or integration.

## 2. Integrity and provenance

All three archives fetched as exact bytes from canonical Drive IDs, not inferred from metadata.

| Resource | Drive ID | Bytes | SHA-256 |
|---|---|---:|---|
| RES-019 | [1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q](https://drive.google.com/file/d/1M8jWHFjTikAxh-nzA5qI6lfpgK0ZlU6Q/view) | 6630579 | 9cf1df66386938658519451923c24b686213f87da815f63c449de866b5a6b5c8 |
| RES-020 | [1rBTVfiY8zA04mzspHfCYcEVlGcGX88Lp](https://drive.google.com/file/d/1rBTVfiY8zA04mzspHfCYcEVlGcGX88Lp/view) | 5211789 | d73a11dc6511da0019df9039e8ab6c7407145836fa0a7422921162bcccc00282 |
| RES-021 | [1SHvkGHiVgrE9ZvixU3jVP3Zd84VgS4py](https://drive.google.com/file/d/1SHvkGHiVgrE9ZvixU3jVP3Zd84VgS4py/view) | 1188514 | 765acdd68eff17769d7bb2bfa6447b0c86e168274bbdfc9de263f5061cd1612b |

All outer exact sizes and hashes PASS; recursive 22 unique ZIP identities, CRC PASS, 1191/1191 internal checksum records (deduplicated by ZIP bytes), inventory coverage/path safety checked. Repeated nested originals matched by bytes; count not additive across duplicate containers. Reproduction scripts and machine-readable checks in §7. Checksums prove consistency, not authenticated authorship or live observation.

| Identity | SHA-256 unless Git blob specified |
|---|---|
| frozen Runner 02.4x, 5311468 B | 70da764df383bab8d3fcf15bb0c0856292df59470d6bc26733ac5fd521d53aaf |
| S07 verifier | 46bb897c9307827aa9e7e38ecf6077fb00a8219ded4a9b8a31f98cc3b8635b1b |
| candidate source | 39c019644b71b9a4b3d89894609fd815cfd4ee43696ad5184df7577052575403 |
| full patch, 56140 B | 13ee1baf92b068ad3cc9a675aa4414cce36f3a58fc8c980186cfed03914c0b90 |
| base stress source | a3affa09bf3c94b0b5f9c3b129a309104edbfca1335f9dfe4cd72e9dcc9dc306 |
| base/candidate Git blobs | bb498b066460372f720a61d1509d71d62459d6b9 / 47c138421395afbf80e6a900e076110a40e2bf89 |
| Debug DLL 435200 B | 983341df72370d9982f4071a0a59c26147fc5c8e5a4a057982ec4ee71169e45e |
| Release DLL 401920 B | 038884967a6c975d0195cc2ca51292a14d0c79e1411300aef9cb0acf39b478d2 |
| Godot editor EXE recorded | 9e6d7adfc840d96a0f5e009066c6515fe3456bf07be85c634ee8df06e396c9aa |
| TI1 overlay | 0b36cec7d94916237f08b72f5f630a90c09f75acf9bc8ccfef7ff66a8d01e0e2 |
| TI1 producer | 2ff08104f8f4f4c5e44169a3b3c7232a9201d406c86c2a42539525081da5d181 |
| TI1 launcher | 2eebc2f688331677a8df9e5ba6378c0b1d9541ee2c8858e2bdb24bc319fdc4c1 |
| TI1 auditor | 630307afb3a68f9c1faf5294614f5f71951eb404d8ba7ee42150501eabd306f4 |

Independent reverse/apply patch in temporary directory: byte-exact base/reference restoration, only scripts/debug/stress_test.gd changed. GitHub base stress bytes fetched/hashed and match reverse result; both base DLL binaries fetched/decoded/rehashed independently, Debug matches recorded runtime DLL. Release binary identity only, no candidate Release run. EXE hash recorded in evidence, actual EXE not independently obtained. 255-path source inventory records checked against each other, before/after equal; not an independent hash of every actual host checkout file. All 14 measured process records bound to PID/exit, unique nonces and isolated user/cache paths; candidate and overlay source identities match scope. No independent live process/host identity. TI1 is diagnostic overlay, not replacement for frozen Runner. No gameplay, DLL or resource edits by QA.

## 3. S09.6 — functional evidence vs strict comparator

Native and GDScript each: RAMP, 24 enemies, seed7, Historical pool, warm1/measure5, cap1, 60 TPS, profiling OFF. Archived Windows/Godot runs only. 42 process records: 40 exit0, 2 expected exit2, zero timeout.

| Phase/backend | Logical/physics ticks | Tick-frame samples | Draw gaps | Complete | Exit | Independent scoped verdict |
|---|---:|---:|---:|---:|---:|---|
| Positive Native | 300 | 300 | 0 | 1 | 0 | PASS |
| Positive GDScript | 300 | 300 | 0 | 1 | 0 | PASS |
| Negative Native | 300 | 287 | 3 | 0 | 2 | PASS expected rejection |
| Negative GDScript | 300 | 287 | 3 | 0 | 2 | PASS expected rejection |
| Restored Native | 300 | 300 | 0 | 1 | 0 | functional PASS |
| Restored GDScript | 300 | 300 | 0 | 1 | 0 | functional PASS |

Controlled mutation S096C-RENDER-LOOP-OFF-250MS-V1: diff SHA-256 24ff12d800bbdc3332649657b8565df1bfbf733b68b7e78960ec1241255818d8; mutated source e2c4f27a1ce0ad166deb72725e4ba316e892213c2910fa50e4a9652ab1a1305a. Applied/reversed independently on isolated source; changes actual RenderingServer.render_loop_enabled, not simulated CSV/status. Logs: off tick10, on tick25, durations 250482/250220 us (Native/GDScript). Both negative sidecars header-only, INVALID rows=0 and DRAW_COVERAGE_INCOMPLETE, fail-closed exit2. Restored source exactly approved candidate, mutation removed; fresh run identities, complete windows, no gaps. Positive/negative originals retained. All-frame budget UNVERIFIED_NO_ALL_FRAME_SIDECAR; trusted_identity=null.

Nested SHA-256 identities:
| Phase | Native | GDScript | Transfer |
|---|---|---|---|
| Positive | a5640dbf9e2227959b9094066e65c2fe238c1eda902cd8f8b8e457764a0b8b6f | e64438e6d2da8f914cfc84610182c8d94c96525ef6cff499051e7df66040818f | 081b27d7bc547886d2c511528fbb569431553e3d5f9a4ceac0bbe80546e6b931 |
| Negative | 6394364f61d029af3dc9ac13d1b3a77271bcb4cfefb97ce7af0f37dcb975aa1e | c4a81092462bf630404533e725389fb8ab59c27d18ecc5558d0239761607151e | 628fc1dddc423ec8ab2399c8c27619cd8f5c1a188c43a110bfc0ae845717bc24 |
| Restored | 0f2f548b955996e885b50b052c5f135cf57fd7ab3479e0e3e210eb9a4d305470 | a66217f43ec323c8c5035038d8c946be84efaa67446ab479c41600aaf29e6096 | 12ab4d3d37ca93ff6c5b07fbe75211b6a3224c7cd8cc98b7642e3e87823330f5 |

Restored outer transfer 3c62befdcc8d705d2b95f24c0bee67e52028540d356afbc88a5e56b042ea7bbd.

Driver variance: NVIDIA 32.0.16.1088 (positive/negative) → 32.0.16.2147 (restored). Independently compared stable attestation fields; only driver_info differs, workload argv equal per backend. Raw wrapper BLOCKED_OR_FAILED / ValueError: runtime environment differs / backends empty — preserved, not repaired or overridden. Developer disposition PASS_WITH_ENVIRONMENT_VARIANCE — separately preserved. Independent **PASS WITH RISKS for functional restoration evidence only**; strict same-environment comparison BLOCKED. Functional evidence sufficient for draw-gap detection and recovery; driver change prevents causal attribution solely to source restoration under strictly controlled environment, and invalidates matched performance comparison. No standalone restored rerun recommended: it cannot repair comparability of previous phases on old driver. If owner requires existing strict same-environment gate, minimal new positive/negative/restored triplet for both backends (six measured processes) on one driver, same approved patch/mutation, identical stable fields/workload, fresh nonce/paths, counts/exits above and strict wrapper PASS; no full C8.1b repetition. Any scope decision must be explicit, not QA waiver.

## 4. TI1 independent reconciliation

Run TI1-20261207-204409-86519fa5. Eight single-window RAMP runs: native/GDScript × profiling ON/OFF × telemetry capture ON/OFF; 1000 enemies, seed7, Historical pool, warm1/measure5 seconds, cap1, 60 TPS. Recorded Windows 11 build22631, Godot 4.6.3 Steam editor DEBUG, i5-9400F / RTX4060 Mobile D3D12, driver 32.0.16.2147, 1280×720, VSync OFF. 56 process records exit0, no timeout. Eight unique measured run nonces. trusted_identity=null.

Independent raw count reconciliation: 8×300=2400 tick-frame values. Capture-ON all-frame sidecars 826+780+6641+6416=14663; OFF raw all-frame absent, reported draw counts not substituted as samples. Profiling+capture ON Native 10×300+3×6416=22248; GDScript 8×300+3×780=4740; sum 26988; core/bridge N/A for GDScript, OFF counts zero and unavailable metric values blank. Per metric count, denominator, applicability, raw sample values, means, p99/max and reconciliation JSON checked; 52 metric rows including OFF/N/A. Independent calculations use rank floor((N−1)×p/100) for percentile, strict budget threshold us×60>1000000 / us×30>1000000. Tick samples match raw subset. No inferred zero latency for N/A. Accumulator readings are not call counts.

| Backend | Profiling | Capture | Tick mean/p99/max ms | Tick >60 Hz budget | All-frame mean/p99/max ms | All-frame >60 Hz budget | Raw profiling |
|---|---|---|---|---:|---|---:|---:|
| Native | OFF | OFF | 4.8619/10.091/10.980 | 0/300 | N/A | N/A | N/A |
| Native | OFF | ON | 4.8883/10.035/10.566 | 0/300 | 0.7529/4.959/10.566 | 0/6641 | 0 |
| Native | ON | OFF | 4.8511/9.860/10.513 | 0/300 | N/A | N/A | N/A |
| Native | ON | ON | 4.9296/9.937/10.782 | 0/300 | 0.7793/5.038/10.782 | 0/6416 | 22248 |
| GDScript | OFF | OFF | 15.3293/20.438/21.711 | 21/300 | N/A | N/A | N/A |
| GDScript | OFF | ON | 15.2264/20.416/21.029 | 27/300 | 6.0627/17.755/21.029 | 27/826 | 0 |
| GDScript | ON | OFF | 15.2046/20.595/20.833 | 27/300 | N/A | N/A | N/A |
| GDScript | ON | ON | 15.3828/20.428/21.830 | 47/300 | 6.4643/18.914/21.830 | 47/780 | 4740 |

All >33.33ms counts zero in available raw series. Capture-OFF reported draws 6872/6545 Native, 744/760 GDScript (not all-frame raw evidence). Means, P50/P95/P99/max, budgets, applicability and aggregate reconciliation independently checked; exact per-metric details in reproduction ZIP. Stock TI1 offline regression independently run: 23/23 PASS. Independent mutations on actual archived input copies, both profiling+capture ON backends: incorrect sample count, incorrect budget share, negative accumulator, wrong seed, wrong/duplicate tick index; 10/10 rejected; restored originals pass. Not new Godot negative runtime.

TI1 child evidence SHA-256, in profiling/capture order:
| Backend | OFF/OFF | OFF/ON | ON/OFF | ON/ON |
|---|---|---|---|---|
| Native | 72654fff04b272aaf505921abc7ff8be6d0c89c90e674350080a3f8008d29fc4 | 0be7a5bc335a40e32709f5e13abe93ffb19d7d2ebc76858cc00caf9b5aa30901 | 79813a17b4da0b33fb9d74e3c360d8f2cf75d8a53c08451b0d015c896fc73dea | 9b247b23763a584f12f4f12f025b91bf03cb32c9bd8a526014f5217692924235 |
| GDScript | 149286ed5c5c1f5e8900c96afa1272848857fa2565f4795cf7f80c49e6ba6094 | d4a0f6a39c098c9c945e063a7d7de94acd31177769a8658abda9e237a7ded163 | 5f671869ffe28941fa8805ba017ceaf4f8c048c162124d875d92ea64cb007304 | 0e94a5bb77c0928f0210061ef55679562faf7f308648d0e481b254d92c14c013 |

Independent PASS for targeted archive reconciliation and offline sensitivity; Developer PASS_TELEMETRY_INTEGRITY_TARGETED_ONLY supported, not broader Performance PASS. One repeat per configuration cannot establish stable overhead or 60 FPS. No external display-present time, independent timer calibration, trusted runtime identity, multi-window, different scenario, Release or natural-spawner certification.

## 5. Residual criteria and blockers

| Criterion | Independent disposition | Required action |
|---|---|---|
| S09.6 functional | PASS WITH RISKS; raw wrapper BLOCKED_OR_FAILED | explicit owner decision on functional sufficiency vs strict same-environment requirement; conditional targeted triplet above |
| R14 | PARTIAL in frozen 02.4x; TI1 targeted overlay PASS | approve producer-backed per-metric counts, denominators, applicability, window coverage contract in intended gate scope; targeted regression positive/negative/restored; multi-window and other modes only as required by approved scope; S08 trusted identity if Performance; or explicit defer with affected gate BLOCKED |
| R15 | PARTIAL, unchanged | versioned trace grammar and binary provenance/canonical bytes sufficient for claimed digest, or explicitly narrow independently verifiable trace layer and fail closed for unprovable claims; exact-reader/trace targeted tamper + restored; strict byte-exact comparator unchanged; or owner-approved defer with affected gate BLOCKED |
| S03/S04/S05/S08 | PARTIAL unchanged | live-edit negative/restored, Inspector/live user:// aliases/junctions/full producer scope, real disk-full/mid-write, fresh trusted runtime identity respectively; only test when applicable gate requires |
| R05 | Deferred RH-B, not fixed | separate approved producer contract / tick plan |
| Full strict cross-backend | FAIL_STRICT / DEBT-QA-003 OPEN | no weakening comparisons or substitution of known debt for PASS |
| Historical 02.4e Extended/Full | exact raw unavailable previously | owner approves explicit replacement by RES-023/fresh replay if required; not automatically equivalent |
| Performance | BLOCKED | R14/S08 and comparable approved scope; not TI1 |

No new blocking gameplay defect demonstrated; observed strict wrapper rejection is expected from differing attestation. Main RH-A gate remains BLOCKED because strict comparator and R14/R15 disposition unresolved. QA-C8.1b-FINAL PARTIAL/PENDING/BLOCKED, DEV-C8.1b OPEN/NOT ACCEPTED; no acceptance/integration, no gate removal. Keep prior 185/185 and S09.1–S09.5 results scoped; do not repeat broad QA, Endurance, Full without changed contract or specific missing criterion. DEC-013 and PERF-PRE-GAMEPLAY-001 remain.

## 6. Answers and recommendation

1. S09.6 sufficient for functional sensitivity/recovery only; strict same-environment result not satisfied.
2. Restored-only rerun not justified. If strict criterion retained, six-run targeted same-driver triplet; owner decides scope explicitly before action.
3. All requested TI1 counts/metrics, 8 single windows, overlay/identity records, 23 stock tests and 10 independent offline negative/restored checks confirmed in targeted scope.
4. R14/R15 require contractual resolution or explicit owner-approved defer with respective gate BLOCKED; TI1 does not close either in production. Preserve byte-exact strict comparisons.
5. Owner decides S09.6 strict vs functional scope, R14/R15 fix/defer, Performance placement, Release/natural-spawner, RH-B and historical evidence substitution as applicable. Coordinator registers this new report/evidence and Developer manifest handoff; acceptance only owner after gates, integration and required regression.

## 7. QA-owned archive manifest — REV-01

Proposed ARC-C8.1b-RH-A-003-QA-001 (not assigned in registry; checked for collision at publication parent). Owner independent QA. Milestone QA-C8.1b-RH-A-003; date 08.12.2026. One new unique QA reproduction ZIP, not Developer-owned evidence. Canonical manifest is this section in GitHub; no duplicate manifest upload.

| Name | Drive ID | Parent ID | MIME | Bytes | SHA-256 |
|---|---|---|---|---:|---|
| QA-C8.1b-RH-A-003-reproduction.zip | [1pF6VXYv6JRlhFyU1GWpHBwVftUHjEdDd](https://drive.google.com/file/d/1pF6VXYv6JRlhFyU1GWpHBwVftUHjEdDd/view) | 1zPmJN5fIhotya3ALGVcF9QSi8nmH2vBj | application/zip | 15742 | 075fb853f51968efa12b3d5e64de918e8e4eeeb5f7f63f994f7c1d1c42565088 |

Path 02_QA/Reports/C8.1b; verified parent chain to canonical Beardnhorde root; no duplicate named file before upload. Source/upload/readback SHA equal, CRC PASS, 11 entries / 10 inner sums PASS. Contains independent verification/reconciliation/identity scripts, machine-readable aggregate results, stock test output, patch replay and negative/restored checks; sanitized, no raw Developer ZIP duplication. To reproduce: extract QA ZIP, use Python 3 (assertions enabled, no -O), run run_audit.py with exact RES-019–021 inputs per included script interface; checks are offline/archival, not runtime. Original input identities above. Game/base bbe494e7ba127b560aba87d233551e53f1ab78de, initial audit HEAD 306868523cf7c17acdf97448df2e6ae520639a2a, publication parent 4ac8470b189284b672247cffaef359d01c081963; candidate/overlay hashes §2; external NOT INTEGRATED. No local owner checkout verification. Owner archive READY; **ARCHIVE PENDING** coordinator independent validation/registration, not ARCHIVE PASS. Developer manifests S09.6 REV-02 and TI1 REV-01 recorded in Developer STATE at publication parent; coordinator validation pending; RES-019–021 not reuploaded. RH-A-002 historical archive remains separate and unresolved.

## 8. Handoff

Independent QA report, QA_STATE and README index published together only under qa/. Commit/diff/blob readback to coordinator after actual publication (no self-referential future commit SHA). No changes to RH-A-002, Developer STATE, coordination, game files, criteria or archive registries by QA. Next: coordinator register and validate report/QA archive; owner decide residual gates. No broad repeat scheduled.
