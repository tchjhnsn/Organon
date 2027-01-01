# Verified invariants for finite ballots

**Scope:** these are formal properties of the existing `ValidatedBallot` executable definitions, not claims about the legitimacy of elections.

## Claims

- A structurally valid election contains no repeated voter identifiers.
- An accepted strict-majority result implies uniqueness of the voter identifiers.
- Duplicate-voter elections cannot be accepted by the strict-majority procedure.
- The same fixed support/oppose tally cannot simultaneously have a strict majority for both sides.
- Invalid elections are rejected regardless of their support count.

## Verification boundary

The results assume a trusted, supplied eligibility list and accurate voter IDs. They do not establish real-world identity uniqueness, ballot secrecy, absence of coercion, truthful timestamps, or ethical legitimacy.

## Further proof obligations

- Prove conservation of the partition into support, opposition and abstention.
- Prove monotonicity under replacement of an opposing ballot with a supporting ballot, while preserving eligibility and quorum.
- Specify multiple elections and the conditions under which their results may be compared.
- Add auditable vote records, revocable delegations and temporal membership.
