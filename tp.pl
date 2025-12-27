% =========================
% PARTIE 1 - FAITS
% =========================

couleur(pomme, rouge).
couleur(ballon, bleu).
couleur(citron, jaune).
couleur(carotte, orange).

mange(romain, pomme).
mange(lea, citron).
mange(sarah, pomme).
mange(bob, carotte).
mange(claire, banane).

% =========================
% PARTIE 2 - REGLES
% =========================

% X aime Y si X mange Y
aime(X, Y) :- mange(X, Y).

% Types d'objets
type(pomme, fruit).
type(citron, fruit).
type(banane, fruit).
type(carotte, legume).

% Aime un fruit si la personne mange quelque chose de type fruit
aime_fruit(Personne) :-
    mange(Personne, Aliment),
    type(Aliment, fruit).

% Deux objets ont la même couleur
meme_couleur(X, Y) :-
    couleur(X, C),
    couleur(Y, C).

% Deux personnes mangent la même chose
aiment_la_meme_chose(A, B) :-
    mange(A, X),
    mange(B, X),
    A \= B.

% =========================
% PARTIE 3 - LISTES
% =========================

% Longueur d'une liste
longueur([], 0).
longueur([_|T], N) :-
    longueur(T, N1),
    N is N1 + 1.

% Somme des éléments d'une liste
somme([], 0).
somme([H|T], S) :-
    somme(T, S1),
    S is H + S1.

% =========================
% PARTIE 4 - FAMILLE
% =========================

homme(pierre).
homme(luc).
homme(andre).

femme(marie).
femme(sara).

parent(pierre, luc).
parent(marie, luc).
parent(andre, pierre).
parent(sara, marie).

% Père
pere(P, E) :-
    homme(P),
    parent(P, E).

% Mère
mere(M, E) :-
    femme(M),
    parent(M, E).

% Grand-parent
grand_parent(GP, E) :-
    parent(GP, P),
    parent(P, E).

% Ancêtre (récursif)
ancetre(A, E) :-
    parent(A, E).
ancetre(A, E) :-
    parent(A, X),
    ancetre(X, E).

% Frère ou sœur
frere_ou_soeur(A, B) :-
    parent(P, A),
    parent(P, B),
    A \= B.

% =========================
% PARTIE 5 - LISTES (SUITE)
% =========================

% Membre d'une liste
membre(X, [X|_]).
membre(X, [_|T]) :-
    membre(X, T).

% Maximum d'une liste
max_liste([X], X).
max_liste([H|T], Max) :-
    max_liste(T, MaxT),
    ( H > MaxT -> Max = H ; Max = MaxT ).
