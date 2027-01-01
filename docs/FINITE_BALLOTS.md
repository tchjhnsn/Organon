# Executable finite binary ballots

**Status:** first executable collective-choice procedures in Lean 4. These are rules for a *supplied list of participating eligible ballots*, not a complete election system.

## Procedures

- `supportCount` and `opposeCount`: recursive counts of binary ballots.
- `hasQuorum`: at least one participating ballot and a minimum number of ballots.
- `unanimous`: quorum and zero opposing ballots.
- `majority`: quorum and strictly more supporting than opposing ballots; ties fail.

The code includes machine-checkable examples for approval, rejection, tie, quorum failure and unanimity. Theorems establish that empty lists fail both procedures and a strict majority rejects ties.

## Important limitations

1. A `Bool` ballot is support or opposition; **abstentions are not represented** and are not silently counted.
2. The procedures trust their inputs. Eligibility, membership, voter uniqueness, coercion, secret ballots and audit trails are **not checked**.
3. The quorum is measured against **participating ballots**, not an eligible-member denominator.
4. This is a **binary proposal** procedure; it does not solve multi-option social choice or agenda-setting.
5. Passing a procedure does **not** entail political authority, legitimacy or justice.

## Next

Use explicit ballot records with voter IDs, timestamps and abstention options; reject duplicate voters; connect eligibility to `GroupDecision.DecisionSystem`; and prove tally conservation, participation and monotonicity under specified assumptions.
