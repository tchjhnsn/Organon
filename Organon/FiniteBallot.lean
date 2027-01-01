import Organon.GroupDecision

/-!
# Executable finite binary ballots

Each Bool is an eligible, participating ballot: true = support,
false = oppose. Abstentions and eligibility are modeled separately.
These procedures are operational definitions, not moral endorsements.
-/

namespace Organon.FiniteBallot

/-- Count votes for a binary proposal. -/
def supportCount : List Bool → Nat
  | [] => 0
  | true :: xs => supportCount xs + 1
  | false :: xs => supportCount xs

/-- Count votes against a binary proposal. -/
def opposeCount : List Bool → Nat
  | [] => 0
  | true :: xs => opposeCount xs
  | false :: xs => opposeCount xs + 1

/-- A positive quorum is required even if the caller supplies zero. -/
def hasQuorum (minimum : Nat) (votes : List Bool) : Bool :=
  votes.length > 0 && votes.length >= minimum

/-- All participating voters must support, with a nonempty quorum. -/
def unanimous (minimum : Nat) (votes : List Bool) : Bool :=
  hasQuorum minimum votes && opposeCount votes == 0

/-- Strict majority of participating votes, not of all eligible members. -/
def majority (minimum : Nat) (votes : List Bool) : Bool :=
  hasQuorum minimum votes && supportCount votes > opposeCount votes

/-- Ties are rejected by the strict majority rule. -/
theorem majority_tie_rejected (minimum : Nat) (votes : List Bool)
    (h : supportCount votes = opposeCount votes) :
    majority minimum votes = false := by
  simp [majority, h]

/-- Empty ballots cannot satisfy either procedure. -/
theorem empty_unanimity_rejected (minimum : Nat) :
    unanimous minimum [] = false := by
  simp [unanimous, hasQuorum]

theorem empty_majority_rejected (minimum : Nat) :
    majority minimum [] = false := by
  simp [majority, hasQuorum]

/-- A two-to-one ballot passes strict majority with quorum three. -/
example : majority 3 [true, false, true] = true := by decide

/-- The same ballot fails unanimity. -/
example : unanimous 3 [true, false, true] = false := by decide

/-- A two-to-one ballot fails when quorum is four. -/
example : majority 4 [true, false, true] = false := by decide

/-- A unanimous pair passes a quorum of two. -/
example : unanimous 2 [true, true] = true := by decide

/-- A one-to-one tie fails majority. -/
example : majority 2 [true, false] = false := by decide

end Organon.FiniteBallot
