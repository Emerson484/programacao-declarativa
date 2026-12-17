-- Nome: [EMERSON JESUS SILVEIRA]
-- Matricula: [202411291]
-- LAB 04 - Listas

--EX 1 Defina primeiroOuZero :: [Int] -> Int, que devolve o primeiro elemento
--da lista, ou 0 se ela estiver vazia. 

primeiroOuZero :: [Int] -> Int
primeiroOuZero [] = 0
primeiroOuZero (h:_) = h

--EX 2 Defina segundoOuZero :: [Int] -> Int, que devolve o segundo elemento
--da lista, ou 0 se ela tiver menos de dois elementos.

segundoOuZero :: [Int] -> Int
segundoOuZero [] = 0
segundoOuZero [elemento] =0
segundoOuZero (x:y:_) = y

--EX 3 Defina ehUnitaria :: [Int] -> Bool, que diz se a lista tem exatamente um
--elemento. Não use length.

ehUnitaria :: [Int] -> Bool
ehUnitaria [] = False
ehUnitaria [x] = True
ehUnitaria (h:t) = False

--EX 4 Defina produtoLista :: [Int] -> Int, que multiplica todos os elementos
--da lista. Não use product.

produtoLista :: [Int] -> Int
produtoLista [] = 1
produtoLista (h:t) = h* produtoLista t

--EX 5 Defina contaNegativos :: [Int] -> Int, que conta quantos elementos da
--lista são menores que zero.

contaNegativos :: [Int] -> Int
contaNegativos [] = 0
contaNegativos (h:t)
                   | h < 0 = 1 + contaNegativos t
                   | otherwise = contaNegativos t

--EX 6 Defina pertence :: Int -> [Int] -> Bool, que diz se um número
--aparece na lista. Não use elem.

pertence :: Int -> [Int] -> Bool
pertence numero [] = False
pertence numero (h:t)
                    | numero == h = True
                    | otherwise = pertence numero t

--EX 7 Defina ultimo :: [Int] -> Int, que devolve o último elemento.

ultimo :: [Int] -> Int
ultimo [] = 0
ultimo [h] = h
ultimo (h:t) = ultimo t

--EX 8 Defina todosPositivos :: [Int] -> Bool, que diz se todos os elementos
--da lista são maiores que zero.

todosPositivos :: [Int] -> Bool
todosPositivos [] = True
todosPositivos (h:t)
                   | h > 0 = todosPositivos t
                   | otherwise = False

--EX 9 Defina dobraTodos :: [Int] -> [Int], que devolve uma lista com todos os
--elementos dobrados, na mesma ordem.

dobraTodos :: [Int] -> [Int]
dobraTodos [] = []
dobraTodos (h:t) = 2*h : dobraTodos t

--EX 10 Defina repete :: Int -> Int -> [Int], que devolve uma lista com n
--cópias de um valor. Ex: repete 3 7 devolve [7,7,7].

repete :: Int -> Int -> [Int]
repete 0 valor = []
repete qtdRepete valor = valor : repete (qtdRepete - 1) valor


