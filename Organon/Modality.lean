import Organon.Foundation

/-!
# State-relative possibility and necessity

A minimal transition-system semantics. No claim that physical, epistemic,
metaphysical and practical possibility share one accessibility relation.
-/

namespace Organon.Modality

universe u

/-- Zero or more permitted state transitions. -/
inductive Reachable {State : Type u} (step : State → State → Prop) :
    State → State → Prop where
  | here (s : State) : Reachable step s s
  | next {a b c : State} :
      step a b → Reachable step b c → Reachable step a c

theorem reachable_refl {State : Type u}
    (step : State → State → Prop) (s : State) :
    Reachable step s s :=
  .here s

theorem reachable_trans {State : Type u}
    {step : State → State → Prop} {a b c : State}
    (hab : Reachable step a b) (hbc : Reachable step b c) :
    Reachable step a c := by
  induction hab with
  | here _ => exact hbc
  | next hstep _ ih => exact .next hstep (ih hbc)

/-- A proposition holds at some accessible state. -/
def Possible {State : Type u} (step : State → State → Prop)
    (goal : State → Prop) (initial : State) : Prop :=
  ∃ future, Reachable step initial future ∧ goal future

/-- A proposition holds at every accessible state. -/
def Necessary {State : Type u} (step : State → State → Prop)
    (goal : State → Prop) (initial : State) : Prop :=
  ∀ future, Reachable step initial future → goal future

theorem actual_implies_possible {State : Type u}
    (step : State → State → Prop) (goal : State → Prop)
    (s : State) (h : goal s) : Possible step goal s :=
  ⟨s, .here s, h⟩

theorem necessary_implies_actual {State : Type u}
    (step : State → State → Prop) (goal : State → Prop)
    (s : State) (h : Necessary step goal s) : goal s :=
  h s (.here s)

/-- Restricting transitions cannot introduce newly reachable states. -/
theorem reachable_mono {State : Type u}
    {restricted general : State → State → Prop}
    (subset : ∀ a b, restricted a b → general a b)
    {a b : State} (h : Reachable restricted a b) :
    Reachable general a b := by
  induction h with
  | here s => exact .here s
  | next hstep _ ih => exact .next (subset _ _ hstep) ih

theorem restricted_possible_implies_general_possible {State : Type u}
    {restricted general : State → State → Prop}
    (subset : ∀ a b, restricted a b → general a b)
    (goal : State → Prop) (s : State)
    (h : Possible restricted goal s) : Possible general goal s := by
  obtain ⟨future, reachable, holds⟩ := h
  exact ⟨future, reachable_mono subset reachable, holds⟩

theorem general_necessary_implies_restricted_necessary {State : Type u}
    {restricted general : State → State → Prop}
    (subset : ∀ a b, restricted a b → general a b)
    (goal : State → Prop) (s : State)
    (h : Necessary general goal s) : Necessary restricted goal s := by
  intro future reachable
  exact h future (reachable_mono subset reachable)

/-- Possibility of a goal need not mean it already holds. -/
theorem possible_does_not_entail_actual :
    ¬ (∀ (step : Bool → Bool → Prop) (goal : Bool → Prop) (s : Bool),
        Possible step goal s → goal s) := by
  intro h
  let step : Bool → Bool → Prop := fun _ _ => True
  let goal : Bool → Prop := fun b => b = true
  have hp : Possible step goal false :=
    ⟨true, .next trivial (.here true), rfl⟩
  have impossible : goal false := h step goal false hp
  exact Bool.false_ne_true impossible

end Organon.Modality
