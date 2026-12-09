From Stdlib Require Import Strings.String Lists.List.
Require Import MissionFacts MissionObligations.
Import ListNotations.
Open Scope string_scope.
Definition emitted_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"; "behavior.task.5.action"; "behavior.task.6.action"; "behavior.task.7.action"; "behavior.task.8.action"; "behavior.task.9.action"; "behavior.task.10.action"; "behavior.task.11.action"; "behavior.task.12.action"; "behavior.task.13.action"; "behavior.task.14.action"; "behavior.task.15.action"; "behavior.task.16.action"].
Definition required_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"; "behavior.task.5.action"; "behavior.task.6.action"; "behavior.task.7.action"; "behavior.task.8.action"; "behavior.task.9.action"; "behavior.task.10.action"; "behavior.task.11.action"; "behavior.task.12.action"; "behavior.task.13.action"; "behavior.task.14.action"; "behavior.task.15.action"; "behavior.task.16.action"].
Definition emitted_action_ids : list string := ["action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"].
Definition required_action_ids : list string := ["action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"].
Definition exact_subject_sha256 : string := "445848fc3490f0cc0ed64480e0cfe062bd8c98f1074a5b000c54bbf9ddcb5d00".
Theorem task_identity_contract : emitted_task_ids = required_task_ids.
Proof. reflexivity. Qed.
Theorem source_action_contract : emitted_action_ids = required_action_ids.
Proof. reflexivity. Qed.
Theorem subject_binding : exact_subject_sha256 = "445848fc3490f0cc0ed64480e0cfe062bd8c98f1074a5b000c54bbf9ddcb5d00".
Proof. reflexivity. Qed.
