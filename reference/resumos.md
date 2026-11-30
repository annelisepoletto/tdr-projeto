# Resumos da produção de mel

Conjunto de funções para resumir a produção de mel por unidade
produtora, categoria de florada, ano e sazonalidade.

## Usage

``` r
resumir_unidade(dados)

resumir_categoria(dados)

resumir_categoria_ano(dados)

resumir_sazonalidade(dados)

resumir_extremos_sazonalidade(dados)

resumir_media_anual(dados)

calcular_variacao_anual(dados)

resumir_media_categoria(dados)
```

## Arguments

- dados:

  Base de dados de produção de mel.

## Value

As funções retornam tabelas com diferentes resumos da produção e da
produtividade relativa.

## Details

Os meses sem registro de produção são representados por NA, conforme a
indicação "-" nos arquivos originais. Esses valores não são substituídos
por zero, pois a ausência de registro não significa ausência de
produção.

Nos cálculos de produção total, os valores NA são ignorados. Nas médias
de produtividade relativa, são considerados somente os registros
disponíveis. A quantidade de meses sem registro é contabilizada
separadamente na conferência anual.
