general([], A, B):-
    % Azert kell ez a feltetel, mert kulonben az utolso elemet nem teszi be,
    %e s csak B-1-ig kerulnek a szamok a listaba
    A > B.
% Mivel az a A es H erteke ugyanaz, ezert ezzel megoldjuk az appendelest
% igy nem kell explicit meg hozzarendelnunk a listahoz az erteket
general([H|T], H, B):-
    A is H + 1, % Kiszamitjuk az A kovetkezo erteket
    general(T, A, B).
