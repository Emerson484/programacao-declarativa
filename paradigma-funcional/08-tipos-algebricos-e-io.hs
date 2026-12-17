-- Nome: [Emerson Jesus Silveira]
-- Matricula: [202411291]
-- LAB08

--EX 1 — Estoque
data Categoria = Alimento | Limpeza | Higiene
 deriving (Show, Eq)
-- (nome, categoria, quantidade, preco unitario em centavos)
type Produto = (String, Categoria, Int, Int)
estoque :: [Produto]
estoque = [ ("arroz", Alimento, 20, 550)
           , ("feijao", Alimento, 4, 800)
           , ("detergente", Limpeza, 15, 250)
           , ("sabao", Limpeza, 3, 1200)
           , ("sabonete", Higiene, 30, 180)
           , ("pasta", Higiene, 2, 600) ]

--(a) Defina valorTotal :: [Produto] -> Int, o valor do estoque inteiro (quantidade × preço, somado).
valorTotal :: [Produto] -> Int
valorTotal [] = 0
valorTotal ( (_,_,quantidade,valor): t ) = quantidade*valor + valorTotal t

--(b) Defina daCategoria :: Categoria -> [Produto] -> [String], os nomes dos produtos de uma categoria.
daCategoria :: Categoria -> [Produto] -> [String]
daCategoria _ [] = []
daCategoria categoriaEscolhida ( (nomeProduto,categoria,_,_) : t)
                                                       | categoriaEscolhida == categoria = nomeProduto : daCategoria categoriaEscolhida t
                                                       | otherwise = daCategoria categoriaEscolhida t

--   o ++ é usado para listas do mesmo tipo e nao pode juntar String (nomeProduto) com [String] (caso base)

-- (c) Defina aRepor :: Int -> [Produto] -> [(String, Int)]: dado um estoque mínimo, retorna os pares
--(nome, quantas unidades faltam) dos produtos abaixo do mínimo.

aRepor :: Int -> [Produto] -> [(String, Int)]
aRepor _ [] = []
aRepor minimo ( (nome,_,qtd,valor) :t )
                                      | qtd < minimo = [(nome, minimo - qtd)] ++ aRepor minimo t
                                      | otherwise = aRepor minimo t

-- (d) Defina categorias :: [Categoria], com todas as categorias, e use-a em resumo :: [Produto] ->
-- [(Categoria, Int)], que dá a quantidade total de unidades de cada categoria.

categorias :: [Categoria]
categorias = [Alimento,Limpeza,Higiene]


aux :: Categoria -> [Produto] -> Int
aux categoria produtos = sum [ quantidade | (_,categoria2,quantidade,_) <- produtos, categoria == categoria2 ]

resumo :: [Produto] -> [(Categoria, Int)]
resumo produtos = [ (categoria, aux categoria produtos) | categoria <- categorias ]

--(e) Ordenação polimórfica por inserção (não use sort):
-- defina insere, que recebe uma função f, um produto x e uma lista já ordenada pelos valores de f sobre x, e
--coloca x na posição certa;

insere :: Ord b => (a -> b) -> a -> [a] -> [a]
insere f x [] = [x]
insere f x (h:t)
               | f x <= f h = x : h : t
               | otherwise = h : insere f x t

-- defina ordenaPor, que ordena uma lista em ordem crescente dos valores de f, usando insere;
ordenaPor :: Ord b => (a -> b) -> [a] -> [a]
ordenaPor _ [] = []
ordenaPor f (h:t) = insere f h (ordenaPor f t)

-- use ordenaPor e uma lambda para definir porValor :: [Produto] -> [Produto], que retorna o estoque em
--ordem crescente de valor em estoque (quantidade × preço).
porValor :: [Produto] -> [Produto]
porValor produtos = ordenaPor ( \(_,_,qtd,valor) -> qtd*valor )  produtos


--porValor [(Sabao, 3), (Arroz, 20), (Pasta, 2)] obs: considerando apenas o valor
--ordenaPor f [(Sabao, 3), (Arroz, 20), (Pasta, 2)]
--1. chamada:  insere f (Sabao, 3) (ordenaPor (Arroz, 20), (Pasta, 2) )
--2. chamada:  insere f (Arroz, 20) (ordenaPor ( (Pasta, 2):[] )
--3. chamada:  insere f (Pasta, 2) (ordenaPor [] )
--4. chamada:  insere f [] = [] obs: so a partir disso o insere começa a ser calculado

--retorno
--3. chamada:  insere f (Pasta, 2) [] caso base e retorna [(Pasta, 2)] 
--2. chamada:  insere f (Arroz, 20) [(Pasta, 2)]  falso retorna [(Pasta, 2)] : [(Arroz, 20)]
--1. chamada:  insere f (Sabao, 3) [(Pasta, 2),(Arroz, 20)] falso retorna (Pasta, 2): insere (Sabao, 3) (Arroz, 20) depois verdadeiro (Sabao, 3):[(Arroz, 20)]
-- e retorna por fim (Pasta, 2): (Sabao, 3):[(Arroz, 20)] = [(Pasta, 2), (Sabao, 3),[(Arroz, 20)] 


--EX 2 — Conta bancária

data Movimento = Deposito Int | Saque Int
 deriving Show

--(a) Defina valor :: Movimento -> Int, positivo para depósito e negativo para saque.
valor :: Movimento -> Int
valor (Deposito quantidade) = quantidade
valor (Saque quantidade) = -quantidade

--(b) Defina saldo :: [Movimento] -> Int.
saldo :: [Movimento] -> Int
saldo [] = 0
saldo (h:t ) = valor h + saldo t

-- (c) Defina ehSaque :: Movimento -> Bool e use-a para definir totalSacado :: [Movimento] -> Int e quantosSaques :: [Movimento] -> Int;
ehSaque :: Movimento -> Bool
ehSaque movimento = if valor movimento < 0 then True else False

totalSacado :: [Movimento] -> Int
totalSacado [] = 0
totalSacado (movimento:t)
                        | ehSaque movimento == True = -(valor movimento) + totalSacado t -- o menos é para tirar o sinal de negativo
                        | otherwise = totalSacado t

quantosSaques :: [Movimento] -> Int
quantosSaques [] = 0
quantosSaques (movimento:t)
                          | ehSaque movimento == True = 1 + quantosSaques t
                          | otherwise = quantosSaques t

--(d) Defina extrato :: [Movimento] -> [String], com uma linha por movimento:
--ex: "+100" para um depósito de 100, "-30" para um saque de 30.

extrato :: [Movimento] -> [String]
extrato [] = []
extrato (movimento:t)
                    | ehSaque movimento == True = show ( valor movimento ) : extrato t
                    | otherwise = ( "+" ++ show ( valor movimento )  ): extrato t

--string + lista de string usar :


--EX 3 — Caixa interativo
--(a) Defina converte :: String -> Movimento, que transforma "d 100" em Deposito 100 e "s 30" em Saque
-- 30. Dica: use words.
converte :: String -> Movimento
converte frase
             | operacao == "d" = Deposito (read valor)
             | otherwise = Saque (read valor)
     where
     [operacao,valor] = words frase

--(b) Defina lerMovimentos :: IO [Movimento], que lê linhas terminal (“d valor”, “s valor”) até o usuário digitar fim.
lerMovimentos :: IO [Movimento]
lerMovimentos  = do
  linha <- getLine
  if linha == "fim" then return [] 
  else do
   let movimentoAtual = converte linha
   restoDaLista <- lerMovimentos
   return (movimentoAtual :  restoDaLista)

--(c) Defina a função pura relatorio :: [Movimento] -> String, com o extrato (uma linha por movimento) e o saldo na última linha.
relatorio :: [Movimento] -> String
relatorio movimentos = unlines (linhasExtrato ++ [linhaValor] )
  where linhasExtrato = extrato movimentos
        linhaValor = "saldo final " ++ show ( saldo movimentos)

--(d) Defina main :: IO (), que pede os movimentos, lê e mostra o relatório.
main :: IO ()
main = do
  putStrLn "Digite os movimentos ('d valor' ou 's valor', e 'fim' para encerrar):"
  movimentos <- lerMovimentos
  putStrLn "\n--- RELATORIO DA CONTA ---"
  putStrLn (relatorio movimentos)