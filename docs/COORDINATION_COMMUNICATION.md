# Coordination without communication — candidate definitions and countermodels

**Status:** provisional conceptual and logical research. No field observations are established here.

## Question

Can activities be coordinated without communication, and if so is the relationship instead cooperation?

**Provisional answer:** coordination, cooperation, and communication are distinct dimensions; replacing one term with another is not warranted.

| Dimension | Candidate concern | Empirical boundary question |
| --- | --- | --- |
| Coordination | A patterned relation among activities, explained by shared constraints, mutual adjustment, or some other organizing mechanism | Does mere noninterference count? Probably not; require a relevant pattern and mechanism. |
| Cooperation | Activity contributing to some common, complementary, or mutually beneficial outcome | Must a shared intent, joint outcome, or evolutionary benefit be present? Competing definitions must be tested. |
| Communication | Transfer of information by signals, cues, or behavior that affects another participant | Are incidental cues communication? Distinguish signals (selected/produced to convey information) from cues and shared information sources. |

An activity can exhibit all three; any one can be absent while others hold. The choice of unit—organism, activity, individual, group, event—must be made explicit. Do not treat every compatible pair of events as coordinated.

## Mechanisms to investigate

- **Communicative coordination:** signals or cues influence responsive behavior; communication need not be intentional or linguistic.
- **Environment-mediated coordination:** actors respond to common conditions or persistently altered environments; distinguish direct communication from indirect cues or stigmergy.
- **Structural coordination:** physical constraints generate patterned motion; whether this falls under *social* coordination is open.
- **Intentional coordination:** agents represent and adjust toward joint plans.
- **Emergent coordination:** coherent collective patterns emerge from local interactions without a centralized governor.

These labels are nonexclusive and are not evolutionary stages.

## Formal contribution

`Organon/Coordination.lean` introduces an independent three-predicate signature and formal countermodels establishing that, in the minimal logic of this signature, coordination does **not** imply communication or cooperation, cooperation does **not** imply coordination, and communication does **not** imply cooperation.

These are results about *freely specified predicates*. They do **not** prove that any empirical animal cooperation lacks communication, or settle a substantive scientific definition of coordination. To connect the formal result to reality, specify independently testable criteria and measurements.

## Comparative tests

1. Two walkers avoiding collision: anticipate visual cues and possible implicit communication; avoid calling this signal-free by fiat.
2. Predators using different hunting windows in response to environmental cycles: test independent environmental synchronization versus mutually responsive strategies.
3. Eusocial insects responding to pheromone trails: likely communication or indirect signaling; examine causal pathways.
4. A common mechanical drive constraining two components: structural coordination without participants being intentional agents.
5. Independent ecological actors facilitating a later outcome: candidate cooperation without temporal alignment, if the selected cooperation definition admits it.
6. A hostile warning signal: communication without cooperation.

## Next modeling requirements

- Activity and interval as first-class kinds rather than labeling only pairs of agents.
- Outcome, interaction, effect, constraint, and mechanism.
- A temporal and counterfactual criterion for coordinated activity.
- Different formal theories of signal, cue, information, and intentional communication.
- Norms versus causal regularity, and governance versus coordination.
- Reconcile with the broader relational taxonomy in PR #4 and collective-order research in PR #5.

## Philosophical safeguards

Natural and constructed are not mutually exclusive. Cooperation or organization does not by itself imply authority, political relations, experience, ethical justification, or shared conscious ends.
