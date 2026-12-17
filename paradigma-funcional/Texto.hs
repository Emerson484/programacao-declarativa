module Texto (contaVogais,capitaliza,ehPalindromo) where
import Data.Char(toLower,toUpper,isSpace)

--Crie um módulo Text.hs contendo as seguintes funções: contaVogais,
--capitaliza e ehPalindromo. Defina a função auxiliar ehVogal, que não deve ser
--exportada, e use-a para definir contaVogais.

--função auxiliar ehVogal

ehVogal :: Char -> Bool
ehVogal 'a'= True
ehVogal 'e'= True
ehVogal 'i'= True
ehVogal 'o'= True
ehVogal 'u'= True
ehVogal _ = False

--a. Defina contaVogais, que conta as vogais de uma string.

contaVogais :: String -> Int
contaVogais [] = 0
contaVogais (h:t)
                | ehVogal h == True = 1 + contaVogais t
                | otherwise = contaVogais t

--b. Defina capitaliza, que deixa maiúscula a primeira letra de cada palavra. Dica: use words.

auxiliar :: String -> String
auxiliar [] = []
auxiliar (h:t) = toUpper h : t

capitaliza :: String -> String
capitaliza frase = unwords ( map auxiliar (words frase) )

--words "alguma coisa" = ["alguma", "coisa"]
--map aplica auxiliar em cada elemento da lista que o words criou
--unwords transforma a lista de strings em frase

--c. Defina ehPalindromo, que diz se uma sequência de caracteres forma um palíndromo.
--A função deve ignorar espaços e diferença entre maiúsculas e minúsculas. A
--normalização do texto deve ficar numa função auxiliar não exportada.

ehPalindromo :: String -> Bool
ehPalindromo [] = False
ehPalindromo frase
                 | frase == textoInvertido = True
                 | otherwise = False
   where
     textoInvertido = reverse (auxPadroniza frase)
--ovo = ovo
auxPadroniza :: String -> String
auxPadroniza frase = [ toLower caractere | caractere <-frase, not ( isSpace caractere ) ]


