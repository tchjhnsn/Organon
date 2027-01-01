import Organon.Mechanisms

/-!
# Collective agency, governance, authority and legitimacy

An unconstrained descriptive/normative signature with explicit conditional
bridges. Countermodels establish logical independence only.
-/

namespace Organon.Governance

universe u v

structure OrderModel (Group : Type u) (Decision : Type v) where
  organized : Group → Prop
  collectiveAgent : Group → Prop
  decides : Group → Decision → Prop
  governed : Group → Prop
  authoritative : Group → Decision → Prop
  legitimate : Group → Decision → Prop
  political : Group → Prop

def organizedWithoutAgency : OrderModel Unit Unit where
  organized := fun _ => True
  collectiveAgent := fun _ => False
  decides := fun _ _ => False
  governed := fun _ => False
  authoritative := fun _ _ => False
  legitimate := fun _ _ => False
  political := fun _ => False

theorem organization_does_not_entail_collective_agency :
    ¬ (∀ (m : OrderModel Unit Unit) (g : Unit),
        m.organized g → m.collectiveAgent g) := by
  intro h
  have hc : organizedWithoutAgency.collectiveAgent () :=
    h organizedWithoutAgency () (by trivial)
  exact hc

def governanceWithoutAuthority : OrderModel Unit Unit where
  organized := fun _ => True
  collectiveAgent := fun _ => True
  decides := fun _ _ => True
  governed := fun _ => True
  authoritative := fun _ _ => False
  legitimate := fun _ _ => False
  political := fun _ => False

theorem governance_does_not_entail_authority :
    ¬ (∀ (m : OrderModel Unit Unit) (g d : Unit),
        m.governed g → m.authoritative g d) := by
  intro h
  have ha : governanceWithoutAuthority.authoritative () () :=
    h governanceWithoutAuthority () () (by trivial)
  exact ha

def authorityWithoutLegitimacy : OrderModel Unit Unit where
  organized := fun _ => True
  collectiveAgent := fun _ => True
  decides := fun _ _ => True
  governed := fun _ => True
  authoritative := fun _ _ => True
  legitimate := fun _ _ => False
  political := fun _ => True

theorem authority_does_not_entail_legitimacy :
    ¬ (∀ (m : OrderModel Unit Unit) (g d : Unit),
        m.authoritative g d → m.legitimate g d) := by
  intro h
  have hl : authorityWithoutLegitimacy.legitimate () () :=
    h authorityWithoutLegitimacy () () (by trivial)
  exact hl

/-- A possible theory of governance: a decision requires collective agency.
It is an assumption, not a definitional truth of the signature. -/
def DecisionRequiresAgency
    {Group : Type u} {Decision : Type v}
    (m : OrderModel Group Decision) : Prop :=
  ∀ g d, m.decides g d → m.collectiveAgent g

theorem decision_requires_agency_when_postulated
    {Group : Type u} {Decision : Type v}
    (m : OrderModel Group Decision)
    (assumption : DecisionRequiresAgency m)
    (g : Group) (d : Decision) (h : m.decides g d) :
    m.collectiveAgent g :=
  assumption g d h

/-- A separate normative premise; cannot be derived from descriptive authority. -/
def AuthorityIsLegitimate
    {Group : Type u} {Decision : Type v}
    (m : OrderModel Group Decision) : Prop :=
  ∀ g d, m.authoritative g d → m.legitimate g d

theorem legitimate_when_normative_bridge_postulated
    {Group : Type u} {Decision : Type v}
    (m : OrderModel Group Decision)
    (bridge : AuthorityIsLegitimate m)
    (g : Group) (d : Decision)
    (h : m.authoritative g d) : m.legitimate g d :=
  bridge g d h

end Organon.Governance
