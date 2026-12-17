# λ Programação Declarativa

Exercícios da disciplina de **Programação Declarativa** do curso de Ciência da Computação da **UESB**.

No paradigma declarativo, o programa descreve **o que** deve ser calculado, e não **como** calcular passo a passo. A disciplina cobre os dois ramos principais desse paradigma:

| Pasta | Paradigma | Linguagem |
|---|---|---|
| [`paradigma-funcional`](paradigma-funcional) | Funcional: funções puras, recursão, imutabilidade | Haskell |
| [`paradigma-logico`](paradigma-logico) | Lógico: fatos, regras e consultas | Prolog |

Cada arquivo traz o enunciado dos exercícios em comentários, seguido da solução.

---

## ⚙️ Pré-requisitos

| Ferramenta | Para quê | Versão testada | Como instalar |
|---|---|---|---|
| [GHCup](https://www.haskell.org/ghcup/) → **GHC / GHCi** | Compilar e rodar o código Haskell (`ghci`) | GHC 9.6.7 | Siga o instalador do site do GHCup. Ele instala o GHC e o GHCi |
| [SWI-Prolog](https://www.swi-prolog.org/download/stable) → **swipl** | Rodar o código Prolog | SWI-Prolog 9.3.34 | Baixe o instalador do seu sistema no site oficial |
| [Git](https://git-scm.com/downloads) | Clonar o repositório | qualquer | Baixe no site oficial |

Para conferir se está tudo instalado, rode no terminal:

```bash
ghc --version
swipl --version
git --version
```

> No Windows, se `swipl` não for reconhecido, marque a opção de **adicionar ao PATH** durante a instalação do SWI-Prolog ou abra os arquivos pelo atalho do programa.

**Clonar o repositório:**

```bash
git clone https://github.com/Emerson484/programacao-declarativa.git
cd programacao-declarativa
```

---

## Paradigma funcional (Haskell)

| Arquivo | Assuntos |
|---|---|
| `00-revisao-exercicios.hs` | Funções simples, condicionais e operadores lógicos |
| `01-primeiros-passos.hs` | Definição de funções e composição no GHCi |
| `02-funcoes-basicas.hs` | Tipos numéricos, guardas e funções com vários argumentos |
| `03-definicoes-locais-where.hs` | Definições locais com `where` |
| `04-listas-e-recursao.hs` | Casamento de padrões e recursão em listas |
| `05-compreensao-de-listas.hs` | Compreensão de listas, `zip` e `filter` |
| `06-funcoes-polimorficas.hs` | Funções polimórficas sobre listas e pares |
| `07-listas-infinitas-e-modulos.hs` + `Texto.hs` | Avaliação preguiçosa, listas infinitas e criação de módulos |
| `08-tipos-algebricos-e-io.hs` | `data`, `type` e entrada e saída com `IO` |

**Como rodar:**

```bash
cd paradigma-funcional
ghci 04-listas-e-recursao.hs
```

Dentro do GHCi, chame qualquer função definida no arquivo. Use `:r` para recarregar depois de editar e `:q` para sair.

## Paradigma lógico (Prolog)

| Arquivo | Assuntos |
|---|---|
| `01-fatos-e-regras.pl` | Base de fatos e regras simples |
| `02-recursao.pl` | Recursão sobre relações (pré-requisitos) e com números |
| `03-listas.pl` | Recursão em listas: penúltimo, intercalação, palíndromo |
| `04-corte.pl` | Uso do corte (`!`) para controlar o backtracking |
| `05-findall.pl` | Coleta de soluções com `findall` |
| `06-grafos.pl` | Caminhos, custos e busca em grafos |

**Como rodar** (com [SWI-Prolog](https://www.swi-prolog.org/)):

```bash
cd paradigma-logico
swipl 06-grafos.pl
```

Depois, faça consultas no prompt `?-`:

```prolog
?- caminho(a, e, C).
```

Use `;` para ver a próxima resposta, `make.` para recarregar depois de editar e `halt.` para sair.
