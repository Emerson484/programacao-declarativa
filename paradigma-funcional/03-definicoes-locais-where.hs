-- Nome: [Emerson Jesus Silveira]
-- Matricula: [202411291]
-- LAB03

--EX 1 Defina classificaConsumo :: Double -> Double -> String. Dada a distância percorrida
--em quilômetros e o combustível gasto em litros, devolve "economico" se o carro fez 14 km/l -- ou mais, "regular" se fez 9 km/l ou mais, e "alto" abaixo disso. Use where para nomear o consumo.

classificaConsumo :: Double -> Double -> String
classificaConsumo distancia combustivel
                                      | gasto >= 14 = "econômico"
                                      | gasto >= 9 = "regular"
                                      | otherwise = "alto"
                          
   where gasto = distancia/combustivel

--EX 2 Defina salarioLiquido :: Double -> Double. Sobre o salário bruto incide 11% de
--previdência. Sobre o valor que sobra incide mais 15% de imposto de renda, mas apenas se --esse valor passar de R$ 5000,00. Nomeie a etapa intermediária em where.

salarioLiquido :: Double -> Double
salarioLiquido salarioBruto
                          | sobrou > 5000 = 0.85*sobrou
                          |otherwise = sobrou
    where sobrou = salarioBruto*0.89

--EX 3 Defina areaCoroa :: Double -> Double -> Double, que devolve a área da região entre
--dois círculos concêntricos, dados o raio maior e o raio menor. Defina no where uma função
-- local que calcule a área de um círculo.

areaCoroa :: Double -> Double -> Double
areaCoroa raioMaior raioMenor = (areaCirculo raioMaior) - (areaCirculo raioMenor)
     where areaCirculo r = pi*(r*r)

-- EX 4 Defina bissexto :: Int -> Bool. Um ano é bissexto quando é divisível por 4, exceto se 
--for divisível por 100 — a menos que também seja divisível por 400. Nomeie as três condições em 
--where e monte a expressão final a partir delas.

bissexto :: Int -> Bool
bissexto ano = divisivel400 || (divisivel4 && not divisivel100)
   where divisivel400 = mod ano 400 == 0
         divisivel100 = mod ano 100 == 0
         divisivel4 = mod ano 4 == 0

--EX 5 Defina somaImpares :: Int -> Int, que devolve a soma dos n primeiros números ímpares.
--Para n = 0 o resultado é 0.

somaImpares :: Int -> Int
somaImpares 0 = 0
somaImpares numero =( numero*2 -1 ) + somaImpares (numero -1)
-- 3 = 5 + 3  +1 
-- 4= 7 + 5 + 3  +1 

--EX 6 Defina somaDigitos :: Int -> Int, que soma os dígitos de um inteiro não negativo.
somaDigitos :: Int -> Int
somaDigitos 0 = 0
somaDigitos digitos = somaDigitos (div digitos 10) + (mod digitos 10)
-- 47 = 11
-- 123 
--EX 7 Defina contaDigitos :: Int -> Int, que conta quantos dígitos tem um inteiro não negativo.
-- O número 0 tem um dígito.

contaDigitos :: Int -> Int
contaDigitos digitos
           | digitos < 10 = 1
           | otherwise = 1 + contaDigitos (div digitos 10)

-- EX 8 Defina mediaDigitos :: Int -> Double, que devolve a média aritmética dos dígitos de um
-- inteiro positivo. Reaproveite os dois exercícios anteriores — não escreva recursão nenhuma aqui.

mediaDigitos :: Int -> Double
mediaDigitos digito =  fromIntegral (somaDigitos digito) / fromIntegral (contaDigitos digito)

--EX 09 Defina somaDivisoresProprios :: Int -> Int, que soma todos os divisores de n
--menores que o próprio n. Use auxiliar recursiva no where.

somaDivisoresProprios :: Int -> Int
somaDivisoresProprios numero = testarDivisao (numero -1)
   where 
      testarDivisao 0 = 0
      testarDivisao valorPassado
                               | ( mod numero valorPassado ) == 0 = valorPassado + (testarDivisao (valorPassado -1) )
                               | otherwise = testarDivisao (valorPassado -1)

--EX 10 Defina ehPerfeito :: Int -> Bool reaproveitando o exercício anterior. Um número é
--perfeito quando ele é igual à soma dos seus divisores próprios.

ehPerfeito :: Int -> Bool
ehPerfeito numero
                | numero == somaDivisoresProprios numero = True
                | otherwise = False



