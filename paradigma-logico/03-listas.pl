% Nome: Emerson Jesus Silveira
% Matricula: 202411291
% LAB10

% Parte A — Listas
% A1. Defina penultimo(X, L), quando X é o penúltimo elemento de L.
% Exemplos: penultimo(X, [a, b, c]) dá X = b; penultimo(X, [a]) falha.

penultimo(X, [X, _ | [] ] ).
penultimo(X, [ _,A|T ]) :-  penultimo(X, [A|T] ).

% A2. Defina intercala(L1, L2, L), onde L alterna os elementos de L1 e L2, começando por L1. As duas
% listas têm o mesmo tamanho.
% Exemplo: intercala([a, b, c], [1, 2, 3], L) dá L = [a, 1, b, 2, c, 3].

intercala([],[],[]).
intercala([H|T] , [H2|T2], [H,H2|T3]) :- intercala(T,T2,T3).

% A3.Defina palindromo(L), onde L é igual ao seu inverso. Dica: use inverte.
% Exemplos: palindromo([a, r, a, r, a]) é verdade; palindromo([a, b]) é falso.

concatena([], L,L).
concatena([H|T], L2, [H|R]) :- concatena(T,L2,R).

inverte([], []).
inverte([H|T],ListaInvertida) :- inverte(T,TInvertida),
                                concatena(TInvertida,[H],ListaInvertida).

palindromo(L) :- inverte(L,L).

% A4. Defina soma_pares(L, S), onde S é a soma dos elementos pares de L.
% Exemplo: soma_pares([3, 4, 1, 6], S) dá S = 10

soma_pares([], 0).
soma_pares([N|T], S) :- N mod 2 =:= 0,
                        soma_pares(T,S1),
                        S is S1 + N.

soma_pares([N|T], S) :- N mod 2 =\= 0,
                        soma_pares(T,S).


