namespace Organon

universe u

/-- Formal inhabitance of a domain; not proof of metaphysical existence. -/
def HasInhabitant (Domain : Type u) : Prop := Nonempty Domain

theorem inhabitance_from_witness {Domain : Type u}
    (witness : Domain) : HasInhabitant Domain := ⟨witness⟩

/-- A predicate over future states, relative to a supplied reachability relation. -/
def Potential {State : Type u}
    (reachable : State → State → Prop) (current : State) : State → Prop :=
  fun future => reachable current future

/-- The restricted relation permits no transitions outside the original. -/
def Restricts {State : Type u}
    (original restricted : State → State → Prop) : Prop :=
  ∀ a b, restricted a b → original a b

theorem restriction_reduces_potential
    {State : Type u}
    (original restricted : State → State → Prop)
    (h : Restricts original restricted) (s : State) :
    ∀ future, Potential restricted s future → Potential original s future := by
  intro future hf
  exact h s future hf

end Organon
