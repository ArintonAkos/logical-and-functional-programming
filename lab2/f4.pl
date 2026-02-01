acting(X, M):-
    actor(M, X, _);
    actress(M, X, _).

actingTogether(X, Y, M):-
    acting(X, M),
    acting(Y, M),
    X \= Y.

joPartner(X, Y):-
     actingTogether(X, Y, M1),
     actingTogether(X, Y, M2),
     M1 \= M2.

hossz(X, H):-
    hossz(X, 0, H).

hossz([_|T], X, Y):-
    X1 is X + 1,
    hossz(T, X1, Y).

hossz([], T, T).

filmekSzama(X):-
    setof(M, Y^movie(M, Y), ML), % ML - MovieList
    hossz(ML, X).

levag(_, 0, []).

levag([H|T], X, [H|ET]):-
    X1 is X - 1,
    levag(T, X1, ET).


favorit(X):-
    findall(FilmekSzama-P1, (setof(P2, joPartner(P1, P2), FL), length(FL, FilmekSzama)), JoPartnerSzam),
    sort(1, @>=, JoPartnerSzam, RendezettParok),
    pairs_values(RendezettParok, FavoritSzineszek),
    levag(FavoritSzineszek, 3, X).



