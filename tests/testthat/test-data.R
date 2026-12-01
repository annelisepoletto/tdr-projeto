
test_that("DATASET possui a classe e estrutura esperadas", {
  
  data("DATASET", package = "boletim")
  
  expect_s3_class(DATASET, "boletim")
  expect_s3_class(DATASET, "tbl_df")
  
  expect_equal(dim(DATASET), c(288L, 8L))
  
  expect_named(
    DATASET,
    c(
      "codigo", "ano", "mes", "mel",
      "nome", "florada", "colmeias", "mel_relativo"
    )
  )
})


test_that("DATASET apresenta os tipos corretos de variaveis", {
  
  data("DATASET", package = "boletim")
  
  expect_type(DATASET$codigo, "character")
  expect_type(DATASET$ano, "integer")
  expect_true(is.factor(DATASET$mes))
  expect_type(DATASET$mel, "double")
  expect_type(DATASET$nome, "character")
  expect_type(DATASET$florada, "character")
  expect_type(DATASET$colmeias, "integer")
  expect_type(DATASET$mel_relativo, "double")
  
  expect_identical(
    levels(DATASET$mes),
    c(
      "jan", "fev", "mar", "abr", "mai", "jun",
      "jul", "ago", "set", "out", "nov", "dez"
    )
  )
})


test_that("DATASET contem oito unidades e tres anos", {
  
  data("DATASET", package = "boletim")
  
  expect_equal(
    dplyr::n_distinct(DATASET$codigo),
    8L
  )
  
  expect_equal(
    sort(unique(DATASET$ano)),
    c(2023L, 2024L, 2025L)
  )
  
  expect_equal(
    dplyr::n_distinct(DATASET$mes),
    12L
  )
  
  cadastro <- ler_cadastro()
  
  expect_true("AP06" %in% cadastro$codigo)
  expect_false("AP06" %in% DATASET$codigo)
})


test_that("DATASET preserva os meses sem registro", {
  
  data("DATASET", package = "boletim")
  
  expect_equal(
    sum(is.na(DATASET$mel)),
    10L
  )
  
  expect_equal(
    sum(is.na(DATASET$mel_relativo)),
    10L
  )
  
  expect_true(all(is.na(
    DATASET$mel_relativo[is.na(DATASET$mel)]
  )))
})


test_that("DATASET apresenta os totais anuais esperados", {
  
  data("DATASET", package = "boletim")
  
  resultado <- conferir_producao(DATASET)
  
  expect_equal(
    resultado$linhas,
    c(96L, 96L, 96L)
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
