
# ============================================================
# Funções de leitura dos dados
# ============================================================

# Função interna para validar a existência de um arquivo
validar_arquivo <- function(caminho) {
  
  if (!is.character(caminho) ||
      length(caminho) != 1L ||
      is.na(caminho) ||
      !nzchar(caminho)) {
    
    rlang::abort(
      "O caminho informado deve ser um u\u00fanico texto v\u00e1lido.",
      class = "boletim_caminho_invalido"
    )
  }
  
  if (!file.exists(caminho) || dir.exists(caminho)) {
    
    rlang::abort(
      paste("O arquivo n\u00e3o foi encontrado:", caminho),
      class = "boletim_arquivo_inexistente"
    )
  }
  
  invisible(caminho)
}


# Função interna para validar as colunas
validar_colunas <- function(dados, esperadas, arquivo) {
  
  ausentes <- setdiff(esperadas, names(dados))
  
  if (length(ausentes) > 0) {
    
    rlang::abort(
      paste(
        "O arquivo", basename(arquivo),
        "n\u00e3o cont\u00e9m as colunas esperadas:",
        paste(ausentes, collapse = ", ")
      ),
      class = "boletim_colunas_ausentes"
    )
  }
  
  invisible(dados)
}


#' Localiza um arquivo de dados incluído no pacote
#'
#' @param arquivo Nome do arquivo localizado em inst/extdata.
#'
#' @returns Caminho completo do arquivo solicitado.
#'
#' @examples
#' caminho_extdata("cadastro.csv")
#' caminho_extdata("LEIA-ME.txt")
#'
#' @export
caminho_extdata <- function(arquivo) {
  
  if (!is.character(arquivo) ||
      length(arquivo) != 1L ||
      is.na(arquivo) ||
      !nzchar(arquivo)) {
    
    rlang::abort(
      "Informe o nome de um u\u00fanico arquivo v\u00e1lido.",
      class = "boletim_arquivo_invalido"
    )
  }
  
  caminho <- system.file(
    "extdata",
    arquivo,
    package = "boletim"
  )
  
  if (!nzchar(caminho) || !file.exists(caminho)) {
    
    rlang::abort(
      paste("Arquivo n\u00e3o encontrado em inst/extdata:", arquivo),
      class = "boletim_arquivo_inexistente"
    )
  }
  
  caminho
}


#' Lê o arquivo de cadastro das unidades produtoras
#'
#' @param caminho Caminho do arquivo cadastro.csv.
#' Por padrão, utiliza o arquivo incluído em inst/extdata.
#'
#' @returns Tabela com as informações cadastrais das unidades.
#'
#' @examples
#' cadastro <- ler_cadastro()
#' head(cadastro)
#'
#' @export
ler_cadastro <- function(
    caminho = caminho_extdata("cadastro.csv")) {
  
  validar_arquivo(caminho)
  
  dados <- readr::read_delim(
    caminho,
    delim = ";",
    na = c("", "NA"),
    locale = readr::locale(
      encoding = "ISO-8859-1",
      decimal_mark = ","
    ),
    col_types = readr::cols(
      codigo = readr::col_character(),
      nome = readr::col_character(),
      florada = readr::col_character(),
      colmeias = readr::col_integer()
    ),
    show_col_types = FALSE
  )
  
  validar_colunas(
    dados,
    c("codigo", "nome", "florada", "colmeias"),
    caminho
  )
  
  dados
}


#' Lê um arquivo anual de produção de mel
#'
#' @param caminho Caminho do arquivo anual de produção.
#' Por padrão, utiliza mel_2023.csv, incluído em inst/extdata.
#'
#' @returns Tabela com a produção mensal das unidades.
#'
#' @examples
#' producao <- ler_producao()
#' head(producao)
#'
#' @export
ler_producao <- function(
    caminho = caminho_extdata("mel_2023.csv")) {
  
  validar_arquivo(caminho)
  
  meses <- c(
    "jan", "fev", "mar", "abr", "mai", "jun",
    "jul", "ago", "set", "out", "nov", "dez"
  )
  
  dados <- readr::read_delim(
    caminho,
    delim = ";",
    na = c("", "NA", "-"),
    locale = readr::locale(
      encoding = "UTF-8",
      decimal_mark = ","
    ),
    col_types = readr::cols(
      codigo = readr::col_character(),
      jan = readr::col_double(),
      fev = readr::col_double(),
      mar = readr::col_double(),
      abr = readr::col_double(),
      mai = readr::col_double(),
      jun = readr::col_double(),
      jul = readr::col_double(),
      ago = readr::col_double(),
      set = readr::col_double(),
      out = readr::col_double(),
      nov = readr::col_double(),
      dez = readr::col_double()
    ),
    show_col_types = FALSE
  )
  
  validar_colunas(
    dados,
    c("codigo", meses),
    caminho
  )
  
  dados
}
