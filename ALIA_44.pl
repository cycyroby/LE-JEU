:- dynamic plateau/1. % permet l'assertion et le retrait de faits plateau/1
largeur_plateau(7).
hauteur_plateau(6).

%récupérer la valeur d'une case dans le tableau 2D
recupereCase(Plateau, L, H, Valeur) :-
  nth0(H*largeur_plateau + L, Plateau, Valeur).

% Pas d'argument, on va chercher le plateau en base. On pourrait le passer en argument.
affichePlateau :-
    write('+---------------+'),
    nl,
    plateau(Plateau),
    afficheLignes(Plateau),
    write('+---------------+'),
    nl.

afficheLignes([]).
afficheLignes([A,B,C,D, E, F, G|Plateau]) :-
    afficheLignes(Plateau),
    write('| '),
    afficheCase(A), write(' '),
    afficheCase(B), write(' '),
    afficheCase(C), write(' '),
    afficheCase(D), write(' '),
    afficheCase(E), write(' '),
    afficheCase(F), write(' '),
    afficheCase(G), write(' |'),nl.

afficheCase(C) :- var(C), write(' ').
afficheCase(C) :- nonvar(C), write(C).

%%%%% les 8 manières de gagner (on peut faire autrment et lister tous les tableaux gagnants. C'est moins élégant et difficile pour un autre jeu plus complexe)

alignement(0,1,2). alignement(3,4,5). alignement(6,7,8). % lignes
alignement(0,3,6). alignement(1,4,7). alignement(2,5,8). % colonnes
alignement(0,4,8). alignement(2,4,6).                     % diagonales

% +Plateau, -Joueur : on cherche si un joueur gagne
% on teste chaque alignement, on vérifie sur la première position que ce n'est pas une variable, on vérifie ensuite que les 2 autres positions ont la même valeur.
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

gagne_liste(A, [B, C, D, E | _]) :-
    nonvar(A),
    A == B,
    A == C,
    A == D,
    A == E.

gagne_liste(A, [_ | T]) :-
    gagne_liste(A, T).

decoupe_colonne(L1, L2, L3) :- decoupe_colonne_reel(0, L1, L2, L3).
decoupe_colonne_reel(_, [], _, []).
decoupe_colonne_reel(I, [I|T1], [H|T2], [H|T3]) :- J is I + 1, decoupe_colonne_reel(J, T1, T2, T3), !.
decoupe_colonne_reel(I, [H1|T1], [_|T2], L3) :- I \== H1, J is I + 1, decoupe_colonne_reel(J, [H1|T1], T2, L3).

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

test_victoire_diagonale_haut_droit_bas_gauche(L, J) :-
	decoupe_colonne([3, 11, 19, 27], L, L1), gagne_liste(J, L1), !;
	decoupe_colonne([2, 10, 18, 26, 34], L, L2), gagne_liste(J, L2), !;
	decoupe_colonne([1, 9, 17, 25, 33, 41], L, L3), gagne_liste(J, L3), !;
	decoupe_colonne([0, 8, 16, 24, 32, 40], L, L4), gagne_liste(J, L4), !;
	decoupe_colonne([7, 15, 23, 31, 39], L, L5), gagne_liste(J, L5), !;
	decoupe_colonne([14, 22, 30, 38], L, L6), gagne_liste(J, L6), !.


test_victoire_ligne(L, J) :- 
	decoupe_ligne(0, 7, L, L1), gagne_liste(J, L1), !;
	decoupe_ligne(7, 7, L, L2), gagne_liste(J, L2), !;
	decoupe_ligne(14, 7, L, L3), gagne_liste(J, L3), !;
	decoupe_ligne(21, 7, L, L4), gagne_liste(J, L4), !;
	decoupe_ligne(28, 7, L, L5), gagne_liste(J, L5), !;
	decoupe_ligne(35, 7, L, L6), gagne_liste(J, L6), !.

test_victoire_colonne(L, J) :- 
	decoupe_colonne([0, 7, 14, 21, 28, 35], L, L1), gagne_liste(J, L1), !;
	decoupe_colonne([1, 8, 15, 22, 29, 36], L, L2), gagne_liste(J, L2), !;
	decoupe_colonne([2, 9, 16, 23, 30, 37], L, L3), gagne_liste(J, L3), !;
	decoupe_colonne([3, 10, 17, 24, 31, 38], L, L4), gagne_liste(J, L4), !;
	decoupe_colonne([4, 11, 18, 25, 32, 29], L, L5), gagne_liste(J, L5), !;
	decoupe_colonne([5, 12, 19, 26, 33, 40], L, L6), gagne_liste(J, L6), !;
	decoupe_colonne([6, 13, 20, 27, 34, 41], L, L6), gagne_liste(J, L6), !.

victoire(L, J) :-
	test_victoire_ligne(L, J), !;
	test_victoire_colonne(L, J), !;
	test_victoire_diagonale_haut_gauche_bas_droit(L, J), !;
	test_victoire_diagonale_haut_droit_bas_gauche(L, J), !.

% Égalité
% vrai si plus aucun coup jouable : il n'existe aucune case dans le plateau qui est une variable
% négation par l'echec : on ne peut pas prouver que C est membre du plateau et aussi est une variable.
egalite :- plateau(Plateau), \+ ( member(C, Plateau), var(C) ).

% Changement de joueur
changer(r, j).
changer(j, r).


%===============================================================
% -------PARTIE IA-------------------------------------------

% +Plateau, -Coup, +Joueur : choisit au hasard parmi les cases libres
% findall très utile pour trouver tous les coups.
dernier(X,[X]).
dernier(X,[_|Tail]) :- dernier(X, Tail).

membre(Elem,[Elem]).
membre(Elem, [Head|Tail]) :- Elem = Head; membre(Elem, Tail).

append([], [], []).
append(L1, [L2h|L2t], [ConcatL1L2h|ConcatL1L2t]) :- L1 = [], L2h = ConcatL1L2h, append(L1, L2t, ConcatL1L2t).
append([L1h|L1t], L2, [ConcatL1L2h|ConcatL1L2t]) :- not([L1h|L1t] = []), L1h = ConcatL1L2h, append(L1t, L2, ConcatL1L2t).

inv([], []).
inv([L1h|L1t], L2) :- dernier(LastElem, L2), LastElem = L1h, append(FirstPart, [LastElem], L2), inv(L1t, FirstPart).

%ia(Plateau, Coup, _Joueur) :-
% 	inv(Plateau, InvPlateau),
%  length(LastLine, 7),
%  append(LastLine, _, InvPlateau),
%  findall(I, (nth0(I, LastLine, Variable), var(Variable)), Libres),
%  random_member(Coup, Libres).


iaRandom(Coup, [H|PlateauTemp]) :-
  largeur_plateau(L),
  length([H|PlateauTemp], LP),
  LP =\= L,
  iaRandom(Coup, PlateauTemp).

iaRandom(Coup, PlateauTemp) :-
  largeur_plateau(L),
  length(PlateauTemp, LP),
  LP =:= L,
  findall(I, (nth0(I, PlateauTemp, Variable), var(Variable)), Libres),
  random_member(Coup, Libres).

% ----------------------- autre ia random --------------------------
victoireAssuree(Plateau, Joueur, 7, 0, CoupAJouer) :-
  changer(Joueur, NouveauJoueur),
  victoireAssuree(Plateau, NouveauJoueur, 0, 1, CoupAJouer).
victoireAssuree(Plateau, Joueur, Coup, Passe, CoupAJouer) :-
  jouerCoup(Plateau, Coup, NouveauPlateau, Joueur),
  victoire(NouveauPlateau, Joueur),
  CoupAJouer is Coup.
victoireAssuree(Plateau, Joueur, Coup, Passe, CoupAJouer) :-
  victoireAssuree(Plateau, Joueur, Coup+1, Passe, CoupAJouer).


iaUnPeuRandom(Coup, PlateauTemp, Joueur) :-
  victoireAssuree(PlateauTemp, Joueur, 0, 0, Coup).
iaUnPeuRandom(Coup, PlateauTemp, Joueur) :-
  iaRandom(Coup, PlateauTemp).


%here, we want to change, Plateau with the seven last places.

% Jouer un coup
% +Plateau, +Coup, -NouveauPlateau, +Joueur
% Construit une nouvelle liste (l'ancien plateau n'est pas modifié).
% https://www.swi-prolog.org/pldoc/man?predicate=nth0/4 est très pratique !
jouerCoup(Plateau, Coup, NouveauPlateau, Joueur) :-
    nth0(Coup, Plateau, Case, Reste),          % on "récupère" la case et le reste
    var(Case),                                 % elle doit être libre, mais si ia est bien codé c'est tjs le cas
    nth0(Coup, NouveauPlateau, Joueur, Reste). % on crée le nouveau platau avec le coup à jouer et le reste
jouerCoup(Plateau, Coup, NouveauPlateau, Joueur) :-
    largeur_plateau(L),
    nth0(Coup, Plateau, Case, Reste),
    nonvar(Case),
    nth0(Coup, NouveauPlateau, Case, Reste),
    NextCoup is Coup+L,
    jouerCoup(Plateau, NextCoup, NouveauPlateau, Joueur).

% Mise à jour de la base de connaissance
% +Plateau, +NouveauPlateau
appliquer(_Plateau, NouveauPlateau) :-
    retract(plateau(_)),
    assert(plateau(NouveauPlateau)).

% Prédicat principal
jouer(Joueur) :-
    plateau(Plateau),
    affichePlateau,
    write('New turn for: '), writeln(Joueur),
    %ia(Plateau, Coup, Joueur),
    read(Coup),
    jouerCoup(Plateau, Coup, NouveauPlateau, Joueur),
    appliquer(Plateau, NouveauPlateau),
    (   gagne(NouveauPlateau, Gagnant)
    ->  affichePlateau, write(Gagnant), writeln(' wins!')
    ;   egalite
    ->  affichePlateau, writeln('Egalité.')
    ;   changer(Joueur, NouveauJoueur),
        jouer(NouveauJoueur)
    ).


jouerIaRandom(Joueur) :-
  plateau(Plateau),
  affichePlateau,
  write('New turn for: '), writeln(Joueur),
  iaRandom(Coup, Plateau),
  jouerCoup(Plateau, Coup, NouveauPlateau, Joueur),
  appliquer(Plateau, NouveauPlateau),
  changer(Joueur, NouveauJoueur),
  jouerIaRandom(NouveauJoueur)
  .

% On lance le jeu
go :-
    retractall(plateau(_)), % permet de relancer go plusieurs fois
    largeur_plateau(Largeur),
    hauteur_plateau(Hauteur),
    TaillePlateau is Largeur*Hauteur,
    length(L, TaillePlateau),           % tableau de 42 variables (6*7)
    assert(plateau(L)),
    %jouer(r).
    jouerIaRandom(r).

%-----------------------------tests----------------------------
testAffichage :-
  retractall(plateau(_)),
  largeur_plateau(Largeur),
  hauteur_plateau(Hauteur),
  TaillePlateau is Largeur*Hauteur,
  length(P, TaillePlateau),
  assert(plateau(P)),
  affichePlateau,
  affichePlateau
  .

testJouer :-
  retractall(plateau(_)),
  largeur_plateau(Largeur),
  hauteur_plateau(Hauteur),
  TaillePlateau is Largeur*Hauteur,
  length(P, TaillePlateau),
  assert(plateau(P)),
  affichePlateau,
  jouerCoup(P, 1, NouveauPlateau, j),
  appliquer(P, NouveauPlateau),
  affichePlateau
  .

testJouer2 :-
  retractall(plateau(_)),
  largeur_plateau(Largeur),
  hauteur_plateau(Hauteur),
  TaillePlateau is Largeur*Hauteur,
  length(P, TaillePlateau),
  assert(plateau(P)),
  affichePlateau,
  writeln('j in 1'),
  jouerCoup(P, 1, NouveauPlateau, j),
  appliquer(P, NouveauPlateau),
  affichePlateau,
  writeln('r in 1'),
  plateau(P1),
  jouerCoup(P1, 1, NouveauPlateau, r),
  appliquer(P1, NouveauPlateau),
  affichePlateau,
  writeln('j in 2'),
  plateau(P2),
  jouerCoup(P2, 2, NouveauPlateau, j),
  appliquer(P2, NouveauPlateau),
  affichePlateau
  .

testIa :-
  retractall(plateau(_)),
  largeur_plateau(Largeur),
  hauteur_plateau(Hauteur),
  TaillePlateau is Largeur*Hauteur,
  length(P, TaillePlateau),
  assert(plateau(P)),
  affichePlateau,
  writeln('r joue par ia'),
  iaRandom(Coup, P),
  write('le coup joué est: '), writeln(Coup),
  jouerCoup(P, Coup, NouveauPlateau, r),
  appliquer(P, NouveauPlateau),
  affichePlateau,
  writeln('j joue par ia'),
  plateau(P1),
  iaRandom(Coup2, P1),
  write('le coup joué est: '), writeln(Coup2),
  jouerCoup(P1, Coup2, NouveauPlateau, j),
  appliquer(P1, NouveauPlateau),
  affichePlateau
  .

  testIaUnPeuRandom :-
    retractall(plateau(_)),
    largeur_plateau(Largeur),
    hauteur_plateau(Hauteur),
    TaillePlateau is Largeur*Hauteur,
    length(P, TaillePlateau),
    assert(plateau(P)),
    affichePlateau,
    jouerCoup(P, 0, NouveauPlateau1, j),
    jouerCoup(NouveauPlateau1, 0, NouveauPlateau2, j),
    jouerCoup(NouveauPlateau2, 0, NouveauPlateau3, j),

    writeln('r joue par ia'),
    iaUnPeuRandom(Coup, NouveauPlateau3, r),
    write('le coup joué est: '), writeln(Coup),
    jouerCoup(NouveauPlateau3, Coup, NouveauPlateau4, r),
    appliquer(NouveauPlateau4, NouveauPlateau),
    affichePlateau
  .
%read pour si on veut jouer
