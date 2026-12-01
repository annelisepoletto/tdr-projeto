
test_that("resumir_unidade calcula os indicadores por unidade", {
  
  data("DATASET", package = "boletim")
  
  resultado <- resumir_unidade(DATASET)
  
  expect_equal(nrow(resultado), 8L)
  expect_equal(
    sum(resultado$meses),
    278L
  )
  
  expect_equal(
    sum(resultado$producao_total),
    149453.8,
    tolerance = 1e-6
  )
  
  expect_false(anyNA(resultado$media_relativa))
})


test_that("resumir_categoria calcula a participacao de cada categoria", {
  
  data("DATASET", package = "boletim")
  
  resultado <- resumir_categoria(DATASET)
  
  expect_equal(nrow(resultado), 3L)
  
  expect_equal(
    sum(resultado$producao_total),
    149453.8,
    tolerance = 1e-6
  )
  
  expect_equal(
    sum(resultado$producao_relativa),
    1,
    tolerance = 1e-10
  )
  
  expect_true(all(resultado$producao_relativa >= 0))
})


test_that("resumir_categoria_ano calcula as participacoes anuais", {
  
  data("DATASET", package = "boletim")
  
  resultado <- resumir_categoria_ano(DATASET)
  
  expect_equal(nrow(resultado), 9L)
  expect_equal(sort(unique(resultado$ano)), 2023:2025)
  
  participacoes <- resultado |>
    dplyr::group_by(ano) |>
    dplyr::summarise(
      total = sum(producao_relativa),
      .groups = "drop"
    )
  
  expect_equal(
    participacoes$total,
    rep(1, 3),
    tolerance = 1e-10
  )
})


test_that("conferir_producao apresenta os valores do LEIA-ME", {
  
  data("DATASET", package = "boletim")
  
  resultado <- conferir_producao(DATASET)
  
  expect_equal(nrow(resultado), 3L)
  
  expect_equal(
    resultado$ano,
    c(2023L, 2024L, 2025L)
  )
  
  expect_equal(
    resultado$linhas,
    c(96L, 96L, 96L)
  )
  
  expect_equal(
    resultado$unidades,
    c(8L, 8L, 8L)
  )
  
  expect_equal(
    resultado$meses_sem_registro,
    c(3L, 5L, 2L)
  )
  
  expect_equal(
    resultado$soma_valores_registrados,
    c(49027.2, 50212.1, 50214.5),
    tolerance = 1e-6
  )
})


test_that("resumir_sazonalidade calcula a media mensal", {
  
  data("DATASET", package = "boletim")
  
  resultado <- resumir_sazonalidade(DATASET)
  
  expect_equal(nrow(resultado), 36L)
  expect_named(
    resultado,
    c("ano", "mes", "media_relativa")
  )
  
  expect_true(all(is.finite(resultado$media_relativa)))
  
  expect_equal(
    sort(unique(resultado$ano)),
    2023:2025
  )
})


test_that("resumir_extremos_sazonalidade identifica maior e menor media", {
  
  data("DATASET", package = "boletim")
  
  sazonalidade <- resumir_sazonalidade(DATASET)
  
  resultado <- resumir_extremos_sazonalidade(sazonalidade)
  
  expect_equal(nrow(resultado), 6L)
  
  expect_setequal(
    unique(resultado$classificacao),
    c("Menor m\u00e9dia", "Maior m\u00e9dia")
  )
  
  expect_equal(
    sort(unique(resultado$ano)),
    2023:2025
  )
  
  for (ano_atual in 2023:2025) {
    
    dados_ano <- sazonalidade |>
      dplyr::filter(ano == ano_atual)
    
    extremos_ano <- resultado |>
      dplyr::filter(ano == ano_atual)
    
    expect_equal(
      min(extremos_ano$media_relativa),
      min(dados_ano$media_relativa)
    )
    
    expect_equal(
      max(extremos_ano$media_relativa),
      max(dados_ano$media_relativa)
    )
  }
})


test_that("resumir_media_anual calcula as medias por ano", {
  
  data("DATASET", package = "boletim")
  
  resultado <- resumir_media_anual(DATASET)
  
  expect_equal(nrow(resultado), 3L)
  
  expect_equal(
    resultado$ano,
    c(2023L, 2024L, 2025L)
  )
  
  expect_true(all(is.finite(resultado$media_relativa)))
  
  expect_true(all(resultado$media_relativa > 0))
})


test_that("calcular_variacao_anual calcula a variacao percentual", {
  
  data("DATASET", package = "boletim")
  
  medias <- resumir_media_anual(DATASET)
  
  resultado <- calcular_variacao_anual(medias)
  
  variacao_esperada <- (
    medias$media_relativa[medias$ano == 2025] /
      medias$media_relativa[medias$ano == 2023] - 1
  ) * 100
  
  expect_equal(nrow(resultado), 1L)
  
  expect_equal(
    resultado$variacao_percentual,
    variacao_esperada,
    tolerance = 1e-10
  )
})


test_that("resumir_media_categoria ordena as categorias", {
  
  data("DATASET", package = "boletim")
  
  resultado <- resumir_media_categoria(DATASET)
  
  expect_equal(nrow(resultado), 3L)
  
  expect_named(
    resultado,
    c("florada", "media_relativa")
  )
  
  expect_true(
    all(diff(resultado$media_relativa) <= 0)
  )
  
  expect_true(all(is.finite(resultado$media_relativa)))
})
test_that("calcular_variacao_anual identifica dados invalidos", {
  
  dados_invalidos <- tibble::tibble(
    ano = c(2023L, 2025L),
    media_relativa = c(0, 2)
  )
  
  expect_error(
    calcular_variacao_anual(dados_invalidos),
    "Nao foi possivel calcular a variacao entre 2023 e 2025"
  )
})