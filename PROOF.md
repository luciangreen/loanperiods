# Proof: loanperiods

## Specification

`run(loan(P, r, pay), N)`: B_0 = P and B_{k+1} = B_k + ⌊B_k·r/100⌋ − pay. N is the least k with B_k ≤ 0, or `never` if some period's interest is ≥ pay (or more than 1000 periods would be needed).

## Proof

**Termination.** If Pay > I, the balance strictly decreases each period. Otherwise the loop stops at once with `never`. The 1000-period guard bounds the run in any case.

**Correctness.** The loop implements the recurrence and stops at the first k with B_k ≤ 0. The `paid_off_exactly_then` lemma independently simulates N and N−1 periods to confirm that N is the least such k.

**`never` theorem.** If the balance is not falling, interest is never below the payment: the interest is non-decreasing in B and B does not fall. So if the first period's interest is ≥ Pay, the debt never shrinks. So `never` is sound in both cases where it is returned: either the first period's interest already dominates, or more than 1000 periods would be needed. The `never_is_sound` lemma checks this. At 0% the answer is ⌈P/Pay⌉.

**Determinism.** Cut on the base case, then an if-then-else chain.

## Lemmas (machine-checked on all 200 pairs)

- `paid_off_exactly_then`
- `zero_rate_ceiling`
- `never_is_sound`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
