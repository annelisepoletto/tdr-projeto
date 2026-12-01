# print.boletim apresenta o resumo e imprime a tabela

    Code
      print(DATASET, n = 3)
    Output
      Boletim: 8 unidades, 3 anos e 10 meses sem registro.
      # A tibble: 288 x 8
        codigo   ano mes     mel nome              florada    colmeias mel_relativo
        <chr>  <int> <fct> <dbl> <chr>             <chr>         <int>        <dbl>
      1 AP01    2023 jan    965. Apiário Primavera Laranjeira      268         3.60
      2 AP01    2023 fev     NA  Apiário Primavera Laranjeira      268        NA   
      3 AP01    2023 mar    585. Apiário Primavera Laranjeira      268         2.18
      # i 285 more rows

