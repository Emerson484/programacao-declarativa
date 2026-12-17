% Nome: Emerson Jesus Silveira
% Matricula: 202411291
% LAB10

% estrada(Origem, Destino, Km)
estrada(a, b, 4).
estrada(a, c, 2).
estrada(b, d, 5).
estrada(c, b, 1).
estrada(c, d, 8).
estrada(c, e, 10).
estrada(d, e, 2).

% D1. Defina vizinhos(X, L), onde L é a lista das cidades ligadas a X por uma estrada que sai de X. Depois
% defina grau_saida(X, N), onde N é o número de vizinhos de X.

vizinhos(X, L) :- findall( Destino, ( estrada(X, Destino, Km) ),L ).

grau_saida(X, N) :-vizinhos(X, L), quantidade(L,N).

quantidade([],0).
quantidade([_|T],R) :- quantidade(T,R1),
                      R is 1+R1.

% D2. Defina caminho(X, Y, C), onde C é a lista das cidades de um caminho de X até Y, incluindo X e Y.
% Exemplo: caminho(a, e, C) dá quatro respostas, a primeira C = [a, b, d, e].

caminho(X, Y, [X,Y]) :- estrada(X, Y, _).
caminho(X, Y, [X|R1]) :- estrada(X, Z,_),
                    caminho(Z, Y, R1).

% D3. Defina custo(X, Y, C, K), onde C é um caminho de X até Y e K é a soma dos quilômetros das
% estradas desse caminho.
% Exemplo: a primeira resposta de custo(a, e, C, K) é C = [a, b, d, e], K = 11.

custo(X, Y, [X,Y], K) :- estrada(X, Y, K).
custo(X, Y, [X|T], K) :- estrada(X, Z, Km) , 
                         custo(Z,Y ,T, K1),
                         K is Km + K1.

% D4. Defina todos_caminhos(X, Y, L), onde L é a lista de todos os caminhos de X até Y.
% Exemplo: todos_caminhos(a, d, L) dá L = [[a, b, d], [a, c, d], [a, c, b, d]].

todos_caminhos(X, Y, L) :- findall(C, (caminho(X, Y, C) ),L ).


                

