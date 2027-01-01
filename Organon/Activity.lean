import Organon.Coordination

/-!
# Activities, time, outcomes, and mechanisms

This is a minimal signature for candidate causal explanations of coordinated
activity. Its relations are uninterpreted until an empirical or metaphysical
theory provides constraints and observations.
-/

namespace Organon.Activity

universe u v w

/-- A time-indexed explanatory signature. Activities are distinct from agents. -/
structure ActivityModel (Agent : Type u) (Activity : Type v) (Time : Type w) where
  performs : Agent → Activity → Prop
  activeAt : Activity → Time → Prop
  precedes : Time → Time → Prop
  compatible : Activity → Activity → Prop
  interdependent : Activity → Activity → Prop
  coordinated : Activity → Activity → Prop
  contributesTo : Activity → Activity → Prop
  communicatesAbout : Agent → Agent → Activity → Prop

/-- A candidate minimal constraint: coordinated activities must at least be
    interdependent. It is a postulate, not a consequence of the signature. -/
def CoordinationNeedsInterdependence
    {Agent : Type u} {Activity : Type v} {Time : Type w}
    (m : ActivityModel Agent Activity Time) : Prop :=
  ∀ a b, m.coordinated a b → m.interdependent a b

theorem coordinated_interdependent_if_postulated
    {Agent : Type u} {Activity : Type v} {Time : Type w}
    (m : ActivityModel Agent Activity Time)
    (h : CoordinationNeedsInterdependence m)
    (a b : Activity) (c : m.coordinated a b) :
    m.interdependent a b :=
  h a b c

/-- Compatibility alone is not sufficient for coordination in an
    unconstrained signature. -/
def compatibleNotCoordinated : ActivityModel Unit Unit Unit where
  performs := fun _ _ => True
  activeAt := fun _ _ => True
  precedes := fun _ _ => False
  compatible := fun _ _ => True
  interdependent := fun _ _ => False
  coordinated := fun _ _ => False
  contributesTo := fun _ _ => False
  communicatesAbout := fun _ _ _ => False

theorem compatibility_does_not_entail_coordination :
    ¬ (∀ (m : ActivityModel Unit Unit Unit) (a b : Unit),
        m.compatible a b → m.coordinated a b) := by
  intro h
  have hc : compatibleNotCoordinated.coordinated () () :=
    h compatibleNotCoordinated () () (by trivial)
  exact hc

/-- A proposed causal explanation may require a common constraint or a
    mechanism, which should be represented in a later richer model. -/
def MutualTemporalOverlap
    {Agent : Type u} {Activity : Type v} {Time : Type w}
    (m : ActivityModel Agent Activity Time)
    (a b : Activity) : Prop :=
  ∃ t, m.activeAt a t ∧ m.activeAt b t

/-- Coordination need not entail simultaneous activity: a model can specify
    coordination between activities that do not overlap. -/
def sequentialCoordination : ActivityModel Unit Bool Bool where
  performs := fun _ _ => True
  activeAt := fun a t => a = t
  precedes := fun a b => a = false ∧ b = true
  compatible := fun _ _ => True
  interdependent := fun _ _ => True
  coordinated := fun _ _ => True
  contributesTo := fun _ _ => True
  communicatesAbout := fun _ _ _ => False

theorem sequential_coordination_without_overlap :
    sequentialCoordination.coordinated false true ∧
      ¬ MutualTemporalOverlap sequentialCoordination false true := by
  constructor
  · trivial
  · intro h
    rcases h with ⟨t, hfalse, htrue⟩
    change false = t at hfalse
    change true = t at htrue
    cases t <;> simp at *

end Organon.Activity
