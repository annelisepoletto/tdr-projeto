# boletim

O pacote **boletim** reúne dados simulados de produção de mel e funções
para organizar, explorar e resumir a produção ao longo do tempo. Permite
analisar a produção por unidade produtora, categoria e ano, além de
investigar padrões sazonais e variações anuais.

[![R-CMD-check](https://github.com/annelisepoletto/tdr-projeto/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/annelisepoletto/tdr-projeto/actions/workflows/R-CMD-check.yaml)
[![pkgdown](https://github.com/annelisepoletto/tdr-projeto/actions/workflows/pkgdown.yaml/badge.svg)](https://github.com/annelisepoletto/tdr-projeto/actions/workflows/pkgdown.yaml)

**Site de documentação:**
<https://annelisepoletto.github.io/tdr-projeto/>

## Instalação

A versão 0.1.0 pode ser instalada diretamente do GitHub utilizando o
pacote `pak`:

``` r

# install.packages("pak")
pak::pak("annelisepoletto/tdr-projeto@v0.1.0")
```

## Exemplo de uso

Após instalar o pacote, carregue a biblioteca e utilize as funções
disponíveis para explorar os dados:

``` r

library(boletim)

# Visualizar os dados de produção
head(DATASET)

# Conferir a produção anual
conferir_producao(DATASET)

# Resumir a produção por categoria
resumir_categoria(DATASET)

# Explorar a sazonalidade da produção
resumir_sazonalidade(DATASET)
```

## Dados

O conjunto `DATASET` contém 288 registros de produção mensal de oito
unidades produtoras, distribuídos entre os anos de 2023, 2024 e 2025.
Cada linha representa uma unidade produtora em determinado mês e ano.

Os dados utilizados são fornecidos junto ao pacote, no diretório
`inst/extdata`, em arquivos CSV contendo o cadastro das unidades
produtoras e os registros anuais de produção (`mel_2023.csv`,
`mel_2024.csv` e `mel_2025.csv`). O arquivo `LEIA-ME.txt` apresenta
informações complementares sobre a estrutura dos dados e os registros de
produção.

As variáveis disponíveis incluem identificação da unidade produtora,
ano, mês, quantidade de mel produzido, categoria de florada, número de
colmeias e produção relativa por colmeia.

Os meses sem registro são representados por `NA` e não são substituídos
por zero, pois a ausência de informação não significa necessariamente
ausência de produção.

## Documentação e análise

A documentação completa das funções, dos dados e dos métodos da classe
`boletim` está disponível no site:

<https://annelisepoletto.github.io/tdr-projeto/>

Uma análise exploratória com exemplos de utilização das funções do
pacote está disponível na vinheta:

[Análise da produção de
mel](https://annelisepoletto.github.io/tdr-projeto/articles/analise-producao-mel-quarto.html)

Para consultar as vinhetas após a instalação:

``` r

browseVignettes("boletim")
```

## Testes e qualidade do pacote

O pacote possui testes automatizados desenvolvidos com `testthat`,
organizados em arquivos específicos para as funções de leitura,
transformação, resumo dos dados, conjunto de dados e métodos da classe
S3.

A cobertura dos testes, medida com o pacote `covr`, foi de **100%**.

Na verificação local com `devtools::check()`, realizada em R 4.4.2,
foram obtidos os seguintes resultados:

- 0 erros;
- 0 avisos;
- 1 NOTE.

A única NOTE foi referente à mensagem `unable to verify current time`,
ocasionada pela impossibilidade de o ambiente de execução verificar o
horário atual. Essa observação não indicou problemas de sintaxe,
dependências, documentação, testes ou funcionamento do pacote.

A integração contínua é realizada pelo GitHub Actions, com o workflow
`R-CMD-check`, que executa a verificação do pacote em cinco
configurações de sistema operacional e versão do R. O workflow `pkgdown`
realiza a construção e publicação automática do site de documentação a
cada envio à branch `main`.

## Uso de ferramentas de inteligência artificial

Durante o desenvolvimento deste projeto, foi utilizado o **ChatGPT, da
OpenAI**, como ferramenta de apoio à programação e à documentação.

A ferramenta foi utilizada para auxiliar na compreensão e revisão de
trechos de código em R, elaboração e organização dos testes
automatizados, documentação das funções, construção da vinheta,
configuração dos workflows de integração contínua e resolução de
problemas encontrados durante o desenvolvimento.

As sugestões foram analisadas e revisadas, e os códigos e resultados
foram conferidos por meio de execução no R, testes automatizados com
`testthat`, medição de cobertura com `covr`, verificação do pacote com
`devtools::check()` e execução dos workflows no GitHub Actions. A
utilização da ferramenta não substituiu a análise crítica e a validação
dos resultados pela autora.

## Autoria

Desenvolvido por **Annelise Poletto**.
