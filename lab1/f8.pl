ugyanaz_ev(A, B):-
    movie(A, X),
    movie(B, X),
    A \== B.

regebbi(A, EV):-
    movie(A, GYE),
    GYE > EV.

acting(M, X):-
    actor(M, X, _).
acting(M, X):-
    actress(M, X, _).

egyben_jatszodtak(SZ):-
    acting(F1, SZ),
    \+ (
        acting(F2, SZ),
        F1 \== F2
    ).
