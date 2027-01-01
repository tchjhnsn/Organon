# Volume I: First Principles

LaTeX-first order: philosophical research → formal manuscript → proposition registry → Lean translation and proof checking → manuscript revision.

## Planned chapters

1. Being and Existence (drafted)
2. Identity and Persistence
3. Relation and Structure
4. Process and Transformation
5. Potential and Actuality
6. Necessity and Explanation
7. Competing Models and Synthesis

Each chapter distinguishes definitions, assumptions, mathematical theorems, countermodels, empirical evidence, and normative premises. Historical interpretations need checked sources.

## Build

Run with a LaTeX installation:

```sh
pdflatex -interaction=nonstopmode -halt-on-error -output-directory=/tmp papers/volume1/chapter01_being_existence.tex
```

This initial chapter has not yet been PDF-compiled in CI. Mathematical arguments are not machine-verified until linked to checked Lean declarations.
