# Localiza um arquivo de dados incluído no pacote

Localiza um arquivo de dados incluído no pacote

## Usage

``` r
caminho_extdata(arquivo)
```

## Arguments

- arquivo:

  Nome do arquivo localizado em inst/extdata.

## Value

Caminho completo do arquivo solicitado.

## Examples

``` r
caminho_extdata("cadastro.csv")
#> [1] "/home/runner/work/_temp/Library/boletim/extdata/cadastro.csv"
caminho_extdata("LEIA-ME.txt")
#> [1] "/home/runner/work/_temp/Library/boletim/extdata/LEIA-ME.txt"
```
