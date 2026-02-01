hosszusagTomb([], []).

hosszusagTomb([H|T], [EH-H|ET]):-
    length(H, EH),
    hosszusagTomb(T, ET).

hosszRendez(X, Eredmeny):-
    hosszusagTomb(X, L),
    keysort(L, Parok),
    pairs_values(Parok, Eredmeny).
