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
  