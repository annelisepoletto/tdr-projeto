# Lê um arquivo anual de produção de mel

Lê um arquivo anual de produção de mel

## Usage

``` r
ler_producao(caminho = caminho_extdata("mel_2023.csv"))
```

## Arguments

- caminho:

  Caminho do arquivo anual de produção. Por padrão, utiliza
  mel_2023.csv, incluído em inst/extdata.

## Value

Tabela com a produção mensal das unidades.

## Examples

``` r
producao <- ler_producao()
head(producao)
#> # A tibble: 6 x 13
#>   codigo   jan   fev   mar   abr   mai   jun   jul   ago   set   out   nov   dez
#>   <chr>  <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#> 1 AP01    965.   NA   585. 296.  175   131.  127.   229.  533. 1002. 1224. 1137.
#> 2 AP02   1310. 1069.  598. 397.   NA   163.  171.   336.  684. 1256. 1504. 1706.
#> 3 AP03   1050.  772.  477. 330.  168.  113.  129.   228.  494.  927. 1272. 1153.
#> 4 AP04    237.  222.  160.  90.9  56.3  33.9  34.9   62   162   290.  335   311.
#> 5 AP05     NA   429.  361. 168.   95.2  65.6  58.2  146.  277.  525.  817.  659.
#> 6 AP07   1202.  848.  710. 364.  231.  134.  134.   261.  630. 1126. 1472. 1411.
```
