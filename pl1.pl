szulo(andras, anna).
szulo(judit, andras).
szulo(edit, judit).

ose(X, Y):-
    szulo(X, Y).
ose(X, Y):-
    ose(X, K),
    szulo(K, Y).
lhossz([], 0).
lhossz([H | T], L):-
    lhossz(T, LL),
    L = LL + 1.
