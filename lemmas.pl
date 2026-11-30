% Machine-checked lemmas for loanperiods: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(paid_off_exactly_then).
lemma_name(zero_rate_ceiling).
lemma_name(never_is_sound).

lemma(paid_off_exactly_then, loan(P, R, Pay), N) :- ( integer(N) -> sim(N, P, R, Pay, B), B =< 0, ( N > 0 -> N1 is N - 1, sim(N1, P, R, Pay, B1), B1 > 0 ; true ) ; true ).
lemma(zero_rate_ceiling, loan(P, R, Pay), N) :- ( R =:= 0, integer(N) -> N =:= (P + Pay - 1) // Pay ; true ).
lemma(never_is_sound, loan(P, R, Pay), N) :- ( N == never -> ( P * R // 100 >= Pay ; sim(1001, P, R, Pay, B), B > 0 ) ; true ).
sim(0, B, _, _, B) :- !.
sim(K, B0, R, Pay, B) :- B1 is B0 + B0*R//100 - Pay, K1 is K - 1, sim(K1, B1, R, Pay, B).
