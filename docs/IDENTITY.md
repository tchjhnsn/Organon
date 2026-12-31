# Identity across transformation — provisional research note

## Question

When an entity's observable properties, constituent matter, or relationships change, under what conditions can we say the same entity persists?

## Distinctions

- Equality of state representations is not the same as persistence of an entity.
- A transition between states does not on its own establish persistence.
- A persistence criterion requires an explicit philosophical or scientific justification.

## Initial model

`Organon/Identity.lean` introduces a candidate equivalence-style persistence criterion. Strict equality is one instance. The theorem `identity_across_transition` requires a separate `transitionPreserves` premise: its proof does not say all transitions preserve identity.

The equivalence-relation assumption is provisional. Some accounts of persistence are time-indexed, partial, branching, context-sensitive, or vague, and are not adequately represented by this simple criterion.

## Counterexample research cases

1. Organism exchanging constituent matter through metabolism.
2. River whose water changes.
3. Flame consuming fuel and spreading.
4. Organism dividing into two.
5. Social or ecological group changing membership.
6. A machine rebuilt with replacement components.

## Next inquiries

- Should identity be primitive, derived, or relative to an observational context?
- Can relational and process ontologies model persistence without assuming enduring substances?
- What does fission reveal about transitivity and uniqueness?
- How do causal, spatial, functional, and biological continuity differ?
- Which commitments in BFO's continuant/occurrent distinction are relevant?

A successfully checked Lean proof establishes an entailment in this model, not a metaphysical fact about any of these cases.
