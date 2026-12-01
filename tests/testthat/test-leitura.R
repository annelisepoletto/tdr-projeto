
test_that("caminho_extdata localiza os arquivos do pacote", {
  
  caminho <- caminho_extdata("cadastro.csv")
  
  expect_true(file.exists(caminho))
  expect_identical(basename(caminho), "cadastro.csv")
  
  expect_error(
    caminho_extdata(NULL),
    class = "boletim_arquivo_invalido"
  )
  
  expect_error(
    caminho_extdata("arquivo_inexistente.csv"),
    class = "boletim_arquivo_inexistente"
  )
})


test_that("ler_cadastro importa corretamente os dados", {
  
  cadastro <- ler_cadastro()
  
  expect_equal(dim(cadastro), c(9L, 4L))
  
  expect_named(
    cadastro,
    c("codigo", "nome", "florada", "colmeias")
  )
  
  expect_type(cadastro$codigo, "character")
  expect_type(cadastro$nome, "character")
  expect_type(cadastro$florada, "character")
  expect_type(cadastro$colmeias, "integer")
  
  expect_equal(dplyr::n_distinct(cadastro$codigo), 9L)
})


test_that("ler_producao importa corretamente os dados anuais", {
  
  producao_2023 <- ler_producao()
  
  expect_equal(dim(producao_2023), c(8L, 13L))
  
  expect_equal(
    sum(is.na(as.matrix(producao_2023[, -1]))),
    3L
  )
  
  expect_equal(
    sum(as.matrix(producao_2023[, -1]), na.rm = TRUE),
    49027.2,
    tolerance = 1e-6
  )
  
  producao_2024 <- ler_producao(
    caminho_extdata("mel_2024.csv")
  )
  
  producao_2025 <- ler_producao(
    caminho_extdata("mel_2025.csv")
  )
  
  expect_equal(dim(producao_2024), c(8L, 13L))
  expect_equal(dim(producao_2025), c(8L, 13L))
})


test_that("funcoes de leitura identificam caminhos invalidos", {
  
  expect_error(
    ler_cadastro(NA_character_),
    class = "boletim_caminho_invalido"
  )
  
  expect_error(
    ler_producao("arquivo_inexistente.csv"),
    class = "boletim_arquivo_inexistente"
  )
})
