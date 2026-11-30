%% loanperiods - Loan amortisation period counter
%% Based on: Finance, Lucian Academy (company accounts)
%% Author: Lucian Green, with Claude (Opus 5.5)

run(loan(P, Rate, Pay), N) :- pay(P, Rate, Pay, 0, N).

pay(B, _, _, N, N) :- B =< 0, !.
pay(B, Rate, Pay, N0, N) :-
    I is B * Rate // 100,
    (   Pay =< I -> N = never
    ;   N0 > 1000 -> N = never
    ;   B1 is B + I - Pay, N1 is N0 + 1, pay(B1, Rate, Pay, N1, N)
    ).
