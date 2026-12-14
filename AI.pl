%Pseudo-code de minmax :fonctionne en récursion
%function minimax(node, depth, maximizingPlayer) is
%    if depth = 0 or node is a terminal node then
%        return the heuristic value of node
%    if maximizingPlayer then
%        value := −∞
%        for each child of node do
%            value := max(value, minimax(child, depth − 1, FALSE))
%    else (* minimizing player *)
%        value := +∞
%        for each child of node do
%            value := min(value, minimax(child, depth − 1, TRUE))
%    return value
%
% IA : but est de trouver le meilleur cout pour elle :
% - cout positif pour l'ia, cout négatif pour le joueur => pas besoin de IsMaximizingPlayer, seulement de la parité de la profondeur : impair=IA, pair=joueur

%note : est un état

eval(Plateau, _, Score, Joueur) :-
  victoire(Plateau, Joueur),
  Score is 1000.
eval(Plateau, _, Score, Joueur) :-
  changer(Joueur, NouveauJoueur)
  victoire(Plateau, NouveauJoueur),
  Score is -1000.
eval(Plateau, _, Score, Joueur) :-
  Score is 0.

% -------------------------------------------------------------------
aCote(Plateau, Coup, Score, Joueur) :-
  % récupère la valeur du plateau à la case Index
  largeur_plateau(L),
  hauteur_plateau(H),
  Index1 is Coup-1,
  Index2 is Coup+1,
  Index3 is Coup-L,
  Index4 is Coup+L,
  Index5 is Coup-1+L,
  Index6 is Coup+1+L,
  Index7 is Coup-1-L,
  Index8 is Coup+1-L,
  (
  nth0(Index1, Plateau, Valeur), Valeur == Joueur;
  nth0(Index2, Plateau, Valeur), Valeur == Joueur;
  nth0(Index3, Plateau, Valeur), Valeur == Joueur;
  nth0(Index4, Plateau, Valeur), Valeur == Joueur;
  nth0(Index5, Plateau, Valeur), Valeur == Joueur;
  nth0(Index6, Plateau, Valeur), Valeur == Joueur;
  nth0(Index7, Plateau, Valeur), Valeur == Joueur;
  nth0(Index8, Plateau, Valeur), Valeur == Joueur;
  ).
% -------------------------------------------------------------------
eval2(Plateau, Coup, Score, Joueur) :-
  victoire(Plateau, Joueur),
  Score is 1000.
eval2(Plateau, Coup, Score, Joueur) :-
  changer(Joueur, NouveauJoueur)
  victoire(Plateau, NouveauJoueur),
  Score is -1000.
eval2(Plateau, Coup, Score, Joueur) :-
  aCote(Plateau, Coup, Score, Joueur),
  Score is 5.
eval2(Plateau, Coup, Score, Joueur) :-
  Score is 0.
% -------------------------------------------------------------------

% Cas où on est à la profondeur max. profondeur correspondait à la profondeur du graphev=> doit etre adapté i think
%
% En fait on avait rien compris : le but de minimax est de donner un Score à un plateau théorique en fonction des coups joués,
% Puis une autre fonnction doit jouer le coup correspondant au plateau qui a le meilleur score
% Si pas clair, cf wikipedia negamax en fait c'est ca qu'on implémente mdr


negamax(0, Score, PlateauTemp, Joueur):-
  heuristique(PlateauTemp, _, CoutNoeud, Joueur).

% cas où le joueur joue : heuristique négative.
negamax(Profondeur, Score, PlateauTemp, Joueur):-
  %findall : retourne une liste de trucs qui marchent. On doit le garder
  % permet d'assurer que profondeur est bien compris comme des maths (sinon, le comprend comme 2 prédicats a_b, cf un eu en dessous)
  NProfondeur is Profondeur - 1;

%syntaxe a-b : est une manière d'avoir 2 param
% parenthèses : bloc de code et ca devient légal
  findall(
    Nscore,
    (
      jouerCoup(PlateauTemp, Coup, PlateauCoup, Joueur),
      changer(Joueur, NJoueur),
      negamax(NProfondeur, Nscore, PlateauCoup, NJoueur)

    ),
    Scores),

  %Je suis pas sure que "sort" s'utilise comme ça
  %S is max(Scores),
  %choixCoup(S | Scores).

  %une fois tous les scores possibles, je récupère les scores et les trie par croissant (sort existe tout fait tout bien)
  % ensuite, la nouvelle fonction va utiliser le mm prédicat que la head de cette liste


negamax(Profondeur, Score, PlateauTemp, Joueur):-
  heuristique(PlateauTemp).

iaMiniMax(PlateauTemp, Profondeur) :-
  findall(
    Score-Coup,
    (
      jouerCoup(PlateauTemp, Coup, PlateauCoup, Joueur),
      Scores is -negamax(Profondeur, Score, PlateauTemp, Joueur)
    ),
    CoupScores
  ),
  max(Score-Coup, CoupScores)


    %(jouerCoup(PlateauTemp, 0, Plateau0, Joueur),
    % minimax(Profondeur-1, CoutNoeud0, Plateau0, NJoueur));
    %(jouerCoup(PlateauTemp, 1, Plateau1, Joueur),
    % minimax(Profondeur-1, CoutNoeud1, Plateau1, NJoueur));
    %jouerCoup(PlateauTemp, 2, Plateau2, Joueur),
    %jouerCoup(PlateauTemp, 3, Plateau3, Joueur),
    %jouerCoup(PlateauTemp, 4, Plateau4, Joueur),
    %jouerCoup(PlateauTemp, 5, Plateau5, Joueur),
    %jouerCoup(PlateauTemp, 6, Plateau6, Joueur),

  %  jouerCoup(PlateauTemp, ValeurNoeud, Plateau),
  %  changer(Joueur, NJoueur),

   % CoutNoeud is max(
   %   CoutNoeud0,
   %   Cout,
   %   minimax(Profondeur-1, CoutNoeud2, Plateau2, NJoueur),
   %   minimax(Profondeur-1, CoutNoeud3, Plateau3, NJoueur),
   %   minimax(Profondeur-1, CoutNoeud4, Plateau4, NJoueur),
   %   minimax(Profondeur-1, CoutNoeud5, Plateau5, NJoueur),
   %   minimax(Profondeur-1, CoutNoeud6, Plateau6, NJoueur),
   % ).
