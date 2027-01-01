# Organon manuscript: LaTeX-first research

## Read the full consolidated manuscript

The canonical, multi-chapter book source is **[`papers/organon_manuscript.tex`](../organon_manuscript.tex)**. It consolidates the existing Organon research programme across ontology, epistemology, identity, modality, transformation, natural organization, collective agency, governance, politics, welfare, ecological economics, ethics, and research methodology.

The file `chapter01_being_existence.tex` is an earlier, short standalone Chapter 1 sketch. **Use `papers/organon_manuscript.tex` in Overleaf**, not the old chapter sketch.

## View a PDF

GitHub Actions workflow **Manuscript PDF** installs LaTeX, compiles the canonical manuscript twice, and uploads `organon-manuscript-pdf` as a downloadable workflow artifact after a successful run. Alternatively, create an Overleaf project, paste the canonical source into `main.tex`, and click Recompile.

To compile locally:

```sh
mkdir -p build
pdflatex -interaction=nonstopmode -halt-on-error -output-directory=build papers/organon_manuscript.tex
pdflatex -interaction=nonstopmode -halt-on-error -output-directory=build papers/organon_manuscript.tex
```

## Editorial and proof status

This is a substantial **working research draft**, not a finished monograph. The formal arguments are paper proofs relative to stated semantics; only separately checked Lean declarations can be called machine-verified. Historical and empirical claims need scholarly citations and evidence. Manuscript proposition identifiers are editorial until reconciled with the repository registry.

## Planned specialist volumes

1. First Principles: being, identity, relations, modality, process and causation.
2. Natural Organization: ecology, association, coordination, cooperation, communication.
3. Experience and Value: agency, welfare, value and ecological economy.
4. Ethics: teleology, virtue, duties and normative bridges.
5. Institutions and Politics: governance, power, authority, legitimacy and political economy.
6. Formal Models and Applications: Lean, case studies, interoperability and the research platform.
