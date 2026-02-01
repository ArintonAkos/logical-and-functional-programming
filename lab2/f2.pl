szamok(X, Y):-
    number(X),
    number(Y).

egysz(X, X):-
    atomic(X),
    !.

egysz(X, X):-
    number(X),
    !.

egysz(X+0, Y):-
    egysz(X, Y).

egysz(0+X, Y):-
    egysz(X, Y).

egysz(X-0, Y):-
    egysz(X, Y).

egysz(0-X, -(Y)):-
    egysz(X, Y).

egysz(X-X, 0).

egysz(_*0, 0).

egysz(0*_, 0).

egysz(1*X, X).

egysz(X*1, X).

egysz(0/_, 0).

egysz(X/1, X).

egysz(X/X, 1):-
    !.

egysz(_^0, 1):-
    !.

egysz(X^1, X):-
    !.

egysz(X*X, X^2):-
    !.

egysz(X+Y, E):-
    szamok(X, Y),
    E is X + Y.

egysz(X-Y, E):-
    szamok(X, Y),
    E is X - Y.

egysz(X*Y, E):-
    szamok(X, Y),
    E is X * Y.

egysz(A*X+B*X, E):-
    A \= X,
    B \= X,
    egysz((A+B)*X, E).


egysz(X/Y, E):-
    szamok(X, Y),
    E is X / Y.

egysz(X^Y, E):-
    szamok(X, Y),
    pow(X, Y, E).

egysz(X*X^A,E):-
    egysz(X^(A+1),E),
    !.

egysz(X^A*X, E):-
    egysz(X^(A+1), E),
    !.

egysz((A+B)*(A-B), X^2-Y^2):-
    egysz(A, X),
    egysz(B, Y).

egysz(X^A/X^B, X^C):-
    szamok(A, B),
    C is A - B.

egysz(A+B, C):-
    egysz(A, X),
    egysz(B, Y), % Ha volt egyszerusites, akkor folytatjuk tovabb az egyszerusitest
    (
        A \== X;
        B \== Y
    ),
    egysz(X+Y, C).

egysz(A*B, C):-
    egysz(A, X),
    egysz(B, Y), % Ha volt egyszerusites, akkor folytatjuk tovabb az egyszerusitest
    (
        A \== X;
        B \== Y
    ),
    egysz(X*Y, C).

egysz(A/B, C):-
    egysz(A, X),
    egysz(B, Y), % Ha volt egyszerusites, akkor folytatjuk tovabb az egyszerusitest
    (
        A \== X;
        B \== Y
    ),
    egyszerusit_deriv(X/Y,C).

egysz(A-B, C):-
    egysz(A, X),
    egysz(B, Y), % Ha volt egyszerusites, akkor folytatjuk tovabb az egyszerusitest
    (
        A \== X;
        B \== Y
    ),
    egysz(X-Y, C).

egysz(X^A, C):-
    egysz(A, Y), % Ha volt egyszerusites, akkor folytatjuk tovabb az egyszerusitest
    A \== Y,
    egysz(X^Y, C).

egysz(X, X).
