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
% condition finale: on est en noeud terminal si depth = 0 (ou qu'on a une victoire?) et on doit retourner l'heuristique,
% pour l'instant je retourne le Node mais c'est carrément pas bon je pense...
% Je pense qu'il faut que je prenne la fonction qui trouve un noeud
% minmax(Largeur,0,IsMaximizingPlayer, Value) :- heuristique?? => à déter parce que là je sais pas.
% en fait heuristic c'est valueeee : la passer en prédicat?
% faire une fonction max player et ou min??
%minimax(Largeur,Hauteur,IsMaximizingPlayer, Value)
%pb : comment gérer le prédicat Value ???
%minimax(Largeur,Hauteur, TRUE, Value) :-
%  max(Val
%  minimax(Child_L, Child_H, )
%  ),
%  childof(Child_L, Child_H,L,H). %childof pour déter si un noeud est le child d'un autre noeud.
%minimax(Largeur, Hauteur, FALSE,)

<<<<<<< HEAD
%note : est un état
graph(Root, Subgraph) :-.
graph (Root, []).

eval(Plateau, Score, Joueur) :-
  victoire(Plateau, Joueur),
  Score is 1000.
eval(Plateau, Score, Joueur) :-
  changer(Joueur, NouveauJoueur)
  victoire(Plateau, NouveauJoueur),
  Score is -1000.
eval(Plateau, Score) :-
  Score is 0.
=======
%Cas où on est à la profondeur max.
minimax(0,Noeud):- heuristique(Noeud).

minimax(Profondeur, Noeud, Plateau):-
  jouerCoup(Noeud, Plateau)
  feuille(Noeud),
  heuristique(Noeud).

% cas où le joueur joue : heuristique négative. 
minimax(Profondeur, Noeud):-
  noeud(Noeud),
  enfant(Noeud, Child),
  max(heuristique(Noeud), minimax(Profondeur-1, Child).

enfant(Noeud, Child) :- 
   noeud(Noeud),
   noeud(Child),
   
     
feuille(Noeud) :-
  noeud(Noeud),
  not(enfant(Noeud,Child)).
  
>>>>>>> 6b5bb44c20801886336eb5fee5d2c5525250b72d
