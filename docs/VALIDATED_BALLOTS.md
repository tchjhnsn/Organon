# Structured ballots and validation

This module extends finite yes/no tallies with **voter identity**, **decision time**, **abstention**, and explicit eligibility lists.

## Operational rules

- `valid` rejects ballots with ineligible voters, duplicate voter IDs, or timestamps unequal to the election's designated time.
- `quorum` counts submitted ballots including abstentions.
- `majorityAccepted` requires validity, quorum and more support than opposition.
- `unanimityAccepted` requires validity, quorum, at least one supporter and no opponents.
- Executable examples cover a four-voter ballot including abstention, duplicate IDs, ineligible participation and incorrect timestamps.

## Important choices and limits

- Eligibility is a supplied list, not verified against an external membership registry.
- An election uses a single designated time; this is not yet an interval or secure timestamp.
- Duplicate IDs are rejected, but voter authentication is out of scope.
- Abstentions count toward quorum, but not majority's support/oppose denominator. Other legitimate procedural definitions are possible.
- A submitted ballot may be coerced, fraudulent or mistaken despite passing this structural validator.
- A valid procedure does not establish political legitimacy.

## Next

Prove tally conservation and the impossibility of simultaneous strict majority outcomes for opposing proposals in the same fixed electorate. Explore quorum denominators based on eligible population, voting windows, delegations and revocation.
