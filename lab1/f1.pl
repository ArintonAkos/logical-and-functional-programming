% This buffer is for notes you don't want to save.
% If you want to create a file, visit that file with C-x C-f,
% then enter the text in that file's own buffer.

osszead([], K, K).
osszead([H|T], K, TO):-
    K2 is K + H,
    osszead(T, K2, TO).
