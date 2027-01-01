import Organon.ValidatedBallot

/-!
# Decision invariants

Formal guarantees about the existing validated binary ballot procedure.
These guarantees are relative to the supplied eligibility registry and
timestamp, not a claim about real-world identity authentication.
-/

namespace Organon.BallotInvariants

open Organon.ValidatedBallot

universe u v

/-- A valid election has no duplicate voter IDs. -/
theorem valid_has_unique_voters
    {Voter Time : Type} [DecidableEq Voter] [DecidableEq Time]
    (e : Election Voter Time) (h : valid e = true) :
    (e.ballots.map Ballot.voter).Nodup := by
  simp only [valid, Bool.and_eq_true] at h
  simpa only [decide_eq_true_eq] using h.2

/-- Acceptance of a strict majority implies structural validity. -/
theorem accepted_majority_has_unique_voters
    {Voter Time : Type} [DecidableEq Voter] [DecidableEq Time]
    (minimum : Nat) (e : Election Voter Time)
    (h : majorityAccepted minimum e = true) :
    (e.ballots.map Ballot.voter).Nodup := by
  exact valid_has_unique_voters e (majority_requires_validity minimum e h)

/-- An election with duplicate voters cannot pass the majority procedure. -/
theorem duplicate_voters_cannot_pass
    {Voter Time : Type} [DecidableEq Voter] [DecidableEq Time]
    (minimum : Nat) (e : Election Voter Time)
    (h : ¬ (e.ballots.map Ballot.voter).Nodup) :
    majorityAccepted minimum e = false := by
  cases hpass : majorityAccepted minimum e with
  | false => rfl
  | true =>
    have unique := accepted_majority_has_unique_voters minimum e hpass
    exact False.elim (h unique)

/-- Strict majority cannot hold simultaneously in both directions. -/
theorem opposing_strict_majorities_impossible
    (support oppose : Nat) :
    ¬ (support > oppose ∧ oppose > support) := by
  intro h
  exact Nat.lt_asymm h.1 h.2

/-- A tally can never simultaneously favor both sides by strict majority. -/
theorem no_opposing_majority_for_one_tally
    {Voter Time : Type}
    (e : Election Voter Time) :
    ¬ (supporters e > opponents e ∧ opponents e > supporters e) :=
  opposing_strict_majorities_impossible (supporters e) (opponents e)

/-- An invalid election is rejected, irrespective of vote totals. -/
theorem invalid_cannot_pass
    {Voter Time : Type} [DecidableEq Voter] [DecidableEq Time]
    (minimum : Nat) (e : Election Voter Time)
    (h : valid e = false) :
    majorityAccepted minimum e = false := by
  simp [majorityAccepted, h]

end Organon.BallotInvariants
