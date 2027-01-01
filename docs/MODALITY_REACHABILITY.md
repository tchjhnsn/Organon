# M03: Modality, potential and reachability — first implementation

**Status:** minimal, theory-relative semantics. This is not yet a metaphysical theory of potential.

`Organon/Modality.lean` defines an explicit one-step state transition relation and its reflexive-transitive closure. A goal is *possible* if it holds in at least one reachable state; it is *necessary* if it holds in every reachable state.

## Formally tested claims

- Every state is reachable from itself (zero transitions).
- Reachability is transitive.
- Actual truth entails possibility under reflexive accessibility.
- Necessity entails actual truth under reflexive accessibility.
- Restricting allowed transitions cannot introduce additional reachable states.
- Necessity under broader accessibility entails necessity under narrower accessibility.
- Possibility need not entail actuality (a two-state Boolean countermodel).

## Interpretation and cautions

The model makes **accessibility relative to a chosen transition relation**. A physically possible state, a socially accessible opportunity and an epistemically conceivable state may require different relations. The theorem about restricting transitions compares two relations on the same state space and does not say that real-world constraints can never enable new capacities by changing the state space, resources or mechanisms.

## Next

Introduce explicit resources and enabling constraints, temporal accessibility, agent-relative capacities, and countermodels that distinguish capacity from opportunity. Compare state-transition and branching-time semantics; register proposition IDs and evidence provenance.
