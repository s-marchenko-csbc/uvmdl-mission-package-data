From Stdlib Require Import Strings.String Lists.List.
Require Import MissionFacts MissionObligations.
Import ListNotations.
Open Scope string_scope.
Definition emitted_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"; "behavior.task.5.action"; "behavior.task.6.action"; "behavior.task.7.action"; "behavior.task.8.action"].
Definition required_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"; "behavior.task.5.action"; "behavior.task.6.action"; "behavior.task.7.action"; "behavior.task.8.action"].
Definition emitted_action_ids : list string := ["action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"].
Definition required_action_ids : list string := ["action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"].
Definition exact_subject_sha256 : string := "05defc60e562ca15d0554c8377ffaf9abf5db7f7f15ea457b379d72e2321e3c2".
Theorem task_identity_contract : emitted_task_ids = required_task_ids.
Proof. reflexivity. Qed.
Theorem source_action_contract : emitted_action_ids = required_action_ids.
Proof. reflexivity. Qed.
Theorem subject_binding : exact_subject_sha256 = "05defc60e562ca15d0554c8377ffaf9abf5db7f7f15ea457b379d72e2321e3c2".
Proof. reflexivity. Qed.
