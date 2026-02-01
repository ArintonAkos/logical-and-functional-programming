kszor(K, X, Y) :-
    kszor(K, K, X, Y),
    !.

kszor(_, _, [], []).

kszor(0, K, [_H|T], X) :-
    kszor(K, K, T, X).

kszor(SZ, K, [H|T1], [H|T2]) :-
    SZ1 is SZ - 1,
    kszor(SZ1, K, [H|T1], T2).



















