# Lê o arquivo de cadastro das unidades produtoras

Lê o arquivo de cadastro das unidades produtoras

## Uso

``` r
ler_cadastro(caminho = caminho_extdata("cadastro.csv"))
```

## Argumentos

- caminho:

  Caminho do arquivo cadastro.csv. Por padrão, utiliza o arquivo
  incluído em inst/extdata.

## Valor

Tabela com as informações cadastrais das unidades.

## Exemplos

``` r
cadastro <- ler_cadastro()
head(cadastro)
#> # A tibble: 6 × 4
#>   codigo nome                  florada    colmeias
#>   <chr>  <chr>                 <chr>         <int>
#> 1 AP01   Apiário Primavera     Laranjeira      268
#> 2 AP02   Apiário Três Irmãos   Laranjeira      299
#> 3 AP03   Apiário Boa Esperança Silvestre       274
#> 4 AP04   Apiário Capão Alto    Eucalipto        71
#> 5 AP05   Apiário Monte Alegre  Silvestre       133
#> 6 AP06   Apiário Bela Vista    Laranjeira       82
```
