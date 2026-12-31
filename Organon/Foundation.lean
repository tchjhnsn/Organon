namespace Organon

universe u

/-- Formal inhabitance of a domain. This is not metaphysical existence. -/
def HasInhabitant (Domain : Type u) : Prop :=
  Nonempty Domain

theorem inhabitance_from_witness {Domain : Type u}
    (witness : Domain) : HasInhabitant Domain :=
  ⟨witness⟩

/-- States that a future state is possible according to a supplied relation. -/
def Potential {State : Type u}
    (reachable : State → State → Prop) (current : State) :
    Set State :=
  {future | reachable current future}

/-- Every transition accepted by restricted is also accepted by original. -/
def Restricts {State : Type u}
    (original restricted : State → State → Prop) : Prop :=
  ∀ a b, restricted a b → original a b

/-- A simple consequence of relational restriction; not a metaphysical law. -/
theorem restriction_reduces_potential
    {State : Type u}
    (original restricted : State → State → Prop)
    (h : Restricts original restricted) (s : State) :
    Potential restricted s ⊆ Potential original s := by
  intro future hf
  exact h s future hf

end Organon
