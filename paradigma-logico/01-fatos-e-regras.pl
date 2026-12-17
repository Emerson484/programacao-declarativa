% Nome: Emerson Jesus Silveira
% Matricula: 202411291
% LAB09

% idade(ana, 20).
% maior_de_idade(Pessoa) :- idade(Pessoa, I), I >= 18.

% Base do Roteiro 6 - Campeonato (resultados ficticios)

% time(Time, Cidade, Estado)
time(bahia,     salvador,  ba).
time(vitoria,   salvador,  ba).
time(sport,     recife,    pe).
time(nautico,   recife,    pe).
time(fortaleza, fortaleza, ce).
time(ceara,     fortaleza, ce).
time(crb,       maceio,    al).
time(abc,       natal,     rn).

% estadio(Time, Estadio): estadio onde o time manda os jogos
estadio(bahia,     fonte_nova).
estadio(vitoria,   barradao).
estadio(sport,     ilha_do_retiro).
estadio(nautico,   aflitos).
estadio(fortaleza, castelao).
estadio(ceara,     castelao).
estadio(crb,       rei_pele).
estadio(abc,       frasqueirao).

% jogo(Rodada, Mandante, Visitante, placar(GolsMandante, GolsVisitante))
jogo(1, bahia,     sport,     placar(2, 1)).
jogo(1, vitoria,   fortaleza, placar(0, 0)).
jogo(1, ceara,     crb,       placar(1, 3)).
jogo(1, nautico,   abc,       placar(2, 2)).
jogo(2, sport,     vitoria,   placar(1, 1)).
jogo(2, fortaleza, nautico,   placar(3, 0)).
jogo(2, crb,       bahia,     placar(0, 2)).
jogo(2, abc,       ceara,     placar(1, 0)).
jogo(3, bahia,     vitoria,   placar(1, 1)).
jogo(3, sport,     nautico,   placar(2, 0)).
jogo(3, fortaleza, ceara,     placar(2, 1)).
jogo(3, crb,       abc,       placar(1, 2)).

% 1. Represente como fatos as informações do texto. Os
% preços devem ser números. Documente cada predicado
% com comentários sempre que possível.

vende(donaRosa,queijoCoalho,30).
vende(donaRosa,requeijao,25).

vende(seuZe,farinha,8).
vende(seuZe,feijao,9).

vende(donaLia,queijoCoalho,28).
vende(donaLia,beiju,5).

trabalha(donaLia,sabado).
trabalha(donaRosa,sabado).
trabalha(seuZe,sabado).
trabalha(seuZe,domingo).

% 2. Defina o predicado onde_comprar. Vale quando
% Feirante vende Produto e trabalha no dia Dia.

onde_comprar(Produto, Dia, Feirante) :- vende(Feirante,Produto,_) , trabalha(Feirante,Dia).

% 3. Defina o predicado compra_ate. Dado Limite, o
% Feirante vende Produto por no máximo o valor do Limite.

compra_ate(Produto, Limite, Feirante) :- vende(Feirante,Produto,Valor) , Valor =< Limite.

% 4. Defina o predicado mais_barato vale quando F1
% vende Produto mais barato que F2.

mais_barato(Produto, F1, F2) :- vende(F1,Produto,Valor1) ,  vende(F2,Produto,Valor2) , Valor1 < Valor2.

% 5. Defina o predicado empate, que vale quando o jogo
% entre os dois terminou empatado. Não use comparações.
% jogo(Rodada, Mandante, Visitante, placar(GolsMandante, GolsVisitante))

empate(Mandante, Visitante) :- jogo(_, Mandante, Visitante, placar(Gols,Gols) ).

% 6. Defina o predicado vitoria_mandante,que vale
% quando o mandante venceu o jogo.

vitoria_mandante(Mandante, Visitante) :- jogo(_, Mandante, Visitante, placar(GolsMandante,GolsVisitante) ) , GolsMandante > GolsVisitante.

% 7. Defina o predicado vitoria_visitante, quando o
% visitante venceu o jogo.

vitoria_visitante(Mandante, Visitante) :- jogo(_, Mandante, Visitante, placar(GolsMandante,GolsVisitante) ) , GolsMandante < GolsVisitante.

% 8. Usando os exercícios 6 e 7, defina o predicado venceu
% que vale quando Time venceu Adversario, em casa ou fora.
% time(Time, Cidade, Estado)

venceu(Time, Adversario) :- vitoria_mandante(Time,Adversario) ; vitoria_visitante(Adversario,Time).

% 9. Defina o predicado resultado onde o resultado R
% é igual a vitoria_mandante, empate ou
% vitoria_visitante, conforme o placar.

resultado(Mandante, Visitante, vitoria_visitante) :- vitoria_visitante(Mandante, Visitante).

resultado(Mandante, Visitante, vitoria_mandante) :- vitoria_mandante(Mandante, Visitante).

resultado(Mandante, Visitante, empate) :- empate(Mandante, Visitante).

% 10. Usando venceu, defina o predicado
% venceu_classico, quando Time venceu
% Adversario e os dois são do mesmo estado.

% time(Time, Cidade, Estado)

venceu_classico(Time, Adversario) :- venceu(Time, Adversario) , time(Time, _, Estado) , time(Adversario, _, Estado).