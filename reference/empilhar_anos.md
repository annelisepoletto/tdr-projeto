# Empilha os três arquivos anuais de produção

Empilha os três arquivos anuais de produção

## Usage

``` r
empilhar_anos(
  caminhos = c(caminho_extdata("mel_2023.csv"), caminho_extdata("mel_2024.csv"),
    caminho_extdata("mel_2025.csv"))
)
```

## Arguments

- caminhos:

  Vetor com os caminhos dos três arquivos anuais de produção. Por
  padrão, utiliza os arquivos incluídos em inst/extdata.

## Value

Tabela com a produção dos três anos no formato longo, com uma linha por
unidade, ano e mês.

## Examples

``` r
dados <- empilhar_anos()
head(dados)
#> Boletim: 1 unidades, 1 anos e 1 meses sem registro.
#> # A tibble: 6 x 4
#>   codigo   ano mes     mel
#>   <chr>  <int> <fct> <dbl>
#> 1 AP01    2023 jan    965.
#> 2 AP01    2023 fev     NA 
#> 3 AP01    2023 mar    585.
#> 4 AP01    2023 abr    296.
#> 5 AP01    2023 mai    175 
#> 6 AP01    2023 jun    131.
```
