levelek(node(GY, B, J), X):-
    GY \= 'null',
    levelek(B, X1),
    levelek(J, X2),
    X is X1 + X2.

levelek(node(GY, null, null), 1):-
    GY \= 'null'.

preorder(node(GY, null, null)):-
    writeln(GY),
    !.

preorder(node(GY, B, J)):-
    GY \= 'null',
    writeln(GY),
    preorder(B),
    preorder(J).

inorder(node(GY, null, null)):-
    writeln(GY),
    !.

inorder(node(GY, B, J)):-
    GY \= 'null',
    inorder(B),
    writeln(GY),
    inorder(J).

postorder(node(GY, null, null)):-
    writeln(GY),
    !.

postorder(node(GY, B, J)):-
    GY \= 'null',
    postorder(B),
    postorder(J),
    writeln(GY).


















