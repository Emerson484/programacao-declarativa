% Nome: Emerson Jesus Silveira
% Matricula: 202411291
% LAB10

% Parte B — Corte
% B1. Defina sinal(N, S), que dá negativo, zero ou positivo. Use o corte para que nenhuma cláusula
% repita as comparações das anteriores. A consulta sinal(-3, positivo) tem de falhar.

sinal(N, S) :- N < 0,
                   !,
                   S = negativo.

sinal(N, S) :- N =:= 0,
                   !,
                   S = zero.

sinal(_,positivo).

% B2. Defina primeiro_par(L, X), onde X é o primeiro elemento par de L.
% Exemplo: primeiro_par([3, 5, 8, 1, 4], X) dá só X = 8.

primeiro_par([H|_], X) :- H mod 2 =:= 0,
                          !,
                          X = H.

primeiro_par([H|T], X) :- H mod 2 =\= 0,
                          primeiro_par(T, X).

% B3. Defina substitui(X, Y, L, R), onde R é L com a primeira ocorrência de X trocada por Y. Se X não
% aparece, R é igual a L. Use o corte.
% Exemplos: substitui(a, x, [b, a, c, a], R) dá só R = [b, x, c, a]

substitui(_, _, [], []).
substitui(X, Y, [H|T], R) :- X = H,
                             !,
                             R = [Y|T].

substitui(X, Y, [H|T], [H|R1]) :- X \= H,
                             substitui(X, Y, T, R1).

% B4. Defina sem_repetidos(L, R), onde R é L sem elementos repetidos.
% Exemplo: sem_repetidos([a, b, a, c, b], R) dá R = [a, c, b].


pertence(X,[X|_]).
pertence(X,[_|T]) :- pertence(X,T).

sem_repetidos([], []).
sem_repetidos([H|T], R) :- pertence(H,T),
                        !,
                        sem_repetidos(T, R).

% caso nao pertenca
sem_repetidos([H|T], [H|R1]) :- sem_repetidos(T, R1).

