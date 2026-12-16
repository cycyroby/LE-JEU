%use_module(AI).
:- dynamic plateau/1. % permet l assertion et le retrait de faits plateau/1
largeur_plateau(7).
hauteur_plateau(6).

% 35 36 37 38 39 40 41
% 28 29 30 31 32 33 34
% 21 22 23 24 25 26 27
% 14 15 16 17 18 19 20
% 7  8  9  10 11 12 13
% 0  1  2  3  4  5  6

%récupérer la valeur d une case dans le tableau 2D
recupereCase(Plateau, L, H, Valeur) :-
  largeur_plateau(Lar),
  nth0(H*Lar + L, Plateau, Valeur).

affichePlateau(P) :-
    write('+---------------+'),
    nl,
    afficheLignes(P),
    write('+---------------+'),
    nl.
% Pas d argument, on va chercher le plateau en base. On pourrait le passer en argument.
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

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%lignes
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% I = indice de départ de découpe
% K = indice de fin de decoupe
% première liste = liste complète
% deuxième liste = liste découpée

%Partie déplacement
%Pos : est l endroit à partir duquel on commence
% But : position qu on veut viser, à laquelle on veut arriver
decoupe_ligne(Pos, But, [_|T], ListeTronquee):-
    Pos > 0,
    J is Pos-1,
    decoupe_ligne(J, But, T, ListeTronquee).

decoupe_ligne(0, But, [H|T], [H|T2]):-
    But > 0,
    J is But-1,
    decoupe_ligne(0, J, T, T2).

decoupe_ligne(0, 0, _, []).

%decoupe_ligne(0, 0, [], []).

%decoupe_ligne(I, K,[_|T1], L2) :-
%  I \== 0,
%  decoupe_ligne(J, K, T1, L2),
%  I is J + 1, !.
%
%decoupe_ligne(0, K, [H|T1], [H|T2]) :-
%  K \== 0,
%  decoupe_ligne(0, L, T1, T2),
%  K is L + 1.
%
%decoupe_ligne(0, 0, [_|T], []) :-
%  decoupe_ligne(0, 0, T, []).

gagne_liste(A, [B, C, D, E| _]) :-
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
	decoupe_colonne([4, 10, 16, 22, 28], L, L2), gagne_liste(J, L2), !;
	decoupe_colonne([5, 11, 17, 23, 29, 35], L, L3), gagne_liste(J, L3), !;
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
	decoupe_colonne([4, 11, 18, 25, 32, 39], L, L5), gagne_liste(J, L5), !;
	decoupe_colonne([5, 12, 19, 26, 33, 40], L, L6), gagne_liste(J, L6), !;
	decoupe_colonne([6, 13, 20, 27, 34, 41], L, L7), gagne_liste(J, L7), !.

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
victoireAssuree(Plateau, Joueur, Coup, _, Coup) :-
    Coup < 7,
    jouerCoup(Plateau, Coup, NP, Joueur),
    victoire(NP, Joueur), !.
victoireAssuree(Plateau, Joueur, Coup, Passe, CoupAJouer) :-
    Coup < 7,
    C1 is Coup+1,
    victoireAssuree(Plateau, Joueur, C1, Passe, CoupAJouer).
victoireAssuree(Plateau, Joueur, 7, 0, CoupAJouer) :-
    changer(Joueur, AutreJoueur),
    victoireAssuree(Plateau, AutreJoueur, 0, 1, CoupAJouer).


iaUnPeuRandom(Coup, PlateauTemp, Joueur) :-
  victoireAssuree(PlateauTemp, Joueur, 0, 0, Coup).
iaUnPeuRandom(Coup, PlateauTemp, _) :-
  iaRandom(Coup, PlateauTemp).

% ----------------------- autre ia --------------------------

% [r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, r, _]
% [j,j,j,r,j,r,r,j,j,j,j,_,r,r,j,_,_,_,_,r,r,r,_,_,_,_,_,j,_,_,_,_,_,_,r,_,_,_,_,_,_,r]
% [j,j,j,r,j,r,r,j,j,j,r,_,r,r,j,_,_,_,_,r,r,j,_,_,_,_,_,_,_,_,_,_,_,_,r,_,_,_,_,_,_,r]

heuristique(Plateau, _, Score, Joueur) :-
  victoire(Plateau, Joueur),
  Score is 1000, !.
  %write('Score is '),writeln(Score), !.
heuristique(Plateau, _, Score, Joueur) :-
  changer(Joueur, NouveauJoueur),
  victoire(Plateau, NouveauJoueur),
  Score is -1000, !.
  %write('Score is '),  writeln(Score), !.

heuristique(_, _, Score, _) :-
  Score is 0.
  %write('Score is '), writeln(Score).

negamax(0, Score, PlateauTemp, Joueur) :-
  %writeln('negamax1'),
  heuristique(PlateauTemp, _,Score, Joueur), !.

negamax(Profondeur, Score, PlateauTemp, Joueur):-
  %writeln('negamax2'),
  %findall : retourne une liste de trucs qui marchent. On doit le garder
  % permet d assurer que profondeur est bien compris comme des maths (sinon, le comprend comme 2 prédicats a_b, cf un eu en dessous)
  NProfondeur is Profondeur - 1,

%syntaxe a-b : est une manière d avoir 2 param
% parenthèses : bloc de code et ca devient légal
  findall(
    Nscore,
    (
      member(Coup, [0,1,2,3,4,5,6]),
      jouerCoup(PlateauTemp, Coup, PlateauCoup, Joueur),
      changer(Joueur, NJoueur),
      % Implémentation littérale de l algo
      negamax(NProfondeur, InvScore, PlateauCoup, NJoueur),
      %inversion du score
      Nscore is -InvScore
    ),
    Scores),
  max_list(Scores, Score), !.
  %write('nmax : '), writeln(Score).

negamax(Profondeur, Score, PlateauTemp, Joueur):-
  %writeln('negamax3'),
  Profondeur > 0,
  heuristique(PlateauTemp, _, Score, Joueur).

iaMiniMax(Coup2, PlateauTemp, Joueur, Profondeur) :-
  %writeln('iaMiniMax'),
  findall(
    Score-Coup,
    (
      member(Coup, [0,1,2,3,4,5,6]),
      jouerCoup(PlateauTemp, Coup, PlateauCoup, Joueur),
      changer(Joueur, NJoueur),
      negamax(Profondeur, NScore, PlateauCoup, NJoueur ),
      Score is -NScore
    ),
    CoupScores
  ),
  max_member(Score-Coup2, CoupScores), !.
  %writeln(Score),
  %writeln("pour coup"),
  %writeln(Coup2).
%===============================================================================================

%here, we want to change, Plateau with the seven last places.

% condition d arrêt : si la case à index 0 est un non var
% c est la derniere case à vérifier donc c est elle qui dit si le plateau est jouable ou pas
ilNYAPasCoupJouable(Plateau, 0) :-
  nth0(0, Plateau, Case),
  nonvar(Case).
% de 42 jusqu a 0 on vérifie si les case sont des non variable
% si un var est trouvé, il y a un coup jouable donc ça renvoie false
ilNYAPasCoupJouable(Plateau, Index) :-
  nth0(Index, Plateau, Case),
  nonvar(Case),
  NumIndex is Index - 1,
  ilNYAPasCoupJouable(Plateau, NumIndex).
% Jouer un coup
% +Plateau, +Coup, -NouveauPlateau, +Joueur
% Construit une nouvelle liste (l'ancien plateau n'est pas modifié).
% https://www.swi-prolog.org/pldoc/man?predicate=nth0/4 est très pratique !
jouerCoup(Plateau, Coup, NouveauPlateau, Joueur) :-
    largeur_plateau(L),
    hauteur_plateau(H),
    I is L*H - 1,
    not(ilNYAPasCoupJouable(Plateau, I)),
    caseLibre(Plateau, Coup, Index),
    nth0(Index, Plateau, _, Reste),
    nth0(Index, NouveauPlateau, Joueur, Reste).

% cherche la premiere case libre autre part pour plus facilement séparer les trucs
caseLibre(Plateau, Index, Index) :-
    nth0(Index, Plateau, Case),
    var(Case), !. % j ai rajouté le ! pour éviter que le programme aille checker la suite
caseLibre(Plateau, NextIndex, Resultat) :-
    largeur_plateau(L),
    hauteur_plateau(H),
    Suivant is NextIndex + L,
    Suivant < L*H,
    caseLibre(Plateau, Suivant, Resultat).

% Mise à jour de la base de connaissance
% +Plateau, +NouveauPlateau
appliquer(_Plateau, NouveauPlateau) :-
    retract(plateau(_)),
    assert(plateau(NouveauPlateau)).

% Prédicat principal
% jouer(Joueur) :-
%     plateau(Plateau),
%     affichePlateau,
%     write('New turn for: '), writeln(Joueur),
%     %ia(Plateau, Coup, Joueur),
%     read(Coup),
%     jouerCoup(Plateau, Coup, NouveauPlateau, Joueur),
%     appliquer(Plateau, NouveauPlateau),
%     (   gagne(NouveauPlateau, Gagnant)
%     ->  affichePlateau, write(Gagnant), writeln(' wins!')
%     ;   egalite
%     ->  affichePlateau, writeln('Egalité.')
%     ;   changer(Joueur, NouveauJoueur),
%         jouer(NouveauJoueur)
%     ).

% ===========================================================================================================

jouer(Joueur, Profondeur, Adversaire) :-
    plateau(Plateau),
    affichePlateau,
    write('New turn for: '), write(Joueur), writeln(' -> tour de humain'),
    read(Coup),
    jouerCoup(Plateau, Coup, NouveauPlateau, Joueur),
    appliquer(Plateau, NouveauPlateau),
    (   victoire(NouveauPlateau, Joueur)
    ->  affichePlateau, write(Joueur), writeln(' wins!')
    ;   egalite
    ->  affichePlateau, writeln('Egalité.')
    ;   changer(Joueur, NouveauJoueur),
        ( Adversaire = 'minimax'
        -> jouerIaMiniMax(NouveauJoueur, Profondeur, 'humain')
        ; Adversaire = 'random'
        -> jouerIaRandom(NouveauJoueur, Profondeur, 'humain')
        ; Adversaire = 'unPeuRandom'
        -> iaUnPeuRandom(NouveauJoueur, Profondeur, 'unPeuRandom')
        ; Adversaire = 'humain'
        -> jouer(NouveauJoueur, Profondeur, 'humain')
        )
    ).

jouerIaRandom(Joueur, Profondeur, Adversaire) :-
  plateau(Plateau),
  affichePlateau,
  write('New turn for: '), write(Joueur), writeln(' -> tour de ia Random '),
  iaRandom(Coup, Plateau),
  jouerCoup(Plateau, Coup, NouveauPlateau, Joueur),
  appliquer(Plateau, NouveauPlateau),
  (   victoire(NouveauPlateau, Joueur)
  ->  affichePlateau, write(Joueur), writeln(' wins!')
  ;   egalite
  ->  affichePlateau, writeln('Egalité.')
  ;   changer(Joueur, NouveauJoueur),
      ( Adversaire = 'minimax'
      -> jouerIaMiniMax(NouveauJoueur, Profondeur, 'random')
      ; Adversaire = 'humain'
      -> jouer(NouveauJoueur, Profondeur, 'random')
      ; Adversaire = 'unPeuRandom'
      -> jouerIaUnPeuRandom(NouveauJoueur, Profondeur, 'random')
      ; Adversaire = 'random'
      -> jouerIaRandom(NouveauJoueur, Profondeur, 'random')
      )
  ).

jouerIaUnPeuRandom(Joueur, Profondeur, Adversaire) :-
  plateau(Plateau),
  affichePlateau,
  write('New turn for: '), write(Joueur), writeln(' -> tour de ia un peu random'),
  iaRandom(Coup, Plateau),
  jouerCoup(Plateau, Coup, NouveauPlateau, Joueur),
  appliquer(Plateau, NouveauPlateau),
  (   victoire(NouveauPlateau, Joueur)
  ->  affichePlateau, write(Joueur), writeln(' wins!')
  ;   egalite
  ->  affichePlateau, writeln('Egalité.')
  ;   changer(Joueur, NouveauJoueur),
      ( Adversaire = 'minimax'
      -> jouerIaMiniMax(NouveauJoueur, Profondeur, 'unPeuRandom')
      ; Adversaire = 'humain'
      -> jouer(NouveauJoueur, Profondeur, 'unPeuRandom')
      ; Adversaire = 'random'
      -> jouerIaRandom(NouveauJoueur, Profondeur, 'unPeuRandom')
      ; Adversaire = 'unPeuRandom'
      -> jouerIaUnPeuRandom(NouveauJoueur, Profondeur, 'unPeuRandom')
      )
  ).

jouerIaMiniMax(Joueur, Profondeur, Adversaire) :-
    plateau(Plateau),
    affichePlateau,
    write('New turn for: '), write(Joueur), writeln(' -> tour de ia minimax '),
    iaMiniMax(Coup, Plateau, Joueur, Profondeur),
    jouerCoup(Plateau, Coup, NouveauPlateau, Joueur),
    appliquer(Plateau, NouveauPlateau),
    (   victoire(NouveauPlateau, Joueur)
    ->  affichePlateau, write(Joueur), writeln(' wins!')
    ;   egalite
    ->  affichePlateau, writeln('Egalité.')
    ;   changer(Joueur, NouveauJoueur),
      ( Adversaire = 'random'
      -> jouerIaMiniMax(NouveauJoueur, Profondeur, 'minimax')
      ; Adversaire = 'humain'
      -> jouer(NouveauJoueur, Profondeur, 'minimax')
      ; Adversaire = 'unPeuRandom'
      -> jouerIaUnPeuRandom(NouveauJoueur, Profondeur, 'minimax')
      ; Adversaire = 'minimax'
      -> jouerIaMiniMax(NouveauJoueur, Profondeur, 'minimax')
      )
    ).


% On lance le jeu
go :-
    retractall(plateau(_)), % permet de relancer go plusieurs fois
    largeur_plateau(Largeur),
    hauteur_plateau(Hauteur),
    TaillePlateau is Largeur*Hauteur,
    length(L, TaillePlateau),           % tableau de 42 variables (6*7)
    assert(plateau(L)),
    % jouer(r, _, 'random').
    % jouer(r, _, 'unPeuRandom').
    % jouer(r, _, 'minimax').
    % jouer(r, _, 'humain').
    % jouerIaRandom(r, _, 'unPeuRandom').
    % jouerIaRandom(r, 4, 'minimax').
    % jouerIaRandom(r, _, 'random').
    % jouerIaUnPeuRandom(r, 4, 'minimax').
    % jouerIaUnPeuRandom(r, 4, 'unPeuRandom').
    jouerIaMiniMax(r, 4, 'minimax').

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
    jouerCoup(P, 0, P1, j),
    jouerCoup(P1, 0, P2, j),
    jouerCoup(P2, 0, P3, j),
    appliquer(P, P3),
    affichePlateau,
    writeln('r joue par ia'),
    iaUnPeuRandom(Coup, P3, r),
    write('le coup joué est: '), writeln(Coup),
    jouerCoup(P3, Coup, P4, r),
    appliquer(P3, P4),
    affichePlateau.
%read pour si on veut jouer

testIaMiniMax :-
  retractall(plateau(_)),
  largeur_plateau(Largeur),
  hauteur_plateau(Hauteur),
  TaillePlateau is Largeur*Hauteur,
  length(P, TaillePlateau),
  assert(plateau(P)),
  read(Coup),
  jouerCoup(P, Coup, P3, j),
  appliquer(P, P3),
  affichePlateau,

  writeln('r joue par ia'),
  %read(Coup2),
  iaMiniMax(Coup2, P3, r, 3),
  write('le coup joué est: '), writeln(Coup2),
  jouerCoup(P3, Coup2, P4, r),
  appliquer(P3, P4),
  affichePlateau,

  read(Coup3),
  jouerCoup(P4, Coup3, P5, j),
  appliquer(P4, P5),
  affichePlateau,

  writeln('r joue par ia'),
  %read(Coup4),
  iaMiniMax(Coup4, P3, r, 3),
  write('le coup joué est: '), writeln(Coup),
  jouerCoup(P5, Coup4, P6, r),
  appliquer(P5, P6),
  affichePlateau.
