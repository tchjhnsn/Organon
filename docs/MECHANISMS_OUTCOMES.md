# Mechanisms, constraints, effects and outcomes

**Status:** initial theory-neutral formal signature. This module deliberately does not claim an empirically validated theory of causation.

## Motivation

Two activities may be compatible or even yield the same outcome without a causal relationship or coordination. Explanatory claims therefore need distinct vocabulary for **activity**, **outcome**, **mechanism**, **constraint**, and **time**.

`Organon/Mechanisms.lean` adds a typed `Explanation` signature with relations for temporal occurrence, production, mediation, constraints, enabling, inhibition, shared outcomes and coordination.

## Formal results

- A shared outcome does not, in the minimal signature, logically entail coordination.
- Being constrained does not logically entail being inhibited: constraints may be enabling.
- A mediation claim implies production only under an explicit `MediationIsProductive` assumption.
- A shared-outcome claim implies that both activities produce that outcome only under an explicit `SharedOutcomeIsProduced` assumption.

The countermodels rely on freely interpreted predicates and should not be presented as verified real-world causal explanations.

## Candidate case studies

1. Independent workers separately producing the same artifact class: shared *type* of outcome is not necessarily a shared *token* or coordinated action.
2. Bees and flowering plants: distinguish mutual ecological benefit, signaling and coevolutionary mechanisms.
3. Mechanical gearing: structural coupling and enabling constraints.
4. Shared weather and synchronized behavior: common cause versus agent-to-agent communication.
5. Regulatory rule systems: institutional constraints can enable or inhibit; a rule is not automatically legitimate.

## Next work

- Make outcome tokens distinct from outcome types.
- Define mechanism witnesses and causal counterfactuals; require observation/provenance.
- Integrate explicit interval/temporal ordering and activity instances.
- Explore interdependence and nonaccidental coordination under competing theories.
- Add collective decisions, authority, power and legitimacy as independent predicates, avoiding the is–ought inference.
