:- dynamic plateau/1.
jouerCoup(Plateau, Coup, NouveauPlateau, Joueur) :-
    nth0(Coup, Plateau, Case, Reste),          % on "récupère" la case et le reste
    var(Case),                                 % elle doit être libre, mais si ia est bien codé c'est tjs le cas
    nth0(Coup, NouveauPlateau, Joueur, Reste). % on crée le nouveau platau avec le coup à jouer et le reste
jouerCoup(Plateau, Coup, NouveauPlateau, Joueur) :-
    nth0(Coup, Plateau, Case, Reste),
    nonvar(Case),
    nth0(Coup, NouveauPlateau, Case, Reste),
    NextCoup is Coup+7,
    jouerCoup(Plateau, NextCoup, NouveauPlateau, Joueur).

test() :- 
	length(Plateau, 42),
	jouerCoup(Plateau, 0, NPlateau, j),
	jouerCoup(NPlateau, 1, NNPlateau, r),
	jouerCoup(NNPlateau, 2, N3Plateau, j),
	jouerCoup(N3Plateau, 3, N4Plateau, j),
	test_victoire_ligne(N4PLateau, j).
	
	
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%lignes
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% I = indice de départ de découpe
% K = indice de fin de decoupe
% première liste = liste complète
% deuxième liste = liste découpée
decoupe_ligne(0, 0, [], []).
decoupe_ligne(I, K,[_|T1], L2) :- I \== 0, decoupe_ligne(J, K, T1, L2), I is J + 1, !.
decoupe_ligne(0, K, [H|T1], [H|T2]) :- K \== 0, decoupe_ligne(0, L, T1, T2), K is L + 1.
decoupe_ligne(0, 0, [_|T], []) :- decoupe_ligne(0, 0, T, []).

%première tentative
%gagne_ligne(4, J, _).
%gagne_ligne(_, J, []) :- false.
%gagne_ligne(I, J, [J|T]) :- K is I + 1, gagne_ligne(K, J, T).
%gagne_ligne(I, J, [H|T]) :- J \== H, gagne_ligne(0, J, T). 


%gagne_liste(A, [A, A, A, A, _, _, _]) :- nonvar(A).
%gagne_liste(A, [_, A, A, A, A, _, _]) :- nonvar(A).
%gagne_liste(A, [_, _, A, A, A, A, _]) :- nonvar(A).
%gagne_liste(A, [_, _, _, A, A, A, A]) :- nonvar(A).
%gagne_liste(A, [A, A, A, A, _, _])  :- nonvar(A).
%gagne_liste(A, [_, A, A, A, A, _]) :- nonvar(A).
%gagne_liste(A, [_, _, A, A, A, A]) :- nonvar(A).
%gagne_liste(A, [A, A, A, A, _]) :- nonvar(A).
%gagne_liste(A, [_, A, A, A, A]) :- nonvar(A).
%gagne_liste(A, [A, A, A, A]) :- nonvar(A).

gagne_liste(A, [B, C, D, E | _]) :-
    nonvar(A),
    A == B,
    A == C,
    A == D,
    A == E.

gagne_liste(A, [_ | T]) :-
    gagne_liste(A, T).

%tests lignes
test1() :- decoupe_ligne(2, 5, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9], [2, 3, 4, 5, 6]).
test2() :- \+ gagne_liste(a, [a, a, b, b, b, b, a]).
test3() :- gagne_liste(b, [a, a, b, b, b, b, a]).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%colonnes
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
decoupe_colonne(L1, L2, L3) :- decoupe_colonne_reel(0, L1, L2, L3).
decoupe_colonne_reel(_, [], _, []).
decoupe_colonne_reel(I, [I|T1], [H|T2], [H|T3]) :- J is I + 1, decoupe_colonne_reel(J, T1, T2, T3), !.
decoupe_colonne_reel(I, [H1|T1], [_|T2], L3) :- I \== H1, J is I + 1, decoupe_colonne_reel(J, [H1|T1], T2, L3).

test4() :- decoupe_colonne([1, 3], [a, b, c, d, e], [b, d]).
test5() :- \+ decoupe_colonne([1, 3], [a, b, c, d, e], [c, d]).



%%%%%%%%%%%%%%%%%%%%%%%%%%
%%le test
%%%%%%%%%%%%%%%%%%%%%%%%%%%%
test_victoire_diagonale_haut_gauche_bas_droit(L, J) :-
	decoupe_colonne([3, 9, 15, 21], L, L1), gagne_liste(J, L1), !;
	decoupe_colonne([4, 10, 18, 22, 28], L, L2), gagne_liste(J, L2), !;
	decoupe_colonne([5, 11, 17, 23, 29 35], L, L3), gagne_liste(J, L3), !;
	decoupe_colonne([6, 12, 18, 24, 30, 36], L, L4), gagne_liste(J, L4), !;
	decoupe_colonne([13, 19, 25, 31, 37], L, L5), gagne_liste(J, L5), !;
	decoupe_colonne([20, 26, 32, 38], L, L6), gagne_liste(J, L6), !.

test12() :- test_victoire_diagonale_haut_gauche_bas_droit([a, b, c, a, b, c, b, a, c, a, c, a, b, c,a, a, c , b, c, a, b, a, c, c, a, b, c, a, b, a, c, b, a, b, c, c, b, a, c, b, a, b], a).


test_victoire_diagonale_haut_droit_bas_gauche(L, J) :-
	decoupe_colonne([3, 11, 19, 27], L, L1), gagne_liste(J, L1), !;
	decoupe_colonne([2, 10, 18, 26, 34], L, L2), gagne_liste(J, L2), !;
	decoupe_colonne([1, 9, 17, 25, 33, 41], L, L3), gagne_liste(J, L3), !;
	decoupe_colonne([0, 8, 16, 24, 32, 40], L, L4), gagne_liste(J, L4), !;
	decoupe_colonne([7, 15, 23, 31, 39], L, L5), gagne_liste(J, L5), !;
	decoupe_colonne([14, 22, 30, 38], L, L6), gagne_liste(J, L6), !.

test13() :- test_victoire_diagonale_haut_droit_bas_gauche([c, c, c, a, c, c, c, c, c, c, c, a, c, c, c, c, c, c, c, a, c, c, c, c, c, c, c, a, c, c, c, c, c, c, c, c, c, c, c, c, c, c], a).


test_victoire_diagonale_haud_droite_bas_gauche().
%%% à tester !!!!

test_victoire_ligne(L, J) :- 
	decoupe_ligne(0, 7, L, L1), gagne_liste(J, L1), !;
	decoupe_ligne(7, 7, L, L2), gagne_liste(J, L2), !;
	decoupe_ligne(14, 7, L, L3), gagne_liste(J, L3), !;
	decoupe_ligne(21, 7, L, L4), gagne_liste(J, L4), !;
	decoupe_ligne(28, 7, L, L5), gagne_liste(J, L5), !;
	decoupe_ligne(35, 7, L, L6), gagne_liste(J, L6), !.

test8() :- \+ test_victoire_ligne([Ia, j, j, j, A, B, C, D, E, F, G, H , I
, J, K, L, M, N, O, P, Q, R, S, T, U, V, W, X, Y, Z, Aa, Ba, Ca, Da
, Ea, Fa, Ga, Ha], j).

test9() :- test_victoire_ligne([j, j, j, j, A, B, C, D, E, F, G, H , I, J, K, L, M, N, O, P, Q, R, S, T, U, V, W, X, Y, Z, Aa, Ba, Ca, Da,
 Ea, Fa, Ga, Ha], j).

test_victoire_colonne(L, J) :- 
	decoupe_colonne([0, 7, 14, 21, 28, 35], L, L1), gagne_liste(J, L1), !;
	decoupe_colonne([1, 8, 15, 22, 29, 36], L, L2), gagne_liste(J, L2), !;
	decoupe_colonne([2, 9, 16, 23, 30, 37], L, L3), gagne_liste(J, L3), !;
	decoupe_colonne([3, 10, 17, 24, 31, 38], L, L4), gagne_liste(J, L4), !;
	decoupe_colonne([4, 11, 18, 25, 32, 29], L, L5), gagne_liste(J, L5), !;
	decoupe_colonne([5, 12, 19, 26, 33, 40], L, L6), gagne_liste(J, L6), !;
	decoupe_colonne([6, 13, 20, 27, 34, 41], L, L6), gagne_liste(J, L6), !.

test10() :- test_victoire_colonne([a, b, c, a, b, c, b, a, c, b, c, a, b, c,a, b, a, b, c, a, b, a, c, c, a, b, c, a, b, a, c, b, a, b, c, c, b, a, c, b, a, b], a).


victoire(L, J) :-
	test_victoire_ligne(L, J), !;
	test_victoire_colonne(L, J), !;
	test_victoire_diagonale_haut_gauche_bas_droit(L, J), !;
	test_victoire_diagonale_haut_droit_bas_gauche(L, J), !.

test11() :- victoire([a, b, c, a, b, c, b, a, c, b, c, a, b, c,a, b, c , b, c, a, b, a, c, c, a, b, c, a, b, a, c, b, a, b, c, c, b, a, c, b, a, b], a).

test6() :- victoire([b, a, a, a, a, b, b, b, b, b, a, b, a, b, a, b], a).

test7() :- victoire([b, a, a, b, a, b, b, b, b, b, a, b, a, b, a, b], b).

% ne fonctionne pas
test13() :- \+ victoire([A, B, C, Ma, D, E, F, G, H, I, J, j, K, L, M, N, O, P, Q, j, R, S, T, U, V, W, X, j, Y, Z, Aa, Ba, Ca, Da, Ea, Fa, Ga, Ha, Ia, Ja,  Ka, La], j).

test14() :- \+ victoire([A, j, j, j, D, E, F, G, H, I, J, j, K, L, M, N, O, P, Q, j, R, S, T, U, V, W, X, r, Y, Z, Aa, Ba, Ca, Da, Ea, Fa, Ga, Ha, Ia, Ja,  Ka, La], j).

test15() :- victoire([j, j, j, j, D, E, F, G, H, I, J, j, K, L, M, N, O, P, Q, j, R, S, T, U, V, W, X, r, Y, Z, Aa, Ba, Ca, Da, Ea, Fa, Ga, Ha, Ia, Ja,  Ka, La], j).

test16() :- victoire([A, B, C, j, D, E, F, G, H, I, J, j, K, L, M, N, O, P, Q, j, R, S, T, U, V, W, X, j, Y, Z, Aa, Ba, Ca, Da, Ea, Fa, Ga, Ha, Ia, Ja,  Ka, La], j).

test17() :- victoire([j, B, C, j, D, E, F, j, H, I, J, r, K, L, j, N, O, P, Q, r, R, j, T, U, V, W, X, r, Y, Z, Aa, Ba, Ca, Da, Ea, Fa, Ga, Ha, Ia, Ja,  Ka, La], j).
