# loanperiods

Loan amortisation period counter

Counts how many periods it takes to pay off a loan. Each period, floored interest at `Rate%` is added and then the payment is subtracted. If a payment never exceeds the interest, the answer is `never`.

Based on: Finance, Lucian Academy (company accounts)

## Usage

```prolog
?- consult('loanperiods.pl').

?- run(loan(100,0,100), Out).
Out = 1.

?- run(loan(100,0,30), Out).
Out = 4.

?- run(loan(1000,10,100), Out).
Out = never.

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `loanperiods.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
