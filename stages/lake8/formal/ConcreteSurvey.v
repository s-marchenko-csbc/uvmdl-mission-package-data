From Stdlib Require Import Strings.String Lists.List.
Require Import MissionFacts MissionObligations.
Import ListNotations.
Open Scope string_scope.
Definition emitted_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"; "behavior.task.5.action"; "behavior.task.6.action"; "behavior.task.7.action"; "behavior.task.8.action"].
Definition required_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"; "behavior.task.5.action"; "behavior.task.6.action"; "behavior.task.7.action"; "behavior.task.8.action"].
Definition emitted_action_ids : list string := ["action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"; "action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"].
Definition required_action_ids : list string := ["action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"; "action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"].
Definition exact_subject_sha256 : string := "c6b4924b3c0cede0c45099e44c1f7d87d098373ae90a1807eeedec408c3418b3".
Theorem task_identity_contract : emitted_task_ids = required_task_ids.
Proof. reflexivity. Qed.
Theorem source_action_contract : emitted_action_ids = required_action_ids.
Proof. reflexivity. Qed.
Theorem subject_binding : exact_subject_sha256 = "c6b4924b3c0cede0c45099e44c1f7d87d098373ae90a1807eeedec408c3418b3".
Proof. reflexivity. Qed.
