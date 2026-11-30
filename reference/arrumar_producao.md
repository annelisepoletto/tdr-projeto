# Transforma a produção mensal para o formato longo

Transforma a produção mensal para o formato longo

## Usage

``` r
arrumar_producao(dados)
```

## Arguments

- dados:

  Tabela de produção anual no formato largo, contendo o código da
  unidade, o ano e os doze meses.

## Value

Tabela com uma linha por unidade, ano e mês, com os meses organizados em
ordem cronológica.

## Examples

``` r
dados <- ler_producao()
dados$ano <- 2023L
arrumar_producao(dados)
#> # A tibble: 96 x 4
#>    codigo   ano mes     mel
#>    <chr>  <int> <fct> <dbl>
#>  1 AP01    2023 jan    965.
#>  2 AP01    2023 fev     NA 
#>  3 AP01    2023 mar    585.
#>  4 AP01    2023 abr    296.
#>  5 AP01    2023 mai    175 
#>  6 AP01    2023 jun    131.
#>  7 AP01    2023 jul    127.
#>  8 AP01    2023 ago    229.
#>  9 AP01    2023 set    533.
#> 10 AP01    2023 out   1002.
#> # i 86 more rows
```
