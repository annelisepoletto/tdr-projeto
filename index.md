# boletim

O pacote `boletim` reúne dados simulados de produção de mel e funções
para organizar, explorar e resumir a produção ao longo do tempo. Permite
analisar a produção por unidade produtora, categoria e ano, além de
investigar padrões sazonais e variações anuais.

## Instalação

Você pode instalar a versão de desenvolvimento diretamente do GitHub:

``` r

# install.packages("pak")
pak::pak("annelisepoletto/tdr-projeto")
```

## Exemplo de uso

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

O conjunto `DATASET` contém registros simulados de produção de mel de
diferentes unidades produtoras, ao longo dos anos de 2023 a 2025.

Os dados incluem informações sobre unidade produtora, ano, mês,
quantidade de mel produzido, categoria, número de colmeias e produção
relativa por colmeia.

## Análise

Para consultar uma análise exploratória com exemplos de utilização das
funções do pacote, acesse a vignette:

``` r

vignette("analise-producao-mel", package = "boletim")
```

## Autoria

Desenvolvido por Annelise Poletto.
