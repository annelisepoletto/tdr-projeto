# Análise da Produção de Mel

``` r

library(boletim)
```

## Introdução

Este documento apresenta uma análise exploratória da produção de mel de
diferentes unidades produtoras ao longo dos anos de 2023, 2024 e 2025.

A análise utiliza o conjunto de dados `DATASET`, disponibilizado no
pacote `boletim`, que reúne informações sobre a produção mensal de mel,
as características das unidades produtoras e a produtividade relativa ao
número de colmeias.

O objetivo é explorar a distribuição da produção entre as unidades,
comparar os resultados por categoria de florada e ano, além de
investigar padrões sazonais da produtividade. \## Conhecendo a base de
dados

O conjunto de dados `DATASET` contém informações mensais sobre a
produção de mel das unidades produtoras nos anos de 2023, 2024 e 2025.

Cada linha representa uma unidade produtora em determinado mês e ano. A
base inclui informações sobre o código e o nome da unidade, a categoria
de florada, o número de colmeias, a quantidade de mel produzida e a
produtividade relativa ao número de colmeias.

A seguir, apresentamos as primeiras observações da base.

``` r

head(DATASET)
#>   codigo  ano mes   mel                     nome    florada colmeias
#> 1   AP01 2023 jan 965.3 Api<U+00E1>rio Primavera Laranjeira      268
#> 2   AP01 2023 fev    NA Api<U+00E1>rio Primavera Laranjeira      268
#> 3   AP01 2023 mar 585.2 Api<U+00E1>rio Primavera Laranjeira      268
#> 4   AP01 2023 abr 295.8 Api<U+00E1>rio Primavera Laranjeira      268
#> 5   AP01 2023 mai 175.0 Api<U+00E1>rio Primavera Laranjeira      268
#> 6   AP01 2023 jun 130.7 Api<U+00E1>rio Primavera Laranjeira      268
#>   mel_relativo
#> 1    3.6018657
#> 2           NA
#> 3    2.1835821
#> 4    1.1037313
#> 5    0.6529851
#> 6    0.4876866
```

Podemos também verificar a estrutura e os tipos das variáveis:

``` r

str(DATASET)
#> Classes 'tbl_df', 'tbl' and 'data.frame':    288 obs. of  8 variables:
#>  $ codigo      : chr  "AP01" "AP01" "AP01" "AP01" ...
#>  $ ano         : int  2023 2023 2023 2023 2023 2023 2023 2023 2023 2023 ...
#>  $ mes         : Factor w/ 12 levels "jan","fev","mar",..: 1 2 3 4 5 6 7 8 9 10 ...
#>  $ mel         : num  965 NA 585 296 175 ...
#>  $ nome        : chr  "Api<U+00E1>rio Primavera" "Api<U+00E1>rio Primavera" "Api<U+00E1>rio Primavera" "Api<U+00E1>rio Primavera" ...
#>  $ florada     : chr  "Laranjeira" "Laranjeira" "Laranjeira" "Laranjeira" ...
#>  $ colmeias    : int  268 268 268 268 268 268 268 268 268 268 ...
#>  $ mel_relativo: num  3.602 NA 2.184 1.104 0.653 ...
```

### Produção anual

Para verificar a produção registrada em cada ano, utilizamos a função
[`conferir_producao()`](https://annelisepoletto.github.io/tdr-projeto/reference/conferir_producao.md),
desenvolvida no pacote `boletim`.

Essa função resume o número de registros, a quantidade de unidades
produtoras, os meses sem registro de produção e o total de mel produzido
em cada ano.

``` r

conferir_producao(DATASET)
#> # A tibble: 3 x 5
#>     ano linhas unidades meses_sem_registro soma_valores_registrados
#>   <int>  <int>    <int>              <int>                    <dbl>
#> 1  2023     96        8                  3                   49027.
#> 2  2024     96        8                  5                   50212.
#> 3  2025     96        8                  2                   50214.
```

### Produção por categoria de florada

As unidades produtoras estão classificadas de acordo com a categoria de
florada. Essa classificação permite comparar a quantidade de mel
produzida entre os diferentes grupos.

A função
[`resumir_categoria()`](https://annelisepoletto.github.io/tdr-projeto/reference/resumos.md)
apresenta um resumo da produção por categoria.

``` r

resumir_categoria(DATASET)
#> # A tibble: 3 x 3
#>   florada    producao_total producao_relativa
#>   <chr>               <dbl>             <dbl>
#> 1 Eucalipto          43057.             0.288
#> 2 Laranjeira         46957              0.314
#> 3 Silvestre          59440.             0.398
```

### Produção por categoria e ano

Além de comparar a produção total entre as categorias de florada, é
importante observar como essa produção se comportou ao longo dos anos.

A função
[`resumir_categoria_ano()`](https://annelisepoletto.github.io/tdr-projeto/reference/resumos.md)
permite analisar a produção de cada categoria separadamente em 2023,
2024 e 2025.

``` r

resumir_categoria_ano(DATASET)
#> # A tibble: 9 x 4
#>     ano florada    producao_total producao_relativa
#>   <int> <chr>               <dbl>             <dbl>
#> 1  2023 Eucalipto          14187              0.289
#> 2  2023 Laranjeira         15600.             0.318
#> 3  2023 Silvestre          19240              0.392
#> 4  2024 Eucalipto          14200.             0.283
#> 5  2024 Laranjeira         16031.             0.319
#> 6  2024 Silvestre          19981.             0.398
#> 7  2025 Eucalipto          14671.             0.292
#> 8  2025 Laranjeira         15326.             0.305
#> 9  2025 Silvestre          20218.             0.403
```

### Sazonalidade da produtividade

A produção de mel pode variar ao longo dos meses em função das condições
de florada. Para investigar esse comportamento, analisamos a
produtividade relativa média mensal, considerando os registros
disponíveis em cada ano.

A função
[`resumir_sazonalidade()`](https://annelisepoletto.github.io/tdr-projeto/reference/resumos.md)
calcula a média da produtividade relativa por mês e ano.

``` r

resumir_sazonalidade(DATASET)
#> # A tibble: 36 x 3
#>      ano mes   media_relativa
#>    <int> <fct>          <dbl>
#>  1  2023 jan            3.92 
#>  2  2023 fev            3.15 
#>  3  2023 mar            2.18 
#>  4  2023 abr            1.26 
#>  5  2023 mai            0.728
#>  6  2023 jun            0.486
#>  7  2023 jul            0.493
#>  8  2023 ago            0.936
#>  9  2023 set            2.13 
#> 10  2023 out            3.92 
#> # i 26 more rows
```

### Meses de menor e maior produtividade

A partir da produtividade relativa média mensal, podemos identificar os
meses que apresentaram os menores e os maiores valores em cada ano.

A função
[`resumir_extremos_sazonalidade()`](https://annelisepoletto.github.io/tdr-projeto/reference/resumos.md)
permite localizar esses períodos e comparar o comportamento sazonal da
produtividade entre os anos analisados.

``` r

resumir_extremos_sazonalidade(
  resumir_sazonalidade(DATASET)
)
#> # A tibble: 6 x 4
#>     ano mes   media_relativa classificacao     
#>   <int> <fct>          <dbl> <chr>             
#> 1  2023 jun            0.486 "Menor m\u00e9dia"
#> 2  2023 nov            5.03  "Maior m\u00e9dia"
#> 3  2024 jun            0.483 "Menor m\u00e9dia"
#> 4  2024 nov            5.17  "Maior m\u00e9dia"
#> 5  2025 jun            0.495 "Menor m\u00e9dia"
#> 6  2025 dez            5.13  "Maior m\u00e9dia"
```

### Produtividade relativa média anual

A produtividade relativa permite comparar a produção de mel considerando
o número de colmeias de cada unidade produtora.

Para avaliar o comportamento geral da produtividade ao longo dos anos,
calculamos a média anual da produtividade relativa, considerando os
registros disponíveis.

``` r

resumir_media_anual(DATASET)
#> # A tibble: 3 x 2
#>     ano media_relativa
#>   <int>          <dbl>
#> 1  2023           2.41
#> 2  2024           2.48
#> 3  2025           2.47
```

### Variação da produtividade entre 2023 e 2025

Para avaliar a mudança da produtividade relativa ao longo do período
analisado, comparamos a média de 2023 com a média de 2025.

A função
[`calcular_variacao_anual()`](https://annelisepoletto.github.io/tdr-projeto/reference/resumos.md)
calcula a variação percentual entre esses dois anos.

``` r

calcular_variacao_anual(
  resumir_media_anual(DATASET)
)
#> # A tibble: 1 x 3
#>   media_2023 media_2025 variacao_percentual
#>        <dbl>      <dbl>               <dbl>
#> 1       2.41       2.47                2.65
```

### Produtividade média por categoria de florada

Por fim, comparamos a produtividade relativa média entre as categorias
de florada. Essa análise permite identificar quais categorias apresentam
maior produtividade média, considerando o número de colmeias.

A função
[`resumir_media_categoria()`](https://annelisepoletto.github.io/tdr-projeto/reference/resumos.md)
calcula a produtividade relativa média para cada categoria.

``` r

resumir_media_categoria(DATASET)
#> # A tibble: 3 x 2
#>   florada    media_relativa
#>   <chr>               <dbl>
#> 1 Laranjeira           2.46
#> 2 Eucalipto            2.45
#> 3 Silvestre            2.45
```
