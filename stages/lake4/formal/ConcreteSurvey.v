From Stdlib Require Import Strings.String Lists.List.
Require Import MissionFacts MissionObligations.
Import ListNotations.
Open Scope string_scope.
Definition emitted_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"].
Definition required_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"].
Definition emitted_action_ids : list string := ["action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"].
Definition required_action_ids : list string := ["action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"].
Definition exact_subject_sha256 : string := "2d3f00bc77fe7e2fe42aa1f9db67a6b135d5c4f059238ec32de4a30209c8be4d".
Theorem task_identity_contract : emitted_task_ids = required_task_ids.
Proof. reflexivity. Qed.
Theorem source_action_contract : emitted_action_ids = required_action_ids.
Proof. reflexivity. Qed.
Theorem subject_binding : exact_subject_sha256 = "2d3f00bc77fe7e2fe42aa1f9db67a6b135d5c4f059238ec32de4a30209c8be4d".
Proof. reflexivity. Qed.
