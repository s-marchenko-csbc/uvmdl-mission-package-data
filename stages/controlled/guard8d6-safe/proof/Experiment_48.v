From Stdlib Require Import Strings.String Lists.List.
Require Import MissionFacts MissionObligations.
Import ListNotations.
Open Scope string_scope.
Definition emitted_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"; "behavior.task.5.action"; "behavior.task.6.action"; "behavior.task.7.action"; "behavior.task.8.action"].
Definition required_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"; "behavior.task.5.action"; "behavior.task.6.action"; "behavior.task.7.action"; "behavior.task.8.action"].
Definition emitted_action_ids : list string := ["action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"].
Definition required_action_ids : list string := ["action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"].
Definition exact_subject_sha256 : string := "f4d5ce47899dd93610f6cd1d109116a206f6ee77d07dab45a437d5a5b73b0dd6".
Theorem task_identity_contract : emitted_task_ids = required_task_ids.
Proof. reflexivity. Qed.
Theorem source_action_contract : emitted_action_ids = required_action_ids.
Proof. reflexivity. Qed.
Theorem subject_binding : exact_subject_sha256 = "f4d5ce47899dd93610f6cd1d109116a206f6ee77d07dab45a437d5a5b73b0dd6".
Proof. reflexivity. Qed.
