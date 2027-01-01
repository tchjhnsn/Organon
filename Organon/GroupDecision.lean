import Organon.Governance

/-!
# Group membership and decision procedures

A small model separating member preferences, collective decision outcomes,
and their legitimacy. No voting rule is assumed to be normatively binding.
-/

namespace Organon.GroupDecision

universe u v w x

structure DecisionSystem
    (Group : Type u) (Member : Type v)
    (Option : Type w) (Time : Type x) where
  belongs : Member → Group → Prop
  eligible : Member → Group → Time → Prop
  supports : Member → Option → Time → Prop
  selected : Group → Option → Time → Prop
  recognized : Group → Option → Time → Prop
  legitimate : Group → Option → Time → Prop

/-- A candidate eligibility constraint for recorded member participation.
This is a model policy, not a necessary property of groups. -/
def EligibilityRequiresMembership
    {G : Type u} {M : Type v} {O : Type w} {T : Type x}
    (s : DecisionSystem G M O T) : Prop :=
  ∀ m g t, s.eligible m g t → s.belongs m g

theorem eligibility_implies_membership_when_postulated
    {G : Type u} {M : Type v} {O : Type w} {T : Type x}
    (s : DecisionSystem G M O T)
    (rule : EligibilityRequiresMembership s)
    (m : M) (g : G) (t : T)
    (h : s.eligible m g t) : s.belongs m g :=
  rule m g t h

/-- A selected option need not be recognized by the group in a bare signature. -/
def selectedWithoutRecognition : DecisionSystem Unit Unit Unit Unit where
  belongs := fun _ _ => True
  eligible := fun _ _ _ => True
  supports := fun _ _ _ => True
  selected := fun _ _ _ => True
  recognized := fun _ _ _ => False
  legitimate := fun _ _ _ => False

theorem selection_does_not_entail_recognition :
    ¬ (∀ (s : DecisionSystem Unit Unit Unit Unit) (g o t : Unit),
        s.selected g o t → s.recognized g o t) := by
  intro h
  have hr : selectedWithoutRecognition.recognized () () () :=
    h selectedWithoutRecognition () () () (by trivial)
  exact hr

/-- Recognition is not itself a proof of normative legitimacy. -/
def recognizedWithoutLegitimacy : DecisionSystem Unit Unit Unit Unit where
  belongs := fun _ _ => True
  eligible := fun _ _ _ => True
  supports := fun _ _ _ => True
  selected := fun _ _ _ => True
  recognized := fun _ _ _ => True
  legitimate := fun _ _ _ => False

theorem recognition_does_not_entail_legitimacy :
    ¬ (∀ (s : DecisionSystem Unit Unit Unit Unit) (g o t : Unit),
        s.recognized g o t → s.legitimate g o t) := by
  intro h
  have hl : recognizedWithoutLegitimacy.legitimate () () () :=
    h recognizedWithoutLegitimacy () () () (by trivial)
  exact hl

/-- A candidate procedural fairness rule: a selected option has at least
one eligible supporter. This may be inappropriate for some procedures. -/
def SelectedHasEligibleSupport
    {G : Type u} {M : Type v} {O : Type w} {T : Type x}
    (s : DecisionSystem G M O T) : Prop :=
  ∀ g o t, s.selected g o t →
    ∃ m, s.eligible m g t ∧ s.supports m o t

theorem selection_has_support_when_assumed
    {G : Type u} {M : Type v} {O : Type w} {T : Type x}
    (s : DecisionSystem G M O T)
    (rule : SelectedHasEligibleSupport s)
    (g : G) (o : O) (t : T)
    (h : s.selected g o t) :
    ∃ m, s.eligible m g t ∧ s.supports m o t :=
  rule g o t h

end Organon.GroupDecision
