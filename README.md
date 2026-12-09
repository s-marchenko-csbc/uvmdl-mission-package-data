# Supplementary Data S1

**Automated Assembly and Delivery of Executable Mission Packages from Visual Hierarchical Specifications**

This deposit contains the experimental records for Sections 3.1–3.4 of the article. Release decisions can be recalculated from the individual checks, the timed counterexamples can be examined alongside the corresponding host executions, and the reported class scores can be compared with the reference scores for the same raster windows.

## Contents

| Directory | Contents and use |
| --- | --- |
| [release](release/) | Individual checks for 56 configurations assembled three times, counts by intervention, build repeatability, delivered-file comparisons, adapter correspondences, source-to-request links and campaign totals. [Subject-field comparisons](release/subject_field_comparison.csv) identify the fields that distinguish each donor from its recipient when a passing formal record is exchanged. |
| [scaling](scaling/) | Sizes of controlled artifacts, individual generation and execution times, uncached formal checks, fresh-process repeatability, Windows–WSL comparisons and measurement-host specifications. |
| [stages](stages/) | Source, authoring, canonical and executable representations, configuration and requirement records, manifests and formal evidence. The [file index](stages/file_index.csv) gives archived sizes and digests. The [task lineage table](stages/task_lineage.csv) follows individual tasks through the four offline configurations. |
| [timing](timing/) | Action and response times, terminal outcomes and the positional comparison. The [first-fault table](timing/first_fault_comparison.csv) pairs 18 UPPAAL fault instants with the native, Node.js WebAssembly and browser WebAssembly observations. The [model index](timing/model_records.csv) identifies the formal inputs and recorded verifier output for each pair. |
| [offline](offline/) | Build and payload sizes, handler receipts, observations, class scores and class ordering, formal and numerical checks, negative controls, reference runs, recorded outputs by build, protocol, model identifier and scene data. |

The [file catalogue](FILES.csv) lists every data file by its exact relative path, byte count and section of the article. The [data dictionary](DATA_DICTIONARY.md) defines the table fields, units and identifiers. [SHA256SUMS.txt](SHA256SUMS.txt) gives the SHA-256 digest of every other file, including the catalogue, documentation and [.gitattributes](.gitattributes), which preserves the distributed bytes on checkout. To check a copy with GNU Coreutils, run `sha256sum -c SHA256SUMS.txt` from the root directory.

## Release decisions and intermediate files

For Table 2 and Fig. 5, select one repetition in [run_checks.csv](release/run_checks.csv). Each repetition contains 18 controls and 38 defective configurations. Counting rejections for the three release policies gives 18, 36 and 38, respectively, among the defective configurations. For the 12 record exchanges, group the [field comparisons](release/subject_field_comparison.csv) by case, repetition and tool. Each group contains the 11 values from the recipient and the donor identified by the passing record. Three fields differ in each group.

The six nominal controls under [stages/controlled](stages/controlled/) represent all six mission descriptions in the release experiment. Each includes the mission representations, commands, requirements, configuration-specific subject, three Rocq modules, a timed model, queries and tool results. In [seq8d1-safe](stages/controlled/seq8d1-safe/) the manifest comes from the delivery stage. In the other five directories, `manifest.json` comes from the candidate stage. The separate guarded source example in the parent directory is retained for reference.

For Table 3 and Fig. 6, use [controlled sizes](scaling/controlled_sizes.csv), [offline builds](offline/builds.csv), [payload sizes](offline/size_groups.csv) and the [individual depth-three timings](scaling/depth3_measurements.csv). The timings are elapsed milliseconds on the [measurement host](scaling/host.json). The times in the deadline experiment are mission-clock milliseconds.

## Formal verification and first-fault replay

The nominal verification records cover the six controlled configurations and four offline configurations. The controlled cases place `MissionFacts.v`, `MissionObligations.v` and the instance `Experiment_*.v` under `proof/`. The offline cases place the first two modules and `ConcreteSurvey.v` under `formal/`. These are the compilation orders used for the subject-specific checks. The controlled recursive-check reports record batch invocations and list the modules checked together. Each UPPAAL model is paired with its query file. For the nominal runs, the first three queries were satisfied and the fourth, which asks whether Fault is reachable, was false. The recorded tools were Rocq 9.0.1 and UPPAAL 5.0.0.

For each of the 18 late-response cases, [first_fault](timing/first_fault/) contains the model and four queries, the verification subject, the recorded verifyta report with its state and transition sequences, the original fault-state excerpt, recorded commands, replay summary and three host step logs. The controlled-case report copies use a relative query path in place of the workstation path in the four query headings. All verdicts, state sequences and clock values are retained. The [model index](timing/model_records.csv) records both the original and distributed report digests for each late-response case.

For example, open the [model](timing/first_fault/guard4d3-late/model.xml) and [queries](timing/first_fault/guard4d3-late/queries.q) for the four-task guarded case. The [verifier report](timing/first_fault/guard4d3-late/verifyta.json) records entry into `Mission.Fault` at `now=6`. Under the [recorded commands](timing/first_fault/guard4d3-late/commands.json), the first state with `finalStatus` equal to `failed` occurs at 6 ms in the [native](timing/first_fault/guard4d3-late/native.json), [Node.js WebAssembly](timing/first_fault/guard4d3-late/node-wasm.json) and [browser WebAssembly](timing/first_fault/guard4d3-late/browser-wasm.json) logs. For the separate eight-task boundary experiment in Fig. 7b, use [action responses](timing/action_responses.csv), [requests](timing/action_requests.csv) and [terminal outcomes](timing/terminal_outcomes.csv).

## Offline observations and reference scores

For the [four-task lake case](stages/lake4/), follow `task.1` from `mission/source.json` through `mission/authoring.json` and `mission/canonical.json` to the invocation in `mission/artifact.json`. The same invocation identifies the raster-read request in [action_receipts.csv](offline/action_receipts.csv). The four offline configurations have 12 recorded executions, 132 action receipts and 33 georeferenced observations. Comparing the 330 [paired class scores](offline/class_scores.csv) gives a maximum absolute difference of 0.000007152557373046875 for the eight distinct raster windows. The comparison measures numerical agreement with the CPU reference computation using identical inputs and pretrained weights.

[Model identity](offline/model_identity.json) records the upstream repository, exact revision and SHA-256 digest of the weights. The distributed raster is the [Lake Constance GeoTIFF](offline/scene/lake.tif), with [source-scene and transformation metadata](offline/scene/lake_metadata.json). Contains modified Copernicus Sentinel data (2024). For the project raster, the deposit provides [spatial metadata](offline/scene/project_metadata.json), window coordinates, reference digests and recorded outputs.

## Scope

The deposit supports inspection of the supplied formal instances and reanalysis of recorded executions. The release tables cover all 56 tested configurations. Intermediate files and nominal formal inputs cover the cases identified above. The repair campaign and the wider replay campaign are represented by their [recorded totals](release/campaign_totals.json). Generator and runtime sources, runnable packages, pretrained weights and the project raster pixels are outside the deposit. The original package manifests retain the identifiers and digests of those dependencies.
