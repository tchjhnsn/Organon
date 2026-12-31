# Development roadmap

This is a provisional human-readable plan until Daedalus becomes a stable installable package. **The state of each task is not computed from this document.** Consult GitHub CI and merged commits for actual implementation evidence.

| Milestone | Goal | Exit criterion |
| --- | --- | --- |
| v0.1.1 | Lean baseline | GitHub Actions successfully executes `lake build` |
| v0.2 | Candidate ontologies | Three independent typed representations, explanatory documentation, and a successful Lean build |
| v0.3 | Theory of potential | Explicit states, reachability/necessity variants, documented assumptions, checked lemmas |
| v0.4 | Interoperability | Prototype mapping between concept registry and formal model; no premature OMG conformance claim |

## Evidence rules

- A file's existence is evidence of implementation, not evidence of correct compilation.
- A passing Lean build verifies elaboration and kernel-checked theorems, not empirical or metaphysical claims.
- A milestone is not complete until its exit criterion is observed.
- Each proposition's justification and proof status are recorded separately.
- Daedalus is a future integration candidate; this repository currently does not depend on it.
