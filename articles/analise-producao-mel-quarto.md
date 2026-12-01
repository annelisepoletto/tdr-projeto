# Análise da Produção de Mel

title: “Análise da Produção de Mel” lang: pt-BR vignette: \> % % % —

## Os dados

O conjunto de dados utilizado nesta análise foi simulado para o login
`annelisepoletto` e tem como tema a produção de mel colhido nos apiários
de uma cooperativa.

A base reúne informações de produção mensal de 9 unidades produtoras
cadastradas, ao longo de 3 anos, de 2023 a 2025.

Embora o cadastro contenha 9 unidades, foram identificadas medições de
produção para apenas 8. A unidade **AP06 — Apiário Bela Vista** não
possui registros de produção no período analisado.

A tabela arrumada contém 288 observações, correspondentes às combinações
de unidade, ano e mês.

### Conferência da produção

A conferência anual apresenta o número de registros, a quantidade de
unidades com medições, os meses sem registro e a soma dos valores
efetivamente registrados.

``` r

conferencia |>
  dplyr::mutate(
    soma_valores_registrados = fmt_num(
      soma_valores_registrados,
      digits = 1
    )
  ) |>
  knitr::kable(
    col.names = c(
      "Ano",
      "Linhas",
      "Unidades",
      "Meses sem registro",
      "Produção total (kg)"
    ),
    caption = "Conferência anual da produção de mel."
  )
```

|  Ano | Linhas | Unidades | Meses sem registro | Produção total (kg) |
|-----:|-------:|---------:|-------------------:|:--------------------|
| 2023 |     96 |        8 |                  3 | 49.027,2            |
| 2024 |     96 |        8 |                  5 | 50.212,1            |
| 2025 |     96 |        8 |                  2 | 50.214,5            |

Conferência anual da produção de mel. {.table .caption-top}

No total, foram identificados 10 meses sem registro de produção.

Essas ausências são representadas por `NA`, conforme a indicação “-” nos
arquivos originais. Os valores não são substituídos por zero, pois a
ausência de registro não significa necessariamente que não houve
produção.

Nas somas, os valores ausentes são ignorados. Nas médias de
produtividade relativa, são considerados somente os registros
disponíveis. A quantidade de meses sem registro é contabilizada
separadamente.

## Sazonalidade

A sazonalidade permite investigar como a produtividade relativa média
varia ao longo dos meses do ano.

Para essa análise, considera-se a média de produção de mel por colmeia,
calculada para cada mês e ano. Os meses sem registro são desconsiderados
no cálculo das médias.

A tabela a seguir apresenta os meses de maior e menor média de
produtividade relativa em cada ano. Os valores são expressos em
quilogramas por colmeia.

``` r

extremos_sazonalidade |>
  dplyr::mutate(
    media_relativa = fmt_num(media_relativa)
  ) |>
  dplyr::select(
    ano,
    classificacao,
    mes,
    media_relativa
  ) |>
  dplyr::arrange(ano, classificacao) |>
  knitr::kable(
    col.names = c(
      "Ano",
      "Classificação",
      "Mês",
      "Média relativa (kg/colmeia)"
    ),
    caption = "Meses de maior e menor produtividade relativa média."
  )
```

|  Ano | Classificação | Mês | Média relativa (kg/colmeia) |
|-----:|:--------------|:----|:----------------------------|
| 2023 | Maior média   | nov | 5,03                        |
| 2023 | Menor média   | jun | 0,49                        |
| 2024 | Maior média   | nov | 5,17                        |
| 2024 | Menor média   | jun | 0,48                        |
| 2025 | Maior média   | dez | 5,13                        |
| 2025 | Menor média   | jun | 0,49                        |

Meses de maior e menor produtividade relativa média. {.table
.caption-top}

Considerando os anos separadamente, os meses de maior média foram:
**2023: nov (5,03); 2024: nov (5,17); 2025: dez (5,13)**.

Já os meses de menor média foram: **2023: jun (0,49); 2024: jun (0,48);
2025: jun (0,49)**.

A figura apresenta a evolução da produtividade relativa média mensal,
permitindo comparar o comportamento sazonal entre os três anos.

``` r

plot(DATASET)
```

![Gráfico de linhas da produtividade relativa média mensal nos anos de
2023, 2024 e
2025.](analise-producao-mel-quarto_files/figure-html/unnamed-chunk-3-1.png)

Sazonalidade da produtividade relativa média por ano.

## Variação entre 2023 e 2025

Para avaliar a evolução da produtividade relativa ao longo do período
analisado, comparamos a média obtida no primeiro ano com a média do
último ano.

A média da produtividade relativa passou de **2,41 kg por colmeia**, em
2023, para **2,47 kg por colmeia**, em 2025.

Essa diferença corresponde a uma variação percentual de **2,65%** entre
os dois anos.

## Diferenças entre categorias

Por fim, comparamos a produtividade relativa média entre as categorias
de florada das unidades produtoras.

A tabela apresenta a média da produção por colmeia para cada categoria.

``` r

medias_categoria |>
  dplyr::mutate(
    media_relativa = fmt_num(media_relativa)
  ) |>
  knitr::kable(
    col.names = c(
      "Categoria de florada",
      "Média relativa (kg/colmeia)"
    ),
    caption = "Produtividade relativa média por categoria de florada."
  )
```

| Categoria de florada | Média relativa (kg/colmeia) |
|:---------------------|:----------------------------|
| Laranjeira           | 2,46                        |
| Eucalipto            | 2,45                        |
| Silvestre            | 2,45                        |

Produtividade relativa média por categoria de florada. {.table
.caption-top}

A categoria com maior produtividade relativa média foi **Laranjeira**,
com média de **2,46 kg por colmeia**.

Por outro lado, a menor média foi observada na categoria **Silvestre**,
com **2,45 kg por colmeia**.
