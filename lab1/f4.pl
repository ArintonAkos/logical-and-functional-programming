invertal([], X1, X1).
invertal([H|T], X1, X):-
    invertal(T, [H|X1], X).
