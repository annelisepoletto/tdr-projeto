# Junta a produção ao cadastro e calcula a produção relativa

Junta a produção ao cadastro e calcula a produção relativa

## Usage

``` r
juntar_cadastro(producao, cadastro = ler_cadastro())
```

## Arguments

- producao:

  Tabela de produção no formato longo, contendo código, ano, mês e
  quantidade de mel.

- cadastro:

  Tabela com as informações cadastrais das unidades. Por padrão, utiliza
  o cadastro incluído em inst/extdata.

## Value

Tabela integrada com as informações cadastrais e a produção relativa por
colmeia.

## Examples

``` r
producao <- empilhar_anos()
dados_completos <- juntar_cadastro(producao)
head(dados_completos)
#> Boletim: 1 unidades, 1 anos e 1 meses sem registro.
#> # A tibble: 6 x 8
#>   codigo   ano mes     mel nome                    florada colmeias mel_relativo
#>   <chr>  <int> <fct> <dbl> <chr>                   <chr>      <int>        <dbl>
#> 1 AP01    2023 jan    965. "Api\u00e1rio Primaver~ Laranj~      268        3.60 
#> 2 AP01    2023 fev     NA  "Api\u00e1rio Primaver~ Laranj~      268       NA    
#> 3 AP01    2023 mar    585. "Api\u00e1rio Primaver~ Laranj~      268        2.18 
#> 4 AP01    2023 abr    296. "Api\u00e1rio Primaver~ Laranj~      268        1.10 
#> 5 AP01    2023 mai    175  "Api\u00e1rio Primaver~ Laranj~      268        0.653
#> 6 AP01    2023 jun    131. "Api\u00e1rio Primaver~ Laranj~      268        0.488
```
