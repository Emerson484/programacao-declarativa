-- Nome: Emerson Jesus Silveira
-- Matricula: 202411291
-- LAB07

import Texto

-- EX 1. Defina potenciasDe :: Int -> [Int], a lista infinita 1, b, b², b³, … das potências
-- de b. Use-a para definir primeiraPotenciaAcima :: Int -> Int -> Int, que devolve
-- a primeira potência de b maior que um limite. Suponha b ≥ 2.

potenciasDe :: Int -> [Int]
potenciasDe b = iterate (*b) 1

primeiraPotenciaAcima :: Int -> Int -> Int
primeiraPotenciaAcima b limite = head ( dropWhile (<limite ) (potenciasDe b) )


-- EX 2. Defina triangulares :: [Int], a lista infinita dos números triangulares (1, 3, 6, 10,
-- 15, ...). Um número é triangular quando ele é a soma dos n primeiros inteiros positivos. Use-a
-- para definir quantosAbaixo, que conta quantos triangulares são menores que um limite.

triangulares :: [Int]
triangulares = [ div ( (n+1)*n ) 2 | n<-[1..] ]
-- pa= div ( (an+1)*n ) 2 em que an=n
-- o terceiro termo seria 6 = ( (3+1)*3 )/2 = 12/2 =6

quantosAbaixo :: Int -> Int
quantosAbaixo limite = length ( takeWhile (<=limite) triangulares )


--EX 4. Defina a função pura relatorio :: String -> String, que usa as funções do módulo Texto.
relatorio :: String -> String
relatorio texto = capitaliza texto ++ " | "++ "vogais: " ++ show (contaVogais texto) ++ " | palindromo: " ++ if ehPalindromo texto then "sim" else "não"

--Exemplo: relatorio "a torre da derrota"
--saída esperada: A Torre Da Derrota | vogais: 7 | palindromo: sim.

--EX 5. Defina main :: IO (), que pede uma frase, mostra o relatório, repetindo o processo
--até que o usuário digitar sair.

main :: IO ()
main = do
  putStrLn "digite uma frase (digite sair para encerrar o programa) "
  frase <- getLine
  putStrLn ( relatorio frase )
  putStrLn "digite uma frase (digite sair para encerrar o programa) "





exemplo :: IO ()
exemplo = do
    putStrLn "digite o seu nome"
    nome <- getLine
    putStrLn ("ola, " ++ nome)