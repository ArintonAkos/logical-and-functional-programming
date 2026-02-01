der(x, 1).

der(X, 0):-
    number(X).

der(A*x, A).
der(x*A, A).

der(x^A, A*x^A1):-
    A1 is A - 1.

der(A^x, A^x*ln(A)).

der(sin(X), cos(X)*DX):-
    der(X, DX).
der(cos(X), -sin(X)*DX):-
    der(X, DX).
der(tg(X), (1+tg(X)^2)*DX):-
    der(X, DX).
der(log(X), (1/X)*DX):-
    der(X, DX).
der(exp(X), exp(X)*DX):-
    der(X, DX).

der(A+B, DA+DB):-
    der(A, DA),
    der(B, DB).

der(A-B, DA-DB):-
    der(A, DA),
    der(B, DB).

der(A*B, A*DB+B*DA):-
    der(A, DA),
    der(B, DB).

der(A/B, ((B*DA-A*DB)/(B)^2)):-
    der(A, DA),
    der(B, DB).
