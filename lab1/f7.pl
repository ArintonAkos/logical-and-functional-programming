kodol(S, E, N, D, M, O, R, Y):-
    SZJ = [0, 2, 3, 4, 5, 6, 7, 8, 9],
    select(S, SZJ, SZJ1),
    S \== 0,
    M is 1,
    select(E, SZJ1, SZJ2),
    select(N, SZJ2, SZJ3),
    select(D, SZJ3, SZJ4),
    select(O, SZJ4, SZJ5),
    select(R, SZJ5, SZJ6),
    select(Y, SZJ6, _),
    SZ1 is S * 1000 + E * 100 + N * 10 + D,
    SZ2 is M * 1000 + O * 100 + R * 10 + E,
    ER is M * 10000 + O * 1000 + N * 100 + E * 10 + Y,
    ER =:= SZ1 + SZ2.


