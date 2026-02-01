kompakt([H|T], Y):-
    kompakt(T, Y, H, 1).

kompakt([], [AktErt], AktErt, 1).
kompakt([], [[AktErt, SZ]], AktErt, SZ).
kompakt([H|T], Y, AktErt, SZ):-
    AktErt == H,
    SZ1 is SZ + 1,
    kompakt(T, Y, H, SZ1).
kompakt([H|T], [AktErt|Y], AktErt, SZ):-
    AktErt \== H,
    SZ == 1,
    kompakt(T, Y, H, 1),
    !.
kompakt([H|T], [[AktErt, SZ]|Y], AktErt, SZ):-
    AktErt \== H,
    kompakt(T, Y, H, 1).




