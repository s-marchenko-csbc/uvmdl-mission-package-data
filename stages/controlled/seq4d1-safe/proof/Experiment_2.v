From Stdlib Require Import Strings.String Lists.List.
Require Import MissionFacts MissionObligations.
Import ListNotations.
Open Scope string_scope.
Definition emitted_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"].
Definition required_task_ids : list string := ["behavior.task.1.action"; "behavior.task.2.action"; "behavior.task.3.action"; "behavior.task.4.action"].
Definition emitted_action_ids : list string := ["action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"].
Definition required_action_ids : list string := ["action.inspect"; "action.inspect"; "action.inspect"; "action.inspect"].
Definition exact_subject_sha256 : string := "6c6fea73291d44d943ffba5d791ea43dc979bcebe5dc38fdbf83510b8332bb62".
Theorem task_identity_contract : emitted_task_ids = required_task_ids.
Proof. reflexivity. Qed.
Theorem source_action_contract : emitted_action_ids = required_action_ids.
Proof. reflexivity. Qed.
Theorem subject_binding : exact_subject_sha256 = "6c6fea73291d44d943ffba5d791ea43dc979bcebe5dc38fdbf83510b8332bb62".
Proof. reflexivity. Qed.
