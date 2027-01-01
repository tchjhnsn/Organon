# Organon

A model-driven, formally verifiable architecture for investigating first principles and their applications in natural philosophy, axiology, ethics, ecology, and economics.

**Status:** Active research prototype; milestones M00–M12 remain subject to evidence-based acceptance. All substantive ontological and normative claims remain provisional.

## Principles

- Separate definitions, assumptions, theorems, hypotheses, observations, and normative commitments.
- Machine-checked derivation is not empirical validation or metaphysical proof.
- Specify each model's domain, underlying logic, and dependencies.
- Preserve competing theories and record what changes when premises change.
- Treat OMG Model Driven Architecture (MDA) and Meta-Object Facility (MOF) as reference architectures, not as certification claims.

## Repository layout

- `docs/CHARTER.md`: purpose, scope, methodology.
- `docs/ARCHITECTURE.md`: proposed CIM/PIM/PSM layers and verification boundaries.
- `docs/OPEN_QUESTIONS.md`: foundational unsettled questions.
- `registry/concepts.yaml`: provisional concept registry.
- `registry/propositions.yaml`: candidate propositions with evidence and proof status.
- `Organon/Foundation.lean`, `Organon/Ontology.lean`, `Organon/Identity.lean`: foundational candidate models.
- `Organon/Coordination.lean`, `Organon/Mechanisms.lean`, `Organon/Governance.lean`: natural and collective organization models.
- `Organon/GroupDecision.lean`, `Organon/FiniteBallot.lean`, `Organon/ValidatedBallot.lean`, `Organon/BallotInvariants.lean`: decision procedures and structural proof obligations.
- `Organon/Modality.lean`: state-relative reachability and possibility (proposed in PR #15).
- `docs/ROADMAP.md`: complete milestone roadmap and evidence gates.
- `docs/LATEX_WORKFLOW.md` and `papers/`: publication-oriented mathematical exposition.
- `.github/workflows/lean.yml`: checks that the Lean source compiles.

## Getting started

Install [Lean 4](https://lean-lang.org/) via [elan](https://github.com/leanprover/elan), then run:

```sh
lake build
```

The initial Lean module has no Mathlib dependency. This avoids importing mathematical or metaphysical assumptions prematurely. BFO, OMG/MOF and richer ontologies are future interoperability targets.

## Working method

Record philosophical claims first, classify their status, formalize explicitly, check derivations, and separately seek empirical corroboration where applicable. Revisit definitions when counterexamples arise.

See [project charter](docs/CHARTER.md), [architecture](docs/ARCHITECTURE.md), and [open questions](docs/OPEN_QUESTIONS.md).
