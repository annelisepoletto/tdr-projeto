
# ============================================================
# Metodos S3 da classe boletim
# ============================================================


#' @export
print.boletim <- function(x, ...) {
  
  n_unidades <- dplyr::n_distinct(x$codigo)
  n_anos <- dplyr::n_distinct(x$ano)
  meses_sem_registro <- sum(is.na(x$mel))
  
  cat(
    "Boletim: ",
    n_unidades, " unidades, ",
    n_anos, " anos e ",
    meses_sem_registro,
    " meses sem registro.\n",
    sep = ""
  )
  
  NextMethod()
}


#' @export
summary.boletim <- function(object, ...) {
  
  conferir_producao(object)
  
}
#' @export
plot.boletim <- function(x, ...) {
  
  meses <- c(
    "jan", "fev", "mar", "abr", "mai", "jun",
    "jul", "ago", "set", "out", "nov", "dez"
  )
  
  resumo <- resumir_sazonalidade(x)
  
  anos <- sort(unique(resumo$ano))
  
  # Organiza a média mensal de cada ano em uma matriz
  medias <- matrix(
    NA_real_,
    nrow = length(meses),
    ncol = length(anos),
    dimnames = list(meses, as.character(anos))
  )
  
  for (i in seq_along(anos)) {
    
    dados_ano <- resumo |>
      dplyr::filter(ano == anos[i])
    
    medias[as.character(dados_ano$mes), i] <-
      dados_ano$media_relativa
  }
  
  valores <- as.numeric(medias)
  
  if (!any(is.finite(valores))) {
    rlang::abort(
      "Nao existem valores disponiveis para construir o grafico.",
      class = "boletim_dados_insuficientes"
    )
  }
  
  limites <- range(valores, na.rm = TRUE)
  
  if (diff(limites) == 0) {
    limites <- limites + c(-0.5, 0.5)
  }
  
  # Cria a area do grafico
  graphics::plot(
    x = seq_along(meses),
    y = rep(NA_real_, length(meses)),
    type = "n",
    xlim = c(1, 12),
    ylim = limites,
    xaxt = "n",
    xlab = "Mes",
    ylab = "Produtividade relativa media (kg por colmeia)",
    main = "Sazonalidade da produtividade relativa",
    ...
  )
  
  graphics::axis(
    side = 1,
    at = seq_along(meses),
    labels = meses
  )
  
  # Desenha uma linha para cada ano
  for (i in seq_along(anos)) {
    
    graphics::lines(
      x = seq_along(meses),
      y = medias[, i],
      type = "b",
      col = i,
      lty = i,
      pch = 16
    )
  }
  
  graphics::legend(
    "topright",
    legend = anos,
    col = seq_along(anos),
    lty = seq_along(anos),
    pch = 16,
    title = "Ano"
  )
  
  invisible(x)
}


