# Lê o arquivo de cadastro das unidades produtoras

Lê o arquivo de cadastro das unidades produtoras

## Usage

``` r
ler_cadastro(caminho = caminho_extdata("cadastro.csv"))
```

## Arguments

- caminho:

  Caminho do arquivo cadastro.csv. Por padrão, utiliza o arquivo
  incluído em inst/extdata.

## Value

Tabela com as informações cadastrais das unidades.

## Examples

``` r
cadastro <- ler_cadastro()
head(cadastro)
#> # A tibble: 6 x 4
#>   codigo nome                                 florada    colmeias
#>   <chr>  <chr>                                <chr>         <int>
#> 1 AP01   "Api\u00e1rio Primavera"             Laranjeira      268
#> 2 AP02   "Api\u00e1rio Tr\u00eas Irm\u00e3os" Laranjeira      299
#> 3 AP03   "Api\u00e1rio Boa Esperan\u00e7a"    Silvestre       274
#> 4 AP04   "Api\u00e1rio Cap\u00e3o Alto"       Eucalipto        71
#> 5 AP05   "Api\u00e1rio Monte Alegre"          Silvestre       133
#> 6 AP06   "Api\u00e1rio Bela Vista"            Laranjeira       82
```
