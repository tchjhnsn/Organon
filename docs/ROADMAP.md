# Organon — complete research and implementation roadmap

**Status:** roadmap specification complete; research and implementation substantially incomplete.  
**Scope:** formal foundations, natural philosophy, social science, ecological economics, ethics, political philosophy, and an interoperable research platform.

Organon aims to make competing theories **expressible, comparable, testable, and conditionally provable**. It must never treat a machine-checked entailment as proof of empirical adequacy, metaphysical truth, or ethical authority.

This document is a **plan**, not an automatically calculated progress report. A phase is complete only when its exit criteria have been supported by source evidence and reviewed. GitHub PR merges and CI runs are authoritative for code status. We will use Daedalus for state-derived project governance only when its installable interface is stable.

## Current repository baseline (snapshot, 2026-12-31)

- PR #1: foundation docs, concept and proposition registry, initial Lean implementation — merged.
- PR #2: candidate substance, relation, and process representations — merged; its original main-branch build failed.
- PR #3: Lean syntax correction and provisional identity across transformation — **open, PR-head CI passing at last check**.
- PR #4: proposed taxonomy of natural relations, governance, politics, ethics, labor, and teleology — **open** (documentation).
- PR #5: formal independence of coordination, governance, and politics — **open, stacked on #3**.
- PR #6: formal independence of coordination, cooperation, and communication — **open, stacked on #5, PR-head CI passing at last check**.

**Dependency order:** review/merge #3, verify main, reconcile/merge #4 as research documentation, then #5, then #6; retarget stacked PRs after base changes. Do not infer merge success from CI. Avoid advancing the declared baseline until main builds.

## Work streams

Every phase proceeds across these tracks, which can run in parallel:

1. **Philosophical research:** competing definitions, historical sources, objections, counterexamples, alternatives.
2. **Concept registry and formal modeling:** typed signatures, assumptions, precise propositions, dependency links.
3. **Machine verification:** Lean compilation, proof checking, explicit axioms and external dependencies.
4. **Empirical methodology:** operational definitions, data provenance, reproducibility, falsifiable claims where possible.
5. **Model-driven architecture:** controlled transformations across conceptual, platform-independent and implementation representations.
6. **Governance and publication:** versioned reviews, provenance, milestone exit evidence, dissenting interpretations.

## Milestone roadmap

| ID | Milestone | Earliest dependencies | Exit evidence |
| --- | --- | --- | --- |
| M00 | Reproducible foundation | None | Main branch passes `lake build`; registry has documented schemas |
| M01 | Ontology and identity | M00 | Entity/relation/process alternatives, identity and persistence counterexamples, checked minimal proofs |
| M02 | Logic and epistemology | M00 | Explicit proposition/axiom status, entailment and evidence vocabulary, verification boundaries |
| M03 | Modality and potential | M01–M02 | States, accessibility, necessity, constraints and counterexamples; checked lemmas |
| M04 | Transformation and composition | M01–M03 | Process, parthood, emergence, causation, identity through change modeled as alternatives |
| M05 | Natural organization | M01, M04 | Natural association and function; cooperation, coordination, communication and division of activity separately specified |
| M06 | Governance and politics | M02, M05 | Competing power/authority/politics models, clear descriptive/normative boundary, countermodels |
| M07 | Experience, agency and axiology | M02–M05 | Subjective experience, biological welfare, agency, interests and value models independently identified |
| M08 | Physical and ecological economy | M03–M05, M07 | Resource/energy transformation, ecological labor, acquisition, maintenance and candidate ecological value measures |
| M09 | Ethics and natural teleology | M02, M04, M07 | Functional/intentional/metaphysical ends separated; explicit bridge principles; rival ethical theories |
| M10 | Institutional and political economy | M06, M08–M09 | Employment vs labor, property, money, incentives, institutions and competing economic models |
| M11 | OMG/BFO/semantic interoperability | M01–M03 | Prototype reversible or loss-documented mappings and validated model transformations |
| M12 | Research platform and publication | M00–M11 incrementally | Navigable propositions, evidence, versioned theories, reproducible studies and usable interfaces |

**Scheduling rule:** IDs indicate logical dependencies rather than mandatory serial execution. M02, M05, M06, M07, and M11 can progress in parallel once required foundations exist. A model may remain provisionally useful even when philosophical disagreements are unresolved.

### M00 — Reproducible foundation

- Stabilize Lake configuration, CI, Lean toolchain, and module import graph.
- Commit generated dependency manifest only if required by chosen build strategy.
- Check that no theorem uses `sorry` or `admit` as a hidden acceptance criterion.
- Provide proposition statuses: proposed, assumed, formally verified, empirically supported, contested, rejected.
- Add a convention for source citations, model versions and change logs.

**Done when:** a clean main-branch checkout builds; basic registry validation passes; build instructions are reproducible.

### M01 — Ontology and identity

- Competing substance, relational, process, and plural representations.
- Formal notions of entity, property, relation (including n-ary), state, event, and process.
- Identity, persistence and individuation; time-indexed and branching alternatives.
- Organism, river, flame, fission, replacement-parts and collective-identity test cases.
- Explicit negative tests: a transition alone must not establish identity.

**Done when:** candidate translations and countermodels compile, and excluded interpretations are documented.

### M02 — Logic, epistemology, and self-evidence

- Distinguish primitive, definition, assumption, axiom, conjecture, theorem, observation, and normative claim.
- Define proof obligations, dependency closure, contradiction and countermodel reporting.
- Explore rival accounts of self-evidence without reclassifying observations as necessary truths.
- Establish evidence and inference provenance; maintain boundary between proof and empirical adequacy.
- Make context and adopted logic explicit for each formal claim.

**Done when:** a reviewer can identify exactly what establishes a proposition's status, and what does not.

### M03 — Modality, potential, necessity, and constraint

- One-step vs transitive reachability; possibility vs actuality vs capacity vs opportunity.
- State-relative, system-relative and agent-relative potential.
- Constraint-relations and their effects on reachable outcomes.
- Test whether restrictions reduce, preserve, or generate available potential under different definitions.
- Model temporal, causal and epistemic possibility separately where needed.

**Done when:** checked lemmas and counterexamples establish precisely stated relationships, without universal metaphysical overclaim.

### M04 — Transformation, causality, composition and teleology prerequisites

- State-transition and event models, enduring objects vs process-based entities.
- Part–whole relations, dependency, mereology and alternative composition theories.
- Causal, functional and explanatory relations; emergence as an open research topic.
- Identify the distinction between a function, an agent's purpose and an asserted final cause.

**Done when:** formal alternatives support realistic test cases and explicit counterexamples.

### M05 — Natural relationships and collective organization

- Biological/ecological association: reproduction, parental relations, kinship, mutualism, competition, cooperation, coordination and group persistence.
- **Independently** specify communication, cooperation and coordination; do not derive one from another by fiat.
- Investigate signaling, non-signaling cues, environmental mediation, structural constraint and spontaneous order.
- Distinguish compatibility from genuine coordination by adding mechanism, activity and time.
- Investigate division of activity and ecological labor without requiring human employment.

**Done when:** plausible animal and mechanical cases can be represented without anthropomorphism or reliance on untested intentions.

### M06 — Governance and politics

- Distinguish association, coordination, regulation, governance and politics.
- Represent collective decision, common rules, authority, legitimacy claims, power, conflict and enforcement separately.
- Compare narrow political-institutional accounts with broad collective-power accounts.
- Formalize absence-of-implication countermodels and explicit conditional bridge axioms.
- Compare Aristotelian common-good approaches with descriptive power-based political theories.
- Study collective agency and the ontological status of a group.

**Done when:** model comparisons expose where each politics definition differs and which normative premises it imports.

### M07 — Experience, welfare, agency, and valuation

- Distinguish physical condition, biological viability, consciousness, felt experience, desires and preferences.
- Treat subjective experience as an empirical/philosophical question, not a property assigned to every function-bearing entity.
- Distinguish intrinsic, instrumental, relational and perceived value.
- Define candidate welfare measures and investigate whose welfare is represented.
- Study agency with and without explicit intention or linguistic reflection.

**Done when:** competing theories can represent organisms with or without attributed experience without collapsing ecological value into preference.

### M08 — Natural economy and ecological value

- Resource acquisition, maintenance, transformation, storage, access, exchange, scarcity and opportunity.
- Physical measurement: mass, energy, exergy, time, organization and information with dimensional constraints.
- Candidate ecological labor as directed/organized expenditure of capacity, not all energy use.
- Investigate the relationship between potential, ecological benefit and physical/ecological value.
- Empirical cases: organisms, cooperative groups, ecological interactions, human unpaid production.
- Explicitly test where physical measurements fail to compare heterogeneous values.

**Done when:** candidate metrics state their reference subject, outcome, units, scale, assumptions and empirical support; avoid claiming one universal scalar value without evidence.

### M09 — Ethics, natural teleology, and the good life

- Separate teleonomy/function, agentive goals, experienced welfare, metaphysical final causes and moral goods.
- Formalize bridge premises where descriptive facts are used to justify norms.
- Compare virtue ethics, natural law, consequentialist and other positions without predetermined acceptance.
- Study parental duties, association, liberty, authority and distributive justice.
- Treat reproductive function and social form as separate descriptions; no direct leap to universal normative family structure.

**Done when:** every ethical conclusion explicitly names its normative assumptions and competing treatments.

### M10 — Institutions and political economy

- Distinguish labor, work, employment, contracted work, unpaid care and ecological activity.
- Model legal/social statuses separately from physical activity and output.
- Investigate property, contracts, money, firms, state institutions, markets and public policy.
- Compare employment rates against material provision, welfare, ecological stability and productive capacity.
- Reconstruct alternative economic theories, including classical economics, without asserting their common axioms.

**Done when:** institutional measures can be evaluated relative to specified economic ends, not mistaken for fundamental physical laws.

### M11 — Model-driven interoperability

- Register domain concepts with typed, versioned mappings to formal symbols.
- Prototype MOF/MDA-style conceptual → formal → implementation transformations.
- Compare BFO continuants/occurrents/dispositions and OWL/ontology representations where appropriate.
- Track semantic loss and rejected mappings; do not claim conformance from resemblance.
- Only after Daedalus is installable, test Organon as an independent consumer of its evidence-based governance.

**Done when:** a transformation can be rerun from the same inputs and its assumptions, losses and outputs are recorded.

### M12 — Research platform, publications and collaboration

- Proposition browser and dependency graph with proof and evidence views.
- Theory comparison with disagreement maps and counterexample catalog.
- Dataset provenance, experimental notebooks and reproducible simulations.
- Researcher review, versioning, objections, retractions and publication pathways.
- Document interfaces, accessibility and machine-readable exports.

**Done when:** another researcher can reproduce sample results, critique an assumption, and publish an alternative model.

## Relationship classification: orthogonal axes, not one ladder

A single phenomenon may simultaneously exhibit several types of relation:

| Axis | Examples | Important exclusion |
| --- | --- | --- |
| Physical | Causal, energetic, temporal, spatial | Does not imply agency |
| Biological/ecological | Kinship, predation, parental care, mutualism | Does not imply ethical duty |
| Social | Persistent association, learned roles, shared activities | Does not imply political institutions |
| Coordination | Patterned interdependent activity | Does not imply communication |
| Cooperation | Joint or complementary contribution to outcomes | Does not require identical intentions |
| Communication | Signals, cues, information transfer | Does not imply cooperation |
| Governance | Collective decision or rule mechanisms | Does not automatically imply politics |
| Political | Authority, power, contested collective decisions | Interpretation is theory-dependent |
| Experiential | Perceived conditions, sentience, welfare | Does not equate all value with feeling |
| Normative | Ought, justice, duties, legitimate ends | Does not follow merely from natural occurrence |
| Institutional | Offices, contracts, employment, property | Constructed does not mean unnatural |

## Mathematical publication track (LaTeX)

Lean 4 remains the proof checker; LaTeX provides mathematical exposition and publication-ready manuscripts. See `docs/LATEX_WORKFLOW.md` and `papers/collective_agency.tex`. Initial manuscript sources are optional and not yet compiled in CI. A later milestone adds stable proposition-to-Lean cross-references and optional pinned PDF builds, without conflating TeX typesetting with verification.

## Proposed model and documentation layout

- `Organon/Foundation.lean`, `Organon/Ontology.lean`, `Organon/Identity.lean`: existing foundational work on development branches.
- `Organon/CollectiveOrder.lean`, `Organon/Coordination.lean`: existing formal research on stacked PR branches.
- Proposed later modules: `Logic`, `Epistemology`, `Modality`, `Composition`, `Causality`, `Agency`, `Experience`, `Governance`, `Value`, `Ethics`, `Economy`.
- `registry/concepts.yaml` and `registry/propositions.yaml`: authoritative identifiers, not self-attesting truth.
- `docs/`: research questions, competing theories, evidence and model interpretation notes.
- `examples/`: named counterexample case studies.
- `schemas/` and `tools/` only when actual machine-readable contracts and validation appear.

Avoid adding empty placeholder modules just to show apparent milestone progress.

## Proposal and proof record convention

Each substantive proposition should eventually record:

- Stable identifier and concise statement.
- Kind (definition, axiom, theorem, empirical hypothesis, philosophical hypothesis, normative premise).
- Scope, ontology assumptions, logical context, and prerequisites.
- Alternative formulations, objections, negative cases, and known countermodels.
- Lean declaration path and proof status **where applicable**.
- Empirical operationalization, evidence sources, uncertainty, and reproducibility **where applicable**.
- Reviewer decision and date; changes to meaning invalidate prior sign-offs.

## What the project must not claim

1. The formal existence of a term proves its metaphysical existence.
2. Coordination necessarily requires communication or cooperation.
3. Regulation, governance, authority, and politics are interchangeable.
4. A naturally occurring association is therefore ethically mandatory.
5. A biological function automatically establishes a normative good.
6. Economic activity requires human employment or monetary compensation.
7. Energy expenditure is always labor or energy is automatically value.
8. A high employment rate alone establishes flourishing.
9. A formal proof substitutes for empirical measurement or metaphysical justification.
10. A checklist or roadmap entry proves implementation has been completed.

## Immediate execution order

1. Review PR #3 (Lean and identity), merge only after checks and review, verify main.
2. Review PR #4 (research taxonomy); preserve provisional status.
3. Retarget and merge PR #5 (collective order) after resolving its base, verify main.
4. Retarget and merge PR #6 (communication/cooperation/coordination) after resolving its base, verify main.
5. Add first-class activity, interval, mechanism, outcome and group to the collective-order vocabulary.
6. Define governance, authority, legitimacy and normative justification as independent hypotheses.
7. Begin test-driven development of possible/actual/necessary/accessible states and countermodels.
8. Extend the roadmap with evidence-linked state only after Daedalus integration is viable.

**Completion policy:** The roadmap as a *specification* can be complete while its *implementation* remains incomplete. Never report a phase complete on the basis of this document alone.
