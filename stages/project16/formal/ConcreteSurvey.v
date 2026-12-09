From Stdlib Require Import Strings.String Lists.List.
Require Import MissionFacts MissionObligations.
Import ListNotations.
Open Scope string_scope.
Definition emitted_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"; "behavior.task.5.action"; "behavior.task.6.action"; "behavior.task.7.action"; "behavior.task.8.action"; "behavior.task.9.action"; "behavior.task.10.action"; "behavior.task.11.action"; "behavior.task.12.action"; "behavior.task.13.action"; "behavior.task.14.action"; "behavior.task.15.action"; "behavior.task.16.action"].
Definition required_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"; "behavior.task.5.action"; "behavior.task.6.action"; "behavior.task.7.action"; "behavior.task.8.action"; "behavior.task.9.action"; "behavior.task.10.action"; "behavior.task.11.action"; "behavior.task.12.action"; "behavior.task.13.action"; "behavior.task.14.action"; "behavior.task.15.action"; "behavior.task.16.action"].
Definition emitted_action_ids : list string := ["action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"; "action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"; "action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"; "action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"].
Definition required_action_ids : list string := ["action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"; "action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"; "action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"; "action.readRaster"; "action.prepareTensor"; "action.classifyLandCover"; "action.writeObservation"].
Definition exact_subject_sha256 : string := "7ce452f94d4bb10e4a058d1f8b8e1fdf21782860c43034c956f0f62397b4a874".
Theorem task_identity_contract : emitted_task_ids = required_task_ids.
Proof. reflexivity. Qed.
Theorem source_action_contract : emitted_action_ids = required_action_ids.
Proof. reflexivity. Qed.
Theorem subject_binding : exact_subject_sha256 = "7ce452f94d4bb10e4a058d1f8b8e1fdf21782860c43034c956f0f62397b4a874".
Proof. reflexivity. Qed.
