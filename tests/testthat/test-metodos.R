
test_that("print.boletim apresenta o resumo e imprime a tabela", {
  
  data("DATASET", package = "boletim")
  
  expect_s3_class(DATASET, "boletim")
  
  expect_snapshot(
    print(DATASET, n = 3)
  )
})


test_that("summary.boletim retorna a conferencia anual", {
  
  data("DATASET", package = "boletim")
  
  resultado <- summary(DATASET)
  
  expect_s3_class(resultado, "tbl_df")
  expect_equal(dim(resultado), c(3L, 5L))
  
  expect_equal(
    resultado$ano,
    c(2023L, 2024L, 2025L)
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


test_that("plot.boletim produz o grafico de sazonalidade", {
  
  data("DATASET", package = "boletim")
  
  expect_s3_class(DATASET, "boletim")
  
  expect_invisible(
    plot(DATASET)
  )
})


test_that("os tres metodos S3 estao registrados", {
  
  expect_true(
    is.function(
    utils::getS3method("print", "boletim", optional = TRUE)
    )
  )
  
  expect_true(
    is.function(
    utils::getS3method("summary", "boletim", optional = TRUE)
    )
  )
  
  expect_true(
    is.function(
    utils::getS3method("plot", "boletim", optional = TRUE)
    )
  )
})


test_that("plot.boletim gera erro quando nao existem valores validos", {
  
  meses <- c(
    "jan", "fev", "mar", "abr", "mai", "jun",
    "jul", "ago", "set", "out", "nov", "dez"
  )
  
  dados_sem_produtividade <- tibble::tibble(
    ano = 2023L,
    mes = factor("jan", levels = meses),
    mel_relativo = NA_real_
  )
  
  class(dados_sem_produtividade) <- c(
    "boletim",
    class(dados_sem_produtividade)
  )
  
  expect_error(
    plot(dados_sem_produtividade),
    class = "boletim_dados_insuficientes"
  )
})


test_that("plot.boletim funciona quando todas as medias sao iguais", {
  
  meses <- c(
    "jan", "fev", "mar", "abr", "mai", "jun",
    "jul", "ago", "set", "out", "nov", "dez"
  )
  
  dados_constantes <- tibble::tibble(
    ano = rep(2023L, 12),
    mes = factor(meses, levels = meses),
    mel_relativo = rep(1, 12)
  )
  
  class(dados_constantes) <- c(
    "boletim",
    class(dados_constantes)
  )
  
  expect_invisible(
    plot(dados_constantes)
  )
})
