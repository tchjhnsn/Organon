# Emergence of collective order — preliminary research model

**Status:** candidate definitions and formal countermodels, not a settled theory of politics.

## Core question

If association and cooperation are natural phenomena, what extra conditions (if any) make a configuration governance or politics?

The presence of an organized relationship is not enough by itself to answer this question. The inquiry should distinguish **four different analytic operations**:

1. **Description:** identify participants, relationships, activities, effects and causal mechanisms.
2. **Classification:** specify criteria for association, coordination, governance, institutions and politics.
3. **Explanation:** evaluate whether mechanisms produce outcomes, sustain order, or change conduct.
4. **Normative assessment:** judge which ends, procedures, obligations or outcomes ought to be accepted.

## Candidate distinctions

| Term | Provisional question | Boundary problem |
| --- | --- | --- |
| Association | Are entities in a relation that persists or structures interaction? | Mere co-presence may not suffice. |
| Cooperation | Do activities combine in some outcome-relevant way? | Not all cooperation is conscious or voluntary. |
| Coordination | Are activities compatible through mechanisms or patterns? | Spontaneous order may lack a coordinator. |
| Regulation | Do feedback and constraints stabilize or alter behavior? | Thermostats regulate without political authority. |
| Governance | Are collective activities or allocations shaped by decision or rule mechanisms? | Must norms or accountability be present? |
| Politics | Are there collectively consequential decisions, conflicts over power, or authority? | Broad animal politics and narrow human institutional definitions compete. |
| Ethics | What is justified, right, or good? | An intended end is not necessarily a moral good. |
| Experience | What is a subject's felt condition or welfare? | Biological functioning is not automatically conscious experience. |

These dimensions overlap; they are not a linear path from nature to artifice.

## Formal contribution

`Organon/CollectiveOrder.lean` holds an intentionally weak relational signature with separate predicates. Two explicit `Unit` countermodels establish that **coordination entails politics** and **governance entails politics** are not logical truths of this signature.

These are demonstrations of independence *relative to our definitions*, not proofs that actual governance or actual coordination is apolitical. A political theory may introduce bridge premises and test their consistency and explanatory adequacy.

In particular, the model is binary and participant-based for initial simplicity. It omits polyadic relations, groups as entities, institutions, time, authority, legitimacy, and interaction histories. These are substantive modeling gaps.

## Two hypotheses to compare

**P1 (power-centered):** Politics appears when some participants influence or contest collectively binding decisions and authority. Governance can occur without political contestation.

**P2 (common-good-centered):** Politics is practical ordering of collective life toward a conception of the good. A conception of the good need not be ethically justified.

Possible alternative: politics is defined narrowly by human political institutions. Under that definition, wolf packs and bee colonies are not political, though they can be social and highly organized.

None is adopted yet.

## Experience, function, and the good

An organism's functional requirement, an agent's chosen goal, an experienced preference, and a morally justified good are different kinds of claims. Politics may organize their pursuit, but neither a biological function nor a political preference entails ethical justification.

The question whether *every* political system expresses some valuation has to be kept distinct from whether every system's end is genuinely good.

## Counterexample matrix for later case studies

| Case | Association | Coordination | Formal authority | Experience | Political classification |
| --- | --- | --- | --- | --- | --- |
| Thermostat control loop | Causal coupling | Regulatory mechanism | No | None assumed | Negative-control case |
| Bee colony | Yes | Yes | Not human legal authority | Requires empirical caution | Depends on definition |
| Wolf pack | Yes | Frequently | Not human legal authority | Animal sentience relevant | Depends on definition |
| Elephant kin group | Yes | Yes in some contexts | Not human legal authority | Animal sentience relevant | Depends on definition |
| Human household | Yes | Often | Varies across cultures | Often relevant | Not automatically a polity |
| Worker cooperative | Yes | Yes | Contractual/organizational governance | Relevant | Potentially political, definition-dependent |
| Government | Yes | Yes in some respects | Institutional | Relevant | Central case |

A case must not be classified only because a descriptive word has an everyday political connotation.

## Proposed next increments

- Add **collective decision**, **rule**, **authority**, and **contest** as separate formal predicates or higher-order relations.
- Model emergent coordination without a governor and model centralized decisions without ethical legitimacy.
- Distinguish a norm's *existence*, *acceptance*, *enforcement*, and *justification*.
- Add temporality, institutions, group identity, and collective agency.
- Cross-reference the separate research note on relationships and ethics once PR #4 is merged.
- Evaluate Aristotle's normative political science and power-centered approaches as rival theories, without making either a foundational axiom.
