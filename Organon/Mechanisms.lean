import Organon.Activity

/-!
# Mechanisms, constraints, effects and outcomes

A theory-neutral explanatory vocabulary. Relations are not empirical facts until
interpreted and tested. Countermodels establish only non-entailments in this
unconstrained signature.
-/

namespace Organon.Mechanisms

universe u v w x y

structure Explanation
    (Activity : Type u) (Outcome : Type v)
    (Mechanism : Type w) (Constraint : Type x) (Time : Type y) where
  occursAt : Activity → Time → Prop
  produces : Activity → Outcome → Prop
  mediatedBy : Activity → Outcome → Mechanism → Prop
  constrainedBy : Activity → Constraint → Prop
  enables : Constraint → Activity → Prop
  inhibits : Constraint → Activity → Prop
  sharedOutcome : Activity → Activity → Outcome → Prop
  coordinates : Activity → Activity → Prop

/-- Explanatory mediation is stronger than mere observed co-occurrence only
when a theory separately imposes a soundness condition. -/
def MediationIsProductive
    {A : Type u} {O : Type v} {M : Type w}
    {C : Type x} {T : Type y}
    (e : Explanation A O M C T) : Prop :=
  ∀ a o m, e.mediatedBy a o m → e.produces a o

theorem mediation_implies_production_under_assumption
    {A : Type u} {O : Type v} {M : Type w}
    {C : Type x} {T : Type y}
    (e : Explanation A O M C T)
    (sound : MediationIsProductive e)
    (a : A) (o : O) (m : M)
    (h : e.mediatedBy a o m) : e.produces a o :=
  sound a o m h

/-- Two activities may produce the same outcome without being coordinated.
This is a logical countermodel, not an empirical classification. -/
def convergentWithoutCoordination :
    Explanation Unit Unit Unit Unit Unit where
  occursAt := fun _ _ => True
  produces := fun _ _ => True
  mediatedBy := fun _ _ _ => False
  constrainedBy := fun _ _ => False
  enables := fun _ _ => False
  inhibits := fun _ _ => False
  sharedOutcome := fun _ _ _ => True
  coordinates := fun _ _ => False

theorem shared_outcome_does_not_entail_coordination :
    ¬ (∀ (e : Explanation Unit Unit Unit Unit Unit) (a b o : Unit),
        e.sharedOutcome a b o → e.coordinates a b) := by
  intro h
  have impossible : convergentWithoutCoordination.coordinates () () :=
    h convergentWithoutCoordination () () () (by trivial)
  exact impossible

/-- A constraint may enable an activity without being an inhibitor; whether
the same constraint can do both depends on a more specific theory. -/
def enablingConstraint :
    Explanation Unit Unit Unit Unit Unit where
  occursAt := fun _ _ => True
  produces := fun _ _ => False
  mediatedBy := fun _ _ _ => False
  constrainedBy := fun _ _ => True
  enables := fun _ _ => True
  inhibits := fun _ _ => False
  sharedOutcome := fun _ _ _ => False
  coordinates := fun _ _ => False

theorem constraint_does_not_entail_inhibition :
    ¬ (∀ (e : Explanation Unit Unit Unit Unit Unit) (a : Unit) (c : Unit),
        e.constrainedBy a c → e.inhibits c a) := by
  intro h
  have impossible : enablingConstraint.inhibits () () :=
    h enablingConstraint () () (by trivial)
  exact impossible

/-- A theory may separately require that a shared outcome is witnessed by
both activities producing it. -/
def SharedOutcomeIsProduced
    {A : Type u} {O : Type v} {M : Type w}
    {C : Type x} {T : Type y}
    (e : Explanation A O M C T) : Prop :=
  ∀ a b o, e.sharedOutcome a b o →
    e.produces a o ∧ e.produces b o

theorem both_produce_shared_outcome_if_postulated
    {A : Type u} {O : Type v} {M : Type w}
    {C : Type x} {T : Type y}
    (e : Explanation A O M C T)
    (sound : SharedOutcomeIsProduced e)
    (a b : A) (o : O)
    (h : e.sharedOutcome a b o) :
    e.produces a o ∧ e.produces b o :=
  sound a b o h

end Organon.Mechanisms
