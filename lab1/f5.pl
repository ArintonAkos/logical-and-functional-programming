torolk(X, K, Y):-
    torolk(X, 0, K, Y).

torolk([], _, _, []).
torolk([_|T], SZ, K, X):-
    M is mod(SZ, K),
    K1 is K - 1,
    M == K1,
    SZ1 is SZ + 1,
    torolk(T, SZ1, K, X).
torolk([H|T], SZ, K, [H|X]):-
    M is mod(SZ, K),
    K1 is K - 1,
    M \== K1,
    SZ1 is SZ + 1,
    torolk(T, SZ1, K, X).
