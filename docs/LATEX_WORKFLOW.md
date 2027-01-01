# Mathematical writing with LaTeX

**Decision:** yes—LaTeX is part of the Organon publication workflow, alongside Lean 4. LaTeX is not a substitute for Lean proofs or empirical evidence.

## Division of responsibilities

- **Lean 4**: machine-checked definitions, theorems, countermodels and explicitly assumed axioms.
- **LaTeX**: readable formal notation, mathematical arguments, diagrams and research manuscripts.
- **Markdown**: accessible, searchable project documentation and roadmap.
- **Registry**: stable proposition identifiers, links to Lean declarations, manuscripts, evidence and alternative interpretations.

## First example

`papers/collective_agency.tex` illustrates mathematical exposition of the model in `Organon/Governance.lean`. Its formulas are **not automatically generated** and can drift; future validation should link notation to stable proposition IDs.

## Proposed adoption stages

1. **Now:** keep focused `.tex` papers alongside Lean modules; document exact correspondence manually. Do not add a mandatory TeX dependency to the Lean CI pipeline.
2. **After stable proposition IDs:** add a cross-reference manifest from each manuscript claim to its Lean declaration and model assumptions.
3. **When publication output is needed:** add optional PDF compilation CI (e.g. `latexmk` and a pinned TeX Live image) with archived artifacts; keep Lean CI independently reproducible.
4. **Later:** explore generation of notation tables and claim indices from the registry, without representing informal prose as a formally checked theorem.

## Quality checks

- Distinguish a formal theorem, a model assumption, an empirical claim and a normative premise.
- Include interpretation, scope, and counterexamples beside every major formula.
- Avoid implying that TeX rendering validates logical or scientific correctness.
