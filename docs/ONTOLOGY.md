# Ontology study — v0.2 (provisional)

## Research question

Are entities, relations, or processes ontologically primary? The implementation **does not choose** a philosophical answer.

## Three representations

- **Substance model:** specifies a carrier of entities. This models quantification over entities, not an assertion that entities exist without relations.
- **Relational model:** specifies entities and a binary relation. It does not imply the relation is logically or ontologically derived from those entities.
- **Process model:** specifies stages and a transition relation. Stages are representational indices, not necessarily persisting substances.

The types in `Organon/Ontology.lean` are intentionally minimal. They are not full-fledged philosophical ontologies or a complete formalization of BFO.

## Demonstrated relationships

The equality relation can be induced on the carrier of a substance model. This exhibits one interpretation from a substance-style signature into a relation-style signature, **not** an equivalence of ontologies. Likewise, a process transition yields one immediately accessible state under that process's transition relation. It is not a claim about all causal possibility.

## What remains unresolved

1. Can relations be primary without a primitive domain of relata?
2. Can processes be primitive without presupposing objects or time?
3. Are entities time-indexed, enduring, or constituted by processes?
4. How should identity across change be specified?
5. Which higher-order, n-ary, or intensional relationships require richer structure?
6. Which commitments in the Basic Formal Ontology (continuants, occurrents, dispositions) are compatible with each candidate?
7. Can embeddings between candidate models preserve the properties our scientific and philosophical theories require?

## Verification boundary

Lean checking establishes that definitions and proofs type-check under Lean's logic. It does not establish which ontology better describes physical or metaphysical reality.

## Planned next increments

- Formalize competing identity-over-time interpretations.
- Add explicit assumptions when modeling temporal or causal relations.
- Specify translation and non-equivalence test cases between representations.
- Compare BFO concepts at the documentation level before importing ontology artifacts.
