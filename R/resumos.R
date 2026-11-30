utils::globalVariables(
  c(
    "ano",
    "codigo",
    "colmeias",
    "florada",
    "media_relativa",
    "mel",
    "mel_relativo",
    "mes",
    "nome",
    "producao_total"
  )
)


# ============================================================
# Funções de resumo dos dados
# ============================================================



#' Resumos da produção de mel
#'
#' Conjunto de funções para resumir a produção de mel por
#' unidade produtora, categoria de florada, ano e sazonalidade.
#'
#' @details
#' Os meses sem registro de produção são representados por NA,
#' conforme a indicação "-" nos arquivos originais. Esses valores
#' não são substituídos por zero, pois a ausência de registro
#' não significa ausência de produção.
#'
#' Nos cálculos de produção total, os valores NA são ignorados.
#' Nas médias de produtividade relativa, são considerados
#' somente os registros disponíveis. A quantidade de meses sem
#' registro é contabilizada separadamente na conferência anual.
#'
#' @param dados Base de dados de produção de mel.
#'
#' @returns As funções retornam tabelas com diferentes resumos
#' da produção e da produtividade relativa.
#'
#' @name resumos
NULL



# ============================================================
# 1. Resumo da produção por unidade produtora
# ============================================================

#' @rdname resumos
#' @export
resumir_unidade <- function(dados) {
  dados |>
    dplyr::group_by(codigo, nome, florada) |>
    dplyr::summarise(
      meses = sum(!is.na(mel)),
      producao_total = sum(mel, na.rm = TRUE),
      media_relativa = if (all(is.na(mel_relativo))) {
        NA_real_
      } else {
        mean(mel_relativo, na.rm = TRUE)
      },
      .groups = "drop"
    )
}


# ============================================================
# 2. Resumo da produção por categoria
# ============================================================

#' @rdname resumos
#' @export
resumir_categoria <- function(dados) {
  resumo <- dados |>
    dplyr::group_by(florada) |>
    dplyr::summarise(
      producao_total = sum(mel, na.rm = TRUE),
      .groups = "drop"
    ) |>
    dplyr::mutate(
      producao_relativa = producao_total / sum(producao_total)
    )
  
  resumo
}


# ============================================================
# 3. Resumo da produção por categoria e ano
# ============================================================

#' @rdname resumos
#' @export
resumir_categoria_ano <- function(dados) {
  resumo <- dados |>
    dplyr::group_by(ano, florada) |>
    dplyr::summarise(
      producao_total = sum(mel, na.rm = TRUE),
      .groups = "drop"
    ) |>
    dplyr::group_by(ano) |>
    dplyr::mutate(
      producao_relativa = producao_total / sum(producao_total)
    ) |>
    dplyr::ungroup()
  
  resumo
}


# ============================================================
# 4. Conferência da produção anual
# ============================================================

#' Conferir a produção anual
#'
#' Resume os registros de produção para cada ano.
#'
#' @param dados Base de dados de produção.
#'
#' @return Uma tabela com o número de registros, unidades,
#' meses sem registro e produção total registrada por ano.
#' @export
conferir_producao <- function(dados) {
  dados |>
    dplyr::group_by(ano) |>
    dplyr::summarise(
      linhas = dplyr::n(),
      unidades = dplyr::n_distinct(codigo),
      meses_sem_registro = sum(is.na(mel)),
      soma_valores_registrados = sum(mel, na.rm = TRUE),
      .groups = "drop"
    )
}


# ============================================================
# 5. Resumo da sazonalidade da produção
# ============================================================

#' @rdname resumos
#' @export
resumir_sazonalidade <- function(dados) {
  dados |>
    dplyr::filter(!is.na(mel_relativo)) |>
    dplyr::group_by(ano, mes) |>
    dplyr::summarise(
      media_relativa = mean(mel_relativo),
      .groups = "drop"
    ) |>
    dplyr::arrange(ano, mes)
}


# ============================================================
# 6. Identificação dos meses de maior e menor média
# ============================================================

#' @rdname resumos
#' @export
resumir_extremos_sazonalidade <- function(dados) {
  dados |>
    dplyr::filter(!is.na(media_relativa)) |>
    dplyr::group_by(ano) |>
    dplyr::filter(
      media_relativa == min(media_relativa) |
        media_relativa == max(media_relativa)
    ) |>
    dplyr::mutate(
      classificacao = dplyr::if_else(
        media_relativa == min(media_relativa),
        "Menor m\u00e9dia",
        "Maior m\u00e9dia"
      )
    ) |>
    dplyr::ungroup()
}


# ============================================================
# 7. Resumo da média da produção relativa por ano
# ============================================================

#' @rdname resumos
#' @export
resumir_media_anual <- function(dados) {
  dados |>
    dplyr::filter(!is.na(mel_relativo)) |>
    dplyr::group_by(ano) |>
    dplyr::summarise(
      media_relativa = mean(mel_relativo),
      .groups = "drop"
    ) |>
    dplyr::arrange(ano)
}


# ============================================================
# 8. Cálculo da variação percentual entre 2023 e 2025
# ============================================================

#' @rdname resumos
#' @export
calcular_variacao_anual <- function(dados) {
  media_2023 <- dados |>
    dplyr::filter(ano == 2023) |>
    dplyr::pull(media_relativa)
  
  media_2025 <- dados |>
    dplyr::filter(ano == 2025) |>
    dplyr::pull(media_relativa)
  
  if (
    length(media_2023) != 1 ||
    length(media_2025) != 1 ||
    is.na(media_2023) ||
    is.na(media_2025) ||
    media_2023 == 0
  ) {
    stop("Nao foi possivel calcular a variacao entre 2023 e 2025.")
  }
  
  tibble::tibble(
    media_2023 = media_2023,
    media_2025 = media_2025,
    variacao_percentual = (
      media_2025 / media_2023 - 1
    ) * 100
  )
}


# ============================================================
# 9. Resumo da média da produção relativa por categoria
# ============================================================

#' @rdname resumos
#' @export
resumir_media_categoria <- function(dados) {
  dados |>
    dplyr::filter(!is.na(mel_relativo)) |>
    dplyr::group_by(florada) |>
    dplyr::summarise(
      media_relativa = mean(mel_relativo),
      .groups = "drop"
    ) |>
    dplyr::arrange(dplyr::desc(media_relativa))
}