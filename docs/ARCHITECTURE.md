# Architecture — research proposal

The Organon borrows modeling distinctions from OMG Model Driven Architecture (MDA):

| Concern | Organon usage | Status |
| --- | --- | --- |
| CIM | Philosophical argument, conceptual definitions, and observations | Proposed mapping |
| PIM | Formal propositions, typed concepts, dependency graph | Lean 4 representation |
| PSM | Implementations in theorem provers/simulators | Lean 4 initial target |
| Validation | Formal proofs and independent empirical testing | Separate activities |

These mappings are methodological adaptations, not an assertion of OMG compliance.

## Metamodel levels

M3: modeling-language rules.
M2: conceptual metamodel (entity, relation, state, transformation).
M1: model of a domain or theory.
M0: observed, simulated, or represented instances.

We do **not** assume a formal term denotes something in mind-independent reality. Model-instance interpretation needs separate semantics and evidence.

## Proposition classifications

- Primitive: deliberately undefined symbol in a formal system.
- Definition: explicit stipulation of meaning.
- Axiom: adopted formal assumption.
- Hypothesis: claim under investigation.
- Observation: documented empirical report.
- Theorem: checked consequence of assumptions.
- Normative principle: ought-claim requiring normative grounding.
- Metaphysical proposition: claim concerning ultimate reality.

Classifications may overlap. Each proposition has an independent acceptance status and verification status.

## Initial verification contract

1. Every Lean file must elaborate/type-check.
2. Every theorem must declare or inherit its premises.
3. No `sorry` or `admit` in foundational source.
4. Avoid claims that compilation proves physical or philosophical correspondence.
5. Unsettled assumptions remain documented in the registry.
