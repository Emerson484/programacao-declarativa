-- Nome: [Emerson Jesus Silveira]
-- Matricula: [202411291]
-- LAB06

--obs: Quando uma funcao não usa o seu valor para fazer cálculos, ela não precisa saber o tipo dele.
--EX 1 Defina intercala, que alterna duas listas e completa com a sobra:
--intercala [1,3,5] [2,4] é [1,2,3,4,5].

intercala :: [a] -> [a] -> [a]
intercala [] lista2 = lista2
intercala lista1 [] = lista1
--intercala [] [] =[]
intercala (h:t) (h2:t2) = h:h2 : intercala t t2

--EX 2 Defina trocaTodos, que troca os componentes de cada par: trocaTodos [(1,'a')] é [('a',1)].
trocaTodos :: [(a,b)] -> [(b,a)]
trocaTodos [] = []
trocaTodos ( (x,y):t ) = (y,x) : trocaTodos t

--EX 3 Defina rotaciona, que leva o ao fim da lista primeiro ao fim n vezes: rotaciona 2 [1,2,3,4,5] é [3,4,5,1,2]
rotaciona :: Int -> [a] -> [a]
rotaciona 0 lista = lista
rotaciona vezes (h:t) = rotaciona (vezes-1) ( t++[h] )
--pra colocar o h no final deve usar ++ e nao :

--EX 4 Defina ehPrefixo, que diz se a primeira lista é prefixo da segunda: ehPrefixo "has" "haskell" é True.
ehPrefixo :: Eq a => [a] -> [a] -> Bool
ehPrefixo [] lista2 =True
ehPrefixo lista1 [] = False
ehPrefixo (h:t) (h2:t2)
                       | h==h2 = ehPrefixo t t2
                       | otherwise = False

--EX 5 Defina semVizinhosRepetidos, que remove repetições consecutivas: "aabccca" vira "abca". 

semVizinhosRepetidos :: Eq a => [a] -> [a]
semVizinhosRepetidos [] = []
semVizinhosRepetidos [x] = [x]
semVizinhosRepetidos (x:y:z)
                           | x == y = semVizinhosRepetidos (y:z)
                           | otherwise = x : semVizinhosRepetidos (y:z)

--EX 6 Defina somaMaioresQue, que soma os elementos maiores que um valor dado: somaMaioresQue 3 [1,5,2,7] é 12.
somaMaioresQue :: Int -> [Int] -> Int
somaMaioresQue _ [] = 0
somaMaioresQue valorDado (h:t)
                             | h > valorDado = h + somaMaioresQue valorDado t
                             | otherwise = somaMaioresQue valorDado t

--EX 7 Defina contaSe, que conta os elementos que satisfazem um predicado: contaSe even [1,2,4] é 2.
contaSe :: (a -> Bool) -> [a] -> Int
contaSe funcao [] = 0
contaSe funcao (h:t)
                   | funcao h == True = 1 + contaSe funcao t
                   | otherwise = contaSe funcao t

--EX 8 Defina diferencas, entre vizinhos, para qualquer tipo numérico: diferencas [1,4,9] é [3,5].

diferencas :: Num a => [a] -> [a]
diferencas [x] = []
diferencas (x:y:z) = y-x : diferencas (y:z) 
-- para colocar um elemrnto no inicio da lista e construir ela deve -se usar o :

--EX 9 Defina limita, que troca valores acima do teto pelo teto: limita 'm' "zebra" é "mebma".

limita :: Ord a => a -> [a] -> [a]
limita teto [] = []
limita teto (h:t)
                | h > teto = teto : limita teto t
                | otherwise = h : limita teto t

--EX 10 Defina todosNoIntervalo que recebe os limites de um intervalo e uma lista, e diz
--se todos os elementos estão dentro do limite: todosNoIntervalo 'a' 'z' "haskell" é True.
todosNoIntervalo :: Ord a => a -> a -> [a] -> Bool
todosNoIntervalo _ _ [] = True
todosNoIntervalo limiteInferior limiteSuperior (h:t)
                                                   | h >= limiteInferior && h<= limiteSuperior = todosNoIntervalo  limiteInferior limiteSuperior t
                                                   | otherwise = False