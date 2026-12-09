# Data dictionary

CSV files use UTF-8, commas as field separators and a decimal point. Empty fields indicate an inapplicable or unrecorded value. Boolean values may be written true/false or True/False. All digests labelled SHA-256 use hexadecimal encoding and are case-insensitive. Read identifiers and digests as text when importing into a spreadsheet. Directory and file names in original manifests are relative to the original mission package.

## Controlled release and compatibility

**release/run_checks.csv** has one row per case and repetition (0–2). expected_valid identifies the intended control condition. published is the observed release decision. tool_error records a tool failure. native_node_equal and native_browser_equal report agreement of the native output with the Node.js WebAssembly and browser outputs. G0, G1 and G2 are decisions derived from the archived checks under the three policies in Section 3.1. G2 agrees with published in every row. All check columns use true for a pass.

| Check | Interpretation |
| --- | --- |
| STRUCTURAL | The candidate passes the structural check. |
| ROCQ_LOCAL, UPPAAL_LOCAL | The respective local formal check passes. |
| ROCQ_SUBJECT, UPPAAL_SUBJECT | The proof or timed-model record belongs to the required verification subject. |
| SUBJECT | The configuration passes the general subject-identity check. |
| BINARY_QUALIFIED | The runtime binaries meet the qualification check. |
| SOURCE_REFINEMENT, ARTIFACT_REFINEMENT | Regeneration is consistent across source-to-graph and graph-to-IR steps, respectively. |
| RUNTIME_EQUAL, BROWSER_ACTUAL | The runtime equality and browser-execution checks pass, respectively. |
| REQUIREMENT_CONFORMANCE | The observed execution satisfies the independently prescribed scenario. |

G0 requires structural validity, both local formal checks and native/Node output agreement. G1 also requires subject identity, evidence binding for both formal tools, qualified binaries and both regeneration checks. G2 adds the independent scenario and browser execution with output agreement. In Fig. 5 the evidence-binding column combines the two tool-specific subject checks. A cross represents failure of at least one constituent check in every configuration of the class.

**release/by_intervention.csv** counts distinct cases by variant. G0_rejected, G1_rejected and G2_rejected count rejections. EARLY, SAFE and UPPER are the three control schedules. SOURCE_ACTION, CANONICAL_ACTION and ARTIFACT_ACTION substitute an action at the source, canonical graph or executable IR stage. LATE delays a response. STALE_ROCQ and STALE_UPPAAL exchange passing records between different verification subjects. SOURCE_BRANCH changes a guarded route so that a mandatory task is skipped.

**release/trace_links.csv** records the case, source task, authoring behavior, canonical occurrence, invocation, IR action declaration, recorded request and request time on the mission clock (time_ms). The rows are from the first assembly of the 18 controls. **release/build_repeatability.csv** gives the number of distinct digests per role across three assemblies of each controlled case. A value of 1 indicates identical bytes for that role. **release/delivered_file_comparison.csv** gives total_files, stable_files and any differing file names across three assemblies of each released control.

**release/adapter_comparison.csv** contains one link per row across five authoring examples. source and canonical are locations in model documents. entity and kind identify the linked element. related and sameContent record the comparison flags. sourceFileSha256 identifies the input file, and recordV02 and recordV03 are the respective record digests. The field-value comparison and the digest of the serialized record measure different properties.

**release/campaign_totals.json** contains integer counts and flags from four campaign summaries. composition distinguishes supported cases, measured slots and profile-limit cases. repairs counts paired repairs and subsequent readbacks. linux counts cross-platform pairs and comparisons. replay records the number of cases and host executions. These totals have their own denominators. They should not be added to the 56 configurations in Table 2.

## Scaling, sizes and timing

**scaling/controlled_sizes.csv** reports bytes per controlled case. source, authoring, canonical and artifact are the four mission representations. rocq, uppaal and native_trace are the formal artifacts and recorded native trace. executables counts bytes for both binaries. package is the complete unpacked byte count, and files is a file count. The listed roles are selected components of the package.

**scaling/depth3_measurements.csv** measures three description families at 4, 16, 64 and 128 tasks. repetition identifies each of five fresh processes. generation_ms covers generation through executable IR, and wasm_host_ms is elapsed Node.js WebAssembly execution time. **scaling/uncached_formal_checks.csv** reports three uncached checks per size for the depth-three sequence. The Ms columns preserve the recorded elapsed milliseconds for Rocq, the binding compilation, the recursive checker, UPPAAL and the complete verification. Substage timings overlap with the corresponding tool total. query_1 to query_4 preserve the original query order. The fourth query asks whether Fault is reachable; a negative answer is expected on a safe sequence.

**scaling/fresh_process_repeatability.csv** counts distinct digests for each mission representation, command stream, requirement set and host output over five fresh processes per supported case. **scaling/windows_wsl.csv** gives the artifact–input pair key, repetition, process exit code, output-equality flag, run status and elapsed durationMs for each platform comparison. **scaling/host.json** records the processor, operating system, memory and Node.js version of the measurement host. These are descriptive timings from a nonexclusive workstation.

**timing/action_responses.csv** projects response records onto occurrence, outcome and mission time. **timing/action_requests.csv** records when each action was requested. **timing/terminal_outcomes.csv** records termination and first fault where applicable. An empty first_fault_ms indicates completion without a fault. **timing/positional_comparison.csv** gives the scenario ID, zero-based position of the timed task, task count, expected and observed logical times (ms) for the late-response cases. The expected and observed columns refer to fault instants in these cases.

**timing/first_fault_comparison.csv** lists one row for each distinct input pair in the late-response replay. The input digests identify the pair and the four time columns contain the UPPAAL, native, Node.js WebAssembly and browser WebAssembly first-fault instants in mission-clock milliseconds. Each directory under timing/first_fault/ contains the archived witness excerpt, input commands, observation and three host step logs, as well as model.xml, queries.q, subject.json and verifyta.json for the corresponding case. Input pairs shared by the original and positional campaigns occur only once in this comparison.

## Intermediate assembly files

The four offline configurations in stages/ are accompanied by six controlled nominal configurations under stages/controlled/. lake4, lake8 and lake16 use the same input scene with one, two and four windows. project16 uses a different scene with four overlapping windows. Each window requires four task invocations. The indexed files under each configuration retain their original bytes. stages/file_index.csv lists the corresponding case, path, byte length and SHA-256 digest. stages/task_lineage.csv links each source task to its authoring behavior, canonical occurrence, invocation in the generated IR, runtime identifier and number of builds in which a matching receipt was found.

| Original package path | Role |
| --- | --- |
| mission/source.json | Authored UV-MDL mission specification, including the task graph and transitions |
| mission/authoring.json | Expanded authoring model, including task behaviors and declared actions |
| mission/canonical.json | Canonical execution graph with task occurrences and action invocations |
| mission/artifact.json | Generated executable IR, including the source map and invocation identifiers |
| mission/actions.json | Binding of each source task to an invocation, a named action and a window |
| mission/profile.json, mission/profile-closure.json | Declared runtime profile and recorded result of dependency resolution |
| config.json | Package-level configuration identifying the selected data, model and mission parameters |
| formal/requirements.json | Required task and action sequences for the offline case |
| formal/reference-schedule.json | Reference schedule used for the timed model and its finite horizon |
| formal/subject.json | Identities and digests to which the formal records apply |
| formal/MissionFacts.v, formal/MissionObligations.v, formal/ConcreteSurvey.v | Generated Rocq facts, proof obligations and subject-specific task/action correspondence |
| formal/mission.xml, formal/properties.q | UPPAAL model for the reference schedule and the associated four timed queries |
| formal/rocq.json, formal/uppaal.json | Original tool invocation records, tool digests, check results and output for the offline configurations |
| mission-package.manifest.json | Descriptors, roles, sizes and hashes identifying the delivered payload |

stages/controlled/guard4d3-safe.source.json is an additional original source example from the controlled corpus. The separate stages/controlled/seq8d1-safe/ directory retains the corresponding original package paths for the nominal eight-task control. Its Rocq specialization is proof/Experiment_11.v and its UPPAAL inputs are formal/model.xml and formal/queries.q. Its evidence/uppaal_public.json is a path-redacted copy and is excluded from the index of original bytes. SHA256SUMS.txt covers the published copy. The role-size and trace tables for the controlled corpus are under scaling/ and release/. In stages/file_index.csv the case value controlled/seq8d1-safe refers to this control.

## Offline execution

**offline/builds.csv** contains one row per case and build (1–3). actions and observations are counts. status and native_replay give the terminal outcome and the native comparison. envelopes counts the compared interpreter responses. elapsed_ms is elapsed run time. files, ir_bytes, unpacked_bytes and zip_bytes describe the original package. The final three columns identify the original ZIP, its closure and its manifest. **offline/size_groups.csv** partitions the unpacked byte count for each build.

**offline/action_receipts.csv** has one row per completed request. The join key is case, build and invocation. source_task, action and occurrence retain the recorded identifiers. result_sha256 and result_bytes identify the returned content. handler_ms and elapsed_ms retain the recorded duration of the handler call and elapsed time, respectively. Window numbering in this CSV and in the observation and score tables starts at 1. The original mission/actions.json uses a zero-based window index.

**offline/observations.csv** has one row per observed window per run. Pixel coordinates x and y are the column and row of the upper-left pixel, measured from zero. width and height are in pixels. xmin_m, ymin_m, xmax_m and ymax_m are projected bounds in metres in the indicated CRS. class_index is zero-based. label and reference_label are the two top-ranked classes. max_abs_logit_difference is the largest absolute difference across the ten output scores in the row's window. The remaining fields identify the reference pixels, normalized tensor and original observation record by SHA-256.

**offline/class_scores.csv** contains paired dimensionless scores per case, build, window and class_index. offline/classes.csv gives their ordering. **offline/reference/** contains the original CPU reference records, including preprocessing digests and ten scores per window, for each configuration. **offline/recorded/** contains the original georeferenced observations and native/WebAssembly result sequences for every build. They can be compared as JSON and the observation files can be hashed directly.

**offline/independent_run_checks.csv** preserves the separately recorded run summaries by original package identifier, including counts and maximum score discrepancy. Those summaries do not carry build numbers. **offline/formal_checks.csv** records the verified subject digest, Rocq exit codes and the outcome of each UPPAAL query. A false value for FAULT_REACHABLE records a negative answer to that query. **offline/negative_controls.csv** gives the intervention, manifest refresh flag, exit code, diagnostic category, terminal completion flag and observation count for each of five changes.

**offline/protocol.json** describes the number of repetitions, window selection, environment comparison and numerical tolerance. **offline/model_identity.json** identifies the model repository, pinned revision and weight digest used in the experiment. **offline/scene/** contains the Lake Constance GeoTIFF and spatial descriptions for both inputs. The original local path to the project input has been omitted from its metadata.


## Additional records

**release/subject_field_comparison.csv** has one row per field, substitution and assembly repetition. The case and tool identify the exchanged record. The donor case is matched by the subject SHA-256 carried in that record. The candidate and donor values are taken from their recorded subject descriptors. The eleven fields include the profile identifier as well as ten digests. The boolean column `different` compares the two values.

**timing/model_records.csv** maps the distinct first-fault cases to their recorded artifact, command stream, subject, model and query digests. The last two columns distinguish the SHA-256 of the archived verifier report from that of the distributed JSON copy in which the four absolute query paths are shortened. In the case directory, `verifyta.json` retains the recorded output including verification verdicts, transitions and clock readings. The short fault-state excerpt in `actual-verifier-witness.json` is a separate record from the replay campaign.

The five additional nominal directories under **stages/controlled/** contain candidate-stage manifests and the corresponding inputs, outputs and formal records. The package-relative paths and digests of byte-preserved records appear in **stages/file_index.csv**. The names of the generated Rocq instance modules vary by case. In every controlled case, the separately named `uppaal_public.json` is a path-shortened copy of the verifier report.

**FILES.csv** contains one row per data file. `path` is its path relative to the deposit root, `bytes` is the uncompressed byte count, and `article_section` identifies the corresponding experimental section. The two root Markdown files, Git attributes file, catalogue and checksum manifest are described in the README.
