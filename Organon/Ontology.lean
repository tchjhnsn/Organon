import Organon.Foundation

namespace Organon.Ontology

universe u

/-- A carrier of individuals, without a claim of ontological priority. -/
structure SubstanceModel where
  Carrier : Type u

/-- A domain and a binary relation. -/
structure RelationalModel where
  Carrier : Type u
  relates : Carrier → Carrier → Prop

/-- A domain of process stages and their immediate transitions. -/
structure ProcessModel where
  Stage : Type u
  advances : Stage → Stage → Prop

def identityRelation (m : SubstanceModel.{u}) : RelationalModel.{u} where
  Carrier := m.Carrier
  relates := fun a b => a = b

theorem identityRelation_refl (m : SubstanceModel.{u}) (a : m.Carrier) :
    (identityRelation m).relates a a := by
  rfl

def immediatePotential (m : ProcessModel.{u}) (s : m.Stage) : m.Stage → Prop :=
  Organon.Potential m.advances s

theorem advance_is_possible (m : ProcessModel.{u}) (a b : m.Stage)
    (h : m.advances a b) : immediatePotential m a b := by
  exact h

end Organon.Ontology
