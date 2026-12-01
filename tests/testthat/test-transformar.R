
test_that("arrumar_producao transforma os dados para o formato longo", {
  
  dados_2023 <- ler_producao()
  dados_2023$ano <- 2023L
  
  resultado <- arrumar_producao(dados_2023)
  
  expect_s3_class(resultado, "boletim")
  expect_equal(dim(resultado), c(96L, 4L))
  
  expect_named(
    resultado,
    c("codigo", "ano", "mes", "mel")
  )
  
  expect_true(is.factor(resultado$mes))
  
  expect_identical(
    levels(resultado$mes),
    c(
      "jan", "fev", "mar", "abr", "mai", "jun",
      "jul", "ago", "set", "out", "nov", "dez"
    )
  )
  
  expect_equal(sum(is.na(resultado$mel)), 3L)
  
  expect_equal(
    sum(resultado$mel, na.rm = TRUE),
    49027.2,
    tolerance = 1e-6
  )
})


test_that("empilhar_anos reúne corretamente os três anos", {
  
  producao <- empilhar_anos()
  
  expect_s3_class(producao, "boletim")
  expect_equal(dim(producao), c(288L, 4L))
  
  expect_equal(
    as.character(producao$ano[1:12]),
    rep(2023L, 12) |> as.character()
  )
  
  expect_equal(
    sum(is.na(producao$mel)),
    10L
  )
  
  conferencia <- producao |>
    dplyr::group_by(ano) |>
    dplyr::summarise(
      linhas = dplyr::n(),
      meses_sem_registro = sum(is.na(mel)),
      soma = sum(mel, na.rm = TRUE),
      .groups = "drop"
    )
  
  expect_equal(conferencia$ano, c(2023L, 2024L, 2025L))
  expect_equal(conferencia$linhas, c(96L, 96L, 96L))
  expect_equal(conferencia$meses_sem_registro, c(3L, 5L, 2L))
  
  expect_equal(
    conferencia$soma,
    c(49027.2, 50212.1, 50214.5),
    tolerance = 1e-6
  )
})


test_that("juntar_cadastro integra os dados corretamente", {
  
  producao <- empilhar_anos()
  cadastro <- ler_cadastro()
  
  resultado <- juntar_cadastro(producao, cadastro)
  
  expect_s3_class(resultado, "boletim")
  expect_equal(dim(resultado), c(288L, 8L))
  
  expect_named(
    resultado,
    c(
      "codigo", "ano", "mes", "mel",
      "nome", "florada", "colmeias", "mel_relativo"
    )
  )
  
  expect_equal(
    resultado$mel_relativo[1],
    resultado$mel[1] / resultado$colmeias[1]
  )
  
  expect_equal(
    sum(is.na(resultado$mel_relativo)),
    10L
  )
})


test_that("arrumar_producao identifica dados invalidos", {
  
  expect_error(
    arrumar_producao(NULL),
    class = "boletim_dados_invalidos"
  )
  
  expect_error(
    arrumar_producao(
      data.frame(codigo = "AP01", ano = 2023L)
    ),
    class = "boletim_colunas_ausentes"
  )
})


test_that("empilhar_anos identifica caminhos e anos invalidos", {
  
  expect_error(
    empilhar_anos("arquivo.csv"),
    class = "boletim_caminhos_invalidos"
  )
  
  arquivo <- caminho_extdata("mel_2023.csv")
  
  expect_error(
    empilhar_anos(rep(arquivo, 3)),
    class = "boletim_anos_invalidos"
  )
})


test_that("juntar_cadastro identifica argumentos invalidos", {
  
  producao <- empilhar_anos()
  cadastro <- ler_cadastro()
  
  expect_error(
    juntar_cadastro(NULL, cadastro),
    class = "boletim_dados_invalidos"
  )
  
  expect_error(
    juntar_cadastro(producao, NULL),
    class = "boletim_dados_invalidos"
  )
  
  expect_error(
    juntar_cadastro(
      data.frame(codigo = "AP01"),
      cadastro
    ),
    class = "boletim_colunas_ausentes"
  )
  
  expect_error(
    juntar_cadastro(
      producao,
      data.frame(codigo = "AP01")
    ),
    class = "boletim_colunas_ausentes"
  )
})
