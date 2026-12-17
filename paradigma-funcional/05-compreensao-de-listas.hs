-- Nome: [Emerson Jesus Silveira]
-- Matricula: [202411291]
-- LAB05

--EX 1. Defina crescente :: [Int] -> Bool que diz se a lista é estritamente crescente. Use compreensão.
crescente :: [Int] -> Bool
crescente lista = and [ a < b | (a,b) <- zip lista (drop 1 lista) ]
--[2,5,8]
--drop-> [5,8] obs sao 2 parametros
--zip-> [(2,5),(5,8)]
--and é a porta logica,se tiver um falso na lista vai dar falso,caso contrario vai ser true

--EX 2. Defina frequencias :: String -> [(Char, Int)] que devolve, em ordem alfabética,
--cada letra minúscula presente na string e o número de vezes que ela aparece.

frequencias :: String -> [(Char, Int)]
frequencias frase = [ ( c,length (filter (==c) frase ) )| c <- ['a'..'z'], elem c frase ]
--filter vai retirar o que for diferente de c
--arara 

-- EX 3. Defina identidade :: Int -> [[Int]] que devolve a matriz identidade n × n.
identidade :: Int -> [[Int]]
identidade n = [ [ if j==i then 1 else 0 | j <- [1..n] ]  | i <- [1..n] ]
-- a compreensao de lista comeca da parte mais externa

--EX 4. Defina media :: Aluno -> Nota, a média aritmética das duas provas.
type Nome = String
type Nota = Double
type Aluno = (Nome,Nota,Nota)

media :: Aluno -> Nota
media (_,nota1,nota2) = (nota1 + nota2)/2

--EX 5. Defina aprovados :: [Aluno] -> [Nome], que retorna os nomes dos alunos com média maior ou igual a 7.
aprovados :: [Aluno] -> [Nome]
aprovados lista = [ nome | (nome,nota1,nota2) <- lista, ( media (nome,nota1,nota2) )>= 7]

-- EX 6. Defina melhorAluno :: [Aluno] -> (Nome, Nota) que devolve o nome e a média do
-- aluno de maior média de uma turma não vazia.

melhorAluno :: [Aluno] -> (Nome, Nota)
melhorAluno [(nome,nota1,nota2)] = (nome, media (nome,nota1,nota2) )
melhorAluno ( (nome,nota1,nota2): resto )
                                        | mediaAtual > mediaMaiorResto = (nome, mediaAtual)
                                        | otherwise = (nomeMaiorResto,mediaMaiorResto)
  where
     mediaAtual = media (nome,nota1,nota2)
     (nomeMaiorResto,mediaMaiorResto) = melhorAluno resto

data Situacao = Aprovado | Final | Reprovado
  deriving (Show, Eq)

data Direcao = Norte | Sul | Leste | Oeste
  deriving (Show, Eq)

type Posicao = (Int, Int)

--Defina situacao :: Aluno -> Situacao: média maior ou igual a 7 é Aprovado; maior ou igual a 3 é Final; abaixo disso, Reprovado.

situacao :: Aluno -> Situacao
situacao aluno
                          | media aluno >=7 =Aprovado
                          | media aluno >=3 =Final
                          | otherwise = Reprovado

--EX 8. Defina contaSituacao :: Situacao -> [Aluno] -> Int que conta quantos alunos da turma estão na situação dada.
contaSituacao :: Situacao -> [Aluno] -> Int 
contaSituacao  situacaoEscolhida [] = 0
contaSituacao  situacaoEscolhida (aluno:resto)
                               | situacaoEscolhida == situacao aluno = 1 + contaSituacao situacaoEscolhida resto
                               | otherwise = contaSituacao situacaoEscolhida resto

--EX 9. Defina deslocamento :: Direcao -> Posicao que devolve o vetor de um passo na direção: Norte é (0, 1), Leste é (1, 0), e assim por diante.
deslocamento :: Direcao -> Posicao
deslocamento Norte = (0,1)
deslocamento Sul = (0,-1)
deslocamento Leste = (1,0)
deslocamento Oeste = (-1,0)

--EX 10. Defina destino :: Posicao -> [Direcao] -> Posicao que devolve a posição final de um robô que parte da posição dada e segue a lista de direções, 
--um passo em cada. Exemplo: destino (0,0) [Norte, Norte, Leste, Sul, Oeste, Oeste] deve dar (-1,1).

destino :: Posicao -> [Direcao] -> Posicao
destino (x,y) [] = (x,y)
destino (x,y) (h:t) = destino (x+dx,y+dy) t
     where 
       (dx,dy) = deslocamento h

data Arvore = Folha | No Arvore Int Arvore
  deriving Show

--EX 11. Defina emOrdem :: Arvore -> [Int] que lista os valores da árvore de busca em ordem.

emOrdem :: Arvore -> [Int]
emOrdem  Folha = []
emOrdem (No esquerda valor direita ) = emOrdem esquerda ++ [valor] ++ emOrdem direita

--EX 12. Defina nivel :: Int -> Arvore -> [Int] que devolve os valores que estão na profundidade k.

nivel :: Int -> Arvore -> [Int]
nivel _ Folha = []
nivel 1 (No esquerda valor direita) = [valor]
nivel profundidade (No esquerda valor direita) = nivel (profundidade-1) esquerda ++ nivel (profundidade-1) direita

--altura :: Arvore -> Int
--altura Folha = 0
--altura (No e v d) = 1 + max (altura e ) (altura d )