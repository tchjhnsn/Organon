import Organon.Ontology

/-!
# Identity across transformation

A persistence criterion is an explicit premise, not something derived merely
from a transition. Equivalence is a modeling choice, not a metaphysical result.
-/

namespace Organon.Identity

universe u

structure PersistenceCriterion (Observation : Type u) where
  same : Observation → Observation → Prop
  reflexive : ∀ x, same x x
  symmetric : ∀ x y, same x y → same y x
  transitive : ∀ x y z, same x y → same y z → same x z

def strictIdentity (Observation : Type u) : PersistenceCriterion Observation where
  same := Eq
  reflexive := by intro x; rfl
  symmetric := by intro x y h; exact h.symm
  transitive := by intro x y z hxy hyz; exact hxy.trans hyz

theorem persistence_refl {Observation : Type u}
    (criterion : PersistenceCriterion Observation) (x : Observation) :
    criterion.same x x :=
  criterion.reflexive x

def transitionPreserves {Observation : Type u}
    (criterion : PersistenceCriterion Observation)
    (transition : Observation → Observation → Prop) : Prop :=
  ∀ x y, transition x y → criterion.same x y

theorem identity_across_transition {Observation : Type u}
    (criterion : PersistenceCriterion Observation)
    (transition : Observation → Observation → Prop)
    (h : transitionPreserves criterion transition)
    (before after : Observation) (step : transition before after) :
    criterion.same before after :=
  h before after step

end Organon.Identity
