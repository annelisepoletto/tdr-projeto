#' Dados de produção de mel
#'
#' Conjunto de dados com informações mensais da produção de mel
#' de unidades produtoras nos anos de 2023, 2024 e 2025.
#' Cada linha representa uma unidade produtora em determinado mês
#' e ano.
#'
#' @format Um tibble com 288 linhas e 8 variáveis:
#' \describe{
#'   \item{codigo}{Código de identificação da unidade produtora.}
#'   \item{ano}{Ano de referência da produção.}
#'   \item{mes}{Mês de referência, representado por um fator com
#'   níveis de janeiro a dezembro.}
#'   \item{mel}{Quantidade mensal de mel produzido, em quilogramas.}
#'   \item{nome}{Nome da unidade produtora.}
#'   \item{florada}{Tipo de florada da unidade produtora.}
#'   \item{colmeias}{Número de colmeias da unidade produtora.}
#'   \item{mel_relativo}{Produção mensal de mel por colmeia,
#'   em quilogramas por colmeia.}
#' }
#'
#' Os valores ausentes de produção são representados por NA
#' e não foram substituídos por zero.
#'
#' @keywords datasets
#' @name DATASET
NULL