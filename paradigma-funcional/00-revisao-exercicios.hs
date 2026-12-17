--1. Elaborar uma função para calcular a área de um triângulo.
area :: Double -> Double -> Double
area base altura = (base*altura)/2

--2. Elaborar uma função que recebe três inteiros e retorna o menor.
menorInteiro :: Int -> Int -> Int -> Int
menorInteiro n1 n2 n3 
                       | n1 <= n2 && n1 <= n3 = n1
                       | n2 <= n1 && n2 <= n3 = n2
                       | otherwise            = n3

--3. Elaborar uma função que recebe quatro inteiros e verica se todos são iguais.
ehIgual :: Int -> Int -> Int -> Int -> Bool
ehIgual n1 n2 n3 n4 = if  n1==n2 && n1==n3 && n1==n4 then True
                      else False

--4. Elaborar uma função que receba três inteiros e verique se os três são diferentes.
ehDiferente :: Int -> Int -> Int -> Bool
ehDiferente n1 n2 n3 = if  n1 /= n2 && n1 /= n3  && n2 /= n3 then True
                      else False

--5. Elaborar uma função que receba quatro números e devolva a média ponderada, sabendo-se que os pesos são respectivamente 1,2,3 e 4.
mediaPonderada :: Double -> Double -> Double -> Double -> Double
mediaPonderada n1 n2 n3 n4 = (1*n1 + 2*n2 + 3*n3 + 4*n4)/10

--6. Elaborar uma função que calcule do desconto de 20% do preço de um produto

calcularDesconto :: Double -> Double
calcularDesconto precoProduto = 0.8*precoProduto

--7. Elaborar uma função para calcular o XOR (ou exclusivo).
xor :: Bool -> Bool -> Bool
xor portaA portaB = if portaA /= portaB then True
                    else False

--8. Elaborar uma função para entrar com a razão de uma progressão arit-
--mética e o valor do primeiro termo. Devolver o décimo termo da série.

pa :: Int -> Int -> Int
pa razao primeiroTermo = primeiroTermo + 9*razao

--9. Elaborar uma função para receber um número e informar se ele é posi-
--tivo, negativo ou nulo.

verificarValor :: Int -> String
verificarValor numero
                    | numero > 0 = "positivo"
                    | numero < 0 = "negativo"
                    |  otherwise = "nulo"

--10. Elaborar uma função para calcular o NAND (negação do AND).
nand :: Bool -> Bool -> Bool
nand portaA portaB = if portaA == True && portaB == True then False
                     else  True
