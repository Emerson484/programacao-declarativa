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

% cursou(Aluno, Disciplina)
cursou(ana, prog1).
cursou(ana, prog2).
cursou(ana, discreta).
cursou(ana, estruturas).
cursou(bruno, prog1).
cursou(bruno, discreta).
cursou(bruno, calculo1).
cursou(carla, calculo1).
cursou(carla, calculo2).

% C1. Defina cursadas(A, L), onde L é a lista das disciplinas que A cursou.
% Exemplos: cursadas(ana, L) dá L = [prog1, prog2, discreta, estruturas];

cursadas(A, L) :- findall(  Disciplina,( cursou(Aluno, Disciplina), Aluno = A ),L).

% C2. Defina num_alunos(D, N), onde N é o número de alunos que cursaram D.
% Exemplos: num_alunos(prog1, N) dá N = 2; num_alunos(poo, N) dá N = 0.

tamanho([],0).
tamanho([_|T],N) :- tamanho(T,N1),
                    N is 1+ N1.
num_alunos(D, N) :- findall( Aluno, ( cursou(Aluno, Disciplina),Disciplina = D ),N1 ), tamanho(N1,N).

% C3. Defina total_horas(A, H), onde H é a soma das cargas horárias das disciplinas que A cursou.
% Exemplo: total_horas(ana, H) dá H = 330.

% total_horas(A, H) :- findall( CargaHoraria,(cursou(Aluno, Disciplina),A=Aluno,horas(Disciplina2, CargaHoraria),Disciplina = Disciplina2 ),H)
total_horas(A, H) :- findall( CargaHoraria,(cursou(A, Disciplina),horas(Disciplina, CargaHoraria) ),Lista), soma(Lista,H).

soma([],0).
soma([H|T],R) :- soma(T,R1),
                 R is H + R1.

% C4. Defina maior_carga(A, H) vale quando H é a maior carga horária entre as disciplinas que A cursou.
% Exemplo: maior_carga(ana, H) dá H = 90.


maior_carga(A, H) :- findall(  CargaHoraria, (cursou(A, Disciplina),horas(Disciplina, CargaHoraria)  ),Cargas ), maior(Cargas,H).

maior([X|[]],X).
maior([H|T],H) :- maior(T,R1),
                 H >= R1.

maior([H|T],R1) :- maior(T,R1),
                 R1 > H.


