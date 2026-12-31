import Organon.Foundation

/-!
# Candidate ontological representations

These are formal *representations*, not metaphysical theses.
No claim is made that substance, relation, or process is ontologically primary.
-/

namespace Organon.Ontology

universe u

/-- An ontology in which a carrier of individuals is specified. -/
structure SubstanceModel where
  Carrier : Type u

/-- An ontology in which a domain and a binary relation are specified. -/
structure RelationalModel where
  Carrier : Type u
  relates : Carrier → Carrier → Prop

/-- A transition-based representation of processes. -/
structure ProcessModel where
  Stage : Type u
  advances : Stage → Stage → Prop

/-- Equality induces one possible relation on a substance model.
    This construction does not capture every possible relation. -/
def identityRelation (m : SubstanceModel.{u}) : RelationalModel.{u} where
  Carrier := m.Carrier
  relates := fun a b => a = b

/-- Equality is reflexive in the induced relational model. -/
theorem identityRelation_refl (m : SubstanceModel.{u}) (a : m.Carrier) :
    (identityRelation m).relates a a := by
  rfl

/-- A process's immediate reachable stages give a model-relative potential. -/
def immediatePotential (m : ProcessModel.{u}) (s : m.Stage) : Set m.Stage :=
  Organon.Potential m.advances s

/-- Any specified process transition is included in immediate potential. -/
theorem advance_is_possible (m : ProcessModel.{u}) (a b : m.Stage)
    (h : m.advances a b) : b ∈ immediatePotential m a := by
  exact h

end Organon.Ontology
