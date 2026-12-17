-- Nome: [Emerson Jesus Silveira]
-- Matricula: [202411291]
-- LAB02
import Data.Char (ord, chr)

-- a) areaTrapezio :: Double -> Double -> Double -> Double — dadas a base maior, a base menor
-- e a altura, devolve a área do trapézio.

areaTrapezio :: Double -> Double -> Double -> Double
areaTrapezio baseMenor baseMaior altura = ( (baseMenor+baseMaior)*altura )/2

-- b) imc :: Double -> Double -> Double — dados o peso em quilos e a altura em metros, devolve o
-- índice de massa corporal.

imc :: Double -> Double -> Double
imc peso altura = peso / altura^2

-- c) mediaPonderada :: Double -> Double -> Double — dadas duas notas, devolve a média com peso 40% para a primeira e 60% para a segunda.
mediaPonderada :: Double -> Double -> Double
mediaPonderada nota1 nota2 =  0.4*nota1 + 0.6*nota2 

-- d) minutosDe :: Int -> Int — dado um total de segundos, devolve quantos minutos inteiros ele contém.
minutosDe :: Int -> Int
minutosDe segundos = div segundos 60

--e) tresDiferentes :: Int -> Int -> Int -> Bool — devolve True somente se os três argumentos forem distintos entre si.
tresDiferentes :: Int -> Int -> Int -> Bool
tresDiferentes a b c = if a /= b && b /= c && a /= c then True
                       else False

-- f) posicao :: Int -> Int -> String — dadas as coordenadas inteiras x e y de um ponto, informa a 
-- sua posição no plano cartesiano: o quadrante, ou o eixo sobre o qual ele está, ou a origem.

posicao :: Int -> Int -> String
posicao x y
          | x==0 && y==0 = "origem"
          | x==0 = "eixo y"
          | y==0 = "eixo x"
          | x>0 && y>0 = "primeiro quadrante"
          | x<0 && y>0 = "segundo quadrante"
          | x<0 && y<0 = "terceiro quadrante"
          | x>0 && y<0 = "quarto quadrante"

-- g) inverteDoisDigitos :: Int -> Int — dado um inteiro de dois dígitos, devolve o número com os dígitos trocados. inverteDoisDigitos 47 vale 74.

inverteDoisDigitos :: Int -> Int
inverteDoisDigitos digito = ( (mod digito 10 ) *10 ) + div digito 10

--h) proximaLetra :: Char -> Char — dada uma letra minúscula, devolve a próxima letra do alfabeto. O 'z' volta para o 'a'.
-- proximaLetra :: Char -> Char
-- proximaLetra 'z' = 'a'
-- proximaLetra letra = succ letra

proximaLetra :: Char -> Char
proximaLetra 'z' = 'a'
proximaLetra letra = chr ( (ord letra + 1) )

-- i) maiorDeTres :: Int -> Int -> Int -> Int — devolve o maior dos três argumentos.
maiorDeTres :: Int -> Int -> Int -> Int
maiorDeTres valor1 valor2 valor3
                               | valor1 >= valor2 && valor1 >= valor3 = valor1
                               | valor2 >= valor1 && valor2 >= valor3 = valor2
                               | otherwise = valor3

-- j) classificaIMC :: Double -> String — dado um índice de massa corporal, devolve "abaixo do
-- peso" abaixo de 18.5, "normal" até 25, "sobrepeso" até 30 e "obesidade" daí em diante.

classificaIMC :: Double -> String
classificaIMC imc
                 | imc < 18.5 = "abaixo do peso"
                 | imc <= 25.0 = "normal"
                 | imc <= 30.0 = "sobrepeso"
                 | otherwise = "obesidade"

-- k) resultadoDoJogo :: Int -> Int -> String — dados os gols do time da casa e os do visitante,ndevolve "vitoria da casa", "vitoria do visitante" ou "empate".
resultadoDoJogo :: Int -> Int -> String
resultadoDoJogo golsCasa golsVisitante
                                      | golsCasa > golsVisitante = "vitoria da casa"
                                      | golsVisitante > golsCasa = "vitoria do visitante"
                                      | otherwise = "empate"