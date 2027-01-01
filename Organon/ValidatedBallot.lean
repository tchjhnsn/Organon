import Organon.FiniteBallot

/-!
# Structured ballots and procedural validation

A finite list of voter IDs determines eligibility at a given decision time.
Validation rejects duplicate voters, ineligible voters and ballots cast at
the wrong time. Abstention is distinct from a yes/no vote.
-/

namespace Organon.ValidatedBallot

inductive Choice where
  | support
  | oppose
  | abstain
  deriving DecidableEq, Repr, BEq

structure Ballot (Voter Time : Type) where
  voter : Voter
  time : Time
  choice : Choice

structure Election (Voter Time : Type) where
  eligible : List Voter
  time : Time
  ballots : List (Ballot Voter Time)

def valid {Voter Time : Type} [DecidableEq Voter] [DecidableEq Time]
    (e : Election Voter Time) : Bool :=
  e.ballots.all (fun b => decide (b.voter ∈ e.eligible) && decide (b.time = e.time)) &&
    decide ((e.ballots.map Ballot.voter).Nodup)

def participating {Voter Time : Type} (e : Election Voter Time) : Nat :=
  (e.ballots.filter (fun b => b.choice != .abstain)).length

def supporters {Voter Time : Type} (e : Election Voter Time) : Nat :=
  (e.ballots.filter (fun b => b.choice == .support)).length

def opponents {Voter Time : Type} (e : Election Voter Time) : Nat :=
  (e.ballots.filter (fun b => b.choice == .oppose)).length

/-- Quorum counts all submitted ballots, including abstentions. -/
def quorum (minimum : Nat) {Voter Time : Type}
    (e : Election Voter Time) : Bool :=
  e.ballots.length > 0 && e.ballots.length >= minimum

/-- The strict majority threshold uses only non-abstaining ballots. -/
def majorityAccepted {Voter Time : Type}
    [DecidableEq Voter] [DecidableEq Time]
    (minimum : Nat) (e : Election Voter Time) : Bool :=
  valid e && quorum minimum e && supporters e > opponents e

/-- Unanimity among non-abstaining voters, requiring at least one support. -/
def unanimityAccepted {Voter Time : Type}
    [DecidableEq Voter] [DecidableEq Time]
    (minimum : Nat) (e : Election Voter Time) : Bool :=
  valid e && quorum minimum e &&
    supporters e > 0 && opponents e == 0

def sample : Election Nat Nat where
  eligible := [1, 2, 3, 4]
  time := 10
  ballots := [
    ⟨1, 10, .support⟩,
    ⟨2, 10, .oppose⟩,
    ⟨3, 10, .support⟩,
    ⟨4, 10, .abstain⟩
  ]

example : valid sample = true := by decide
example : participating sample = 3 := by decide
example : supporters sample = 2 := by decide
example : opponents sample = 1 := by decide
example : majorityAccepted 4 sample = true := by decide
example : unanimityAccepted 4 sample = false := by decide

def duplicate : Election Nat Nat where
  eligible := [1, 2]
  time := 10
  ballots := [⟨1, 10, .support⟩, ⟨1, 10, .support⟩]

example : valid duplicate = false := by decide
example : majorityAccepted 2 duplicate = false := by decide

def ineligible : Election Nat Nat where
  eligible := [1, 2]
  time := 10
  ballots := [⟨3, 10, .support⟩]

example : valid ineligible = false := by decide

def wrongTime : Election Nat Nat where
  eligible := [1]
  time := 10
  ballots := [⟨1, 11, .support⟩]

example : valid wrongTime = false := by decide

/-- Accepted majority implies the explicit validity predicate. -/
theorem majority_requires_validity
    {Voter Time : Type} [DecidableEq Voter] [DecidableEq Time]
    (minimum : Nat) (e : Election Voter Time)
    (h : majorityAccepted minimum e = true) :
    valid e = true := by
  simp only [majorityAccepted, Bool.and_eq_true] at h
  exact h.1.1

end Organon.ValidatedBallot
