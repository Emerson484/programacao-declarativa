-- Nome: [EMERSON JESUS SILVEIRA]
-- Matricula: [202411291]
-- Laboratorio: 01 - Primeiros passos no GHCi

--Q1. Defina uma função cubo :: Int -> Int que calcula o cubo de um número.
cubo :: Int -> Int
cubo numero = numero*numero*numero

--Q2. Defina uma função cubo utilizando a função quadrado.

quadrado :: Int -> Int
quadrado numero = numero*numero

cubo2 :: Int -> Int
cubo2 numero = (quadrado numero) * numero



--Q3. Crie uma função soma :: Int -> Int -> Int que calcula a soma de dois números.
soma :: Int -> Int -> Int
soma n1 n2 = n1 + n2

--Q4. Defina a função soma3 :: Int -> Int -> Int -> Int que calcula a soma entre 3 números,usando a função soma. Não use o operador (+).
soma3 :: Int -> Int -> Int -> Int
soma3 n1 n2 n3 = soma (soma n1 n2 ) n3