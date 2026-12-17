% Nome: Emerson Jesus Silveira
% Matricula: 202411291
% LAB10

% pre(A, B): a disciplina A e pre-requisito direto de B
pre(prog1, prog2).
pre(prog2, estruturas).
pre(discreta, estruturas).
pre(discreta, declarativa).
pre(estruturas, declarativa).
pre(estruturas, concorrente).
pre(prog2, poo).
pre(calculo1, calculo2).

% horas(Disciplina, CargaHoraria)
horas(prog1, 90).
horas(prog2, 90).
horas(discreta, 60).
horas(estruturas, 90).
horas(declarativa, 60).
horas(concorrente, 60).
horas(poo, 60).
horas(calculo1, 90).
horas(calculo2, 90).

% Parte A — Recursão sobre relações

%A1. Defina requer(A, B), quando A é pré-requisito de B, direta ou indiretamente. Exemplo:
% requer(prog1, declarativa) é verdade; requer(calculo1, prog2) é falso.

requer(Disciplina1,Disciplina2) :- pre(Disciplina1,Disciplina2).
requer(Disciplina1,Disciplina2) :- pre(Disciplina1,Qualquer) , requer(Qualquer,Disciplina2).

% A2. Liste, na ordem, as respostas de ?- requer(prog1, D) (sem implementação).

% Clausula 1: requer(prog1, D) , olhando na base de fatos D=prog2 e depois aperta ;
% Clausula 2: requer(prog1, D) , pre(prog1,X) , requer(X,D), X=prog2 e resolve requer(prog2,D)
% Clausula 1: requer(prog2, D) , olhando na base de fatos D=estruturas e depois D=poo
% Clausula 2: requer(prog2, D) ,  pre(prog2,X) , requer(X, D). X=estruturas e resolve requer(estruturas, D)
% Clausula 1: requer(estruturas, D) , X=declarativa e depois X =concorrente e falha na segunda clausula pra ambos e volta pra chamada anterior
% e resolve requer(poo,D) e falha nas 2 clausulas.


% D=prog2
% D=estruturas
% D=poo
% X=declarativa
% X =concorrente

% A3. Desenhe a árvore de busca de ?- requer(discreta, declarativa).Em cada ramo, indique
% qual cláusula de requer foi usada e com que valor a variável do meio foi ligada. Confira o desenho com
% trace (sem implementação).
% desenho ta na foto que enviei

% A4. Defina carga(A, B, H), quando há uma cadeia de pré-requisitos de A até B e H é a soma das
% cargas horárias de todas as disciplinas da cadeia, incluindo A e B. Exemplo: carga(prog1,
% declarativa, H) dá H = 330 (90 + 90 + 90 + 60).

carga(A, B, H) :- pre(A,B) , horas(A,CH) , horas(B,CH2) , H is CH + CH2.
carga(A, B, H) :- pre(A,C) , horas(A,CH) , carga(C, B, H1) , H is CH + H1 .

% A5. Defina base_comum(X, Y, Z) que vale quando Z é pré-requisito (direto ou indireto) de X e de Y.

base_comum(X, Y, Z) :- requer(Z,X) , requer(Z,Y) , X \= Y.


% Parte B — Recursão com números
% B1. Defina num_digitos(N, D) , quando N tem D algarismos na base 10.
% Exemplos: num_digitos(7, D) dá 1; num_digitos(405, D) dá 3.

num_digitos(N, 1) :- N < 10 , N >= 0.
num_digitos(N, D) :- 
                    N >= 10,
                    N1 is N//10,
                    num_digitos(N1, D1) , 
                    D is 1 + D1.

% B2. Defina soma_pares(N, S), onde S é a soma dos números pares de 1 até N.
% Exemplo: soma_pares(7, S) dá S = 12 (2 + 4 + 6).

soma_pares(0, 0).
soma_pares(1, 0).

% tratar numeros pares
soma_pares(N, S) :-
                  N > 1,
                  N mod 2 =:= 0,
                  N1 is N-1,
                  soma_pares(N1,S1),
                  S is S1 + N.

% tratar numeros impares
soma_pares(N, S) :-
                   N > 1,
                   N mod 2 \= 0,
                   N1 is N-1,
                   soma_pares(N1, S).
                  



