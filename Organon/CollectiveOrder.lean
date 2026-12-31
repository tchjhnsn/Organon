import Organon.Identity

/-!
# Collective order — a minimal comparative language

Descriptive predicates for association, cooperation, coordination, governance,
and politics are *not* equated. The terms are uninterpreted and theory-relative.
These models do not decide whether nonhuman associations count as political.
-/

namespace Organon.CollectiveOrder

universe u

/-- Candidate classification of the same pair of participants along distinct
    dimensions. No field is asserted to entail another. -/
structure Pattern (Participant : Type u) where
  associated : Participant → Participant → Prop
  cooperates : Participant → Participant → Prop
  coordinates : Participant → Participant → Prop
  governed : Participant → Participant → Prop
  political : Participant → Participant → Prop

/-- A coordination pattern can be stipulated without political classification.
    This is a formal countermodel to a universal logical implication, not
    empirical evidence about a particular animal or society. -/
def coordinatedNonPolitical : Pattern Unit where
  associated := fun _ _ => True
  cooperates := fun _ _ => True
  coordinates := fun _ _ => True
  governed := fun _ _ => False
  political := fun _ _ => False

theorem coordination_not_logically_politics :
    ¬ (∀ (m : Pattern Unit) (a b : Unit),
        m.coordinates a b → m.political a b) := by
  intro h
  have hp : coordinatedNonPolitical.political () () :=
    h coordinatedNonPolitical () () (by trivial)
  exact hp

/-- A governance predicate need not entail a political predicate in the
    unconstrained signature. A richer theory may add such an axiom. -/
def governedNonPolitical : Pattern Unit where
  associated := fun _ _ => True
  cooperates := fun _ _ => True
  coordinates := fun _ _ => True
  governed := fun _ _ => True
  political := fun _ _ => False

theorem governance_not_logically_politics :
    ¬ (∀ (m : Pattern Unit) (a b : Unit),
        m.governed a b → m.political a b) := by
  intro h
  have hp : governedNonPolitical.political () () :=
    h governedNonPolitical () () (by trivial)
  exact hp

/-- A proposed political theory can impose its own extra bridge premise. -/
def PoliticsRequiresGovernance {Participant : Type u}
    (m : Pattern Participant) : Prop :=
  ∀ a b, m.political a b → m.governed a b

theorem political_is_governed_when_postulated
    {Participant : Type u} (m : Pattern Participant)
    (assumption : PoliticsRequiresGovernance m)
    (a b : Participant) (h : m.political a b) :
    m.governed a b :=
  assumption a b h

end Organon.CollectiveOrder
