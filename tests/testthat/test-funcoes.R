test_that("DATASET possui estrutura esperada", {
  data("DATASET", package = "boletim")
  
  expect_equal(nrow(DATASET), 288)
  expect_equal(ncol(DATASET), 8)
  
  expect_true(
    all(
      c(
        "codigo",
        "ano",
        "mes",
        "mel",
        "nome",
        "florada",
        "colmeias",
        "mel_relativo"
      ) %in% names(DATASET)
    )
  )
})


test_that("conferir_producao resume os dados por ano", {
  data("DATASET", package = "boletim")
  
  resultado <- conferir_producao(DATASET)
  
  expect_equal(nrow(resultado), 3)
  expect_equal(resultado$ano, c(2023, 2024, 2025))
  expect_equal(resultado$linhas, c(96, 96, 96))
  expect_equal(resultado$meses_sem_registro, c(3, 5, 2))
})