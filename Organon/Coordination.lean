import Organon.CollectiveOrder

/-!
# Coordination, cooperation, and communication: independent dimensions

These predicates are theory-relative placeholders, not an empirical definition
of biological cooperation or proof that an observed behavior lacks signaling.
-/

namespace Organon.Coordination

universe u

/-- A descriptive signature for relations among activities. -/
structure ActivityPattern (Agent : Type u) where
  coordinates : Agent → Agent → Prop
  cooperates : Agent → Agent → Prop
  communicates : Agent → Agent → Prop

/-- A countermodel in which activities coordinate without communication
    or cooperation. This stipulates classifications; it does not infer them
    from any particular empirical case. -/
def coordinationOnly : ActivityPattern Unit where
  coordinates := fun _ _ => True
  cooperates := fun _ _ => False
  communicates := fun _ _ => False

theorem coordination_does_not_entail_communication :
    ¬ (∀ (m : ActivityPattern Unit) (a b : Unit),
        m.coordinates a b → m.communicates a b) := by
  intro h
  have impossible : coordinationOnly.communicates () () :=
    h coordinationOnly () () (by trivial)
  exact impossible

theorem coordination_does_not_entail_cooperation :
    ¬ (∀ (m : ActivityPattern Unit) (a b : Unit),
        m.coordinates a b → m.cooperates a b) := by
  intro h
  have impossible : coordinationOnly.cooperates () () :=
    h coordinationOnly () () (by trivial)
  exact impossible

/-- Cooperation can be postulated without tight coordination in this
    unconstrained signature. A stronger theory may reject this model. -/
def cooperationOnly : ActivityPattern Unit where
  coordinates := fun _ _ => False
  cooperates := fun _ _ => True
  communicates := fun _ _ => False

theorem cooperation_does_not_entail_coordination :
    ¬ (∀ (m : ActivityPattern Unit) (a b : Unit),
        m.cooperates a b → m.coordinates a b) := by
  intro h
  have impossible : cooperationOnly.coordinates () () :=
    h cooperationOnly () () (by trivial)
  exact impossible

/-- Communication can be present without cooperative or coordinated work. -/
def communicationOnly : ActivityPattern Unit where
  coordinates := fun _ _ => False
  cooperates := fun _ _ => False
  communicates := fun _ _ => True

theorem communication_does_not_entail_cooperation :
    ¬ (∀ (m : ActivityPattern Unit) (a b : Unit),
        m.communicates a b → m.cooperates a b) := by
  intro h
  have impossible : communicationOnly.cooperates () () :=
    h communicationOnly () () (by trivial)
  exact impossible

/-- A theory can separately stipulate that particular communicative signals
    produce coordination, but this is an extra assumption, not a definition. -/
def SignalsCoordinate {Agent : Type u} (m : ActivityPattern Agent) : Prop :=
  ∀ a b, m.communicates a b → m.coordinates a b

theorem communicated_coordination_when_assumed
    {Agent : Type u} (m : ActivityPattern Agent)
    (h : SignalsCoordinate m) (a b : Agent)
    (signal : m.communicates a b) : m.coordinates a b :=
  h a b signal

end Organon.Coordination
