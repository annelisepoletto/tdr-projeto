# Localiza um arquivo de dados incluído no pacote

Localiza um arquivo de dados incluído no pacote

## Uso

``` r
caminho_extdata(arquivo)
```

## Argumentos

- arquivo:

  Nome do arquivo localizado em inst/extdata.

## Valor

Caminho completo do arquivo solicitado.

## Exemplos

``` r
caminho_extdata("cadastro.csv")
#> [1] "/home/runner/work/_temp/Library/boletim/extdata/cadastro.csv"
caminho_extdata("LEIA-ME.txt")
#> [1] "/home/runner/work/_temp/Library/boletim/extdata/LEIA-ME.txt"
```
