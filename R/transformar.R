
# ============================================================
# Funções de transformação dos dados
# ============================================================


#' Transforma a produção mensal para o formato longo
#'
#' @param dados Tabela de produção anual no formato largo,
#' contendo o código da unidade, o ano e os doze meses.
#'
#' @returns Tabela com uma linha por unidade, ano e mês,
#' com os meses organizados em ordem cronológica.
#'
#' @examples
#' dados <- ler_producao()
#' dados$ano <- 2023L
#' arrumar_producao(dados)
#'
#' @export
arrumar_producao <- function(dados) {
  
  meses <- c(
    "jan", "fev", "mar", "abr", "mai", "jun",
    "jul", "ago", "set", "out", "nov", "dez"
  )
  
  if (!is.data.frame(dados)) {
    rlang::abort(
      "O argumento dados deve ser uma tabela.",
      class = "boletim_dados_invalidos"
    )
  }
  
  validar_colunas(
    dados,
    c("codigo", "ano", meses),
    "dados"
  )
  
  dados |>
    tidyr::pivot_longer(
      cols = dplyr::all_of(meses),
      names_to = "mes",
      values_to = "mel"
    ) |>
    dplyr::mutate(
      mes = factor(mes, levels = meses)
    ) |>
    dplyr::arrange(codigo, ano, mes)
}


#' Empilha os três arquivos anuais de produção
#'
#' @param caminhos Vetor com os caminhos dos três arquivos
#' anuais de produção. Por padrão, utiliza os arquivos
#' incluídos em inst/extdata.
#'
#' @returns Tabela com a produção dos três anos no formato
#' longo, com uma linha por unidade, ano e mês.
#'
#' @examples
#' dados <- empilhar_anos()
#' head(dados)
#'
#' @export
empilhar_anos <- function(
    caminhos = c(
      caminho_extdata("mel_2023.csv"),
      caminho_extdata("mel_2024.csv"),
      caminho_extdata("mel_2025.csv")
    )) {
  
  if (!is.character(caminhos) ||
      length(caminhos) != 3L ||
      anyNA(caminhos) ||
      any(!nzchar(caminhos))) {
    
    rlang::abort(
      "Informe exatamente tr\u00eas caminhos v\u00e1lidos.",
      class = "boletim_caminhos_invalidos"
    )
  }
  
  for (caminho in caminhos) {
    validar_arquivo(caminho)
  }
  
  anos <- readr::parse_number(basename(caminhos))
  
  if (anyNA(anos) || anyDuplicated(anos)) {
    rlang::abort(
      "Os nomes dos arquivos devem identificar tr\u00eas anos distintos.",
      class = "boletim_anos_invalidos"
    )
  }
  
  dados_anos <- purrr::map2(
    caminhos,
    anos,
    function(caminho, ano) {
      ler_producao(caminho) |>
        dplyr::mutate(ano = as.integer(ano))
    }
  )
  
  dados_todos <- dplyr::bind_rows(dados_anos)
  arrumar_producao(dados_todos)
}
  
  
  #' Transforma a produção mensal para o formato longo
  #'
  #' Transforma os dados anuais do formato largo para o formato longo,
  #' organizando os meses em ordem cronológica e atribuindo a classe
  #' boletim ao resultado.
  #'
  #' @param dados Tabela de produção anual no formato largo,
  #' contendo o código da unidade, o ano e os doze meses.
  #'
  #' @returns Um tibble da classe boletim, com uma linha por unidade,
  #' ano e mês.
  #'
  #' @examples
  #' dados <- ler_producao()
  #' dados$ano <- 2023L
  #' arrumar_producao(dados)
  #'
  #' @export
  arrumar_producao <- function(dados) {
    
    meses <- c(
      "jan", "fev", "mar", "abr", "mai", "jun",
      "jul", "ago", "set", "out", "nov", "dez"
    )
    
    if (!is.data.frame(dados)) {
      rlang::abort(
        "O argumento dados deve ser uma tabela.",
        class = "boletim_dados_invalidos"
      )
    }
    
    validar_colunas(
      dados,
      c("codigo", "ano", meses),
      "dados"
    )
    
    resultado <- dados |>
      tidyr::pivot_longer(
        cols = dplyr::all_of(meses),
        names_to = "mes",
        values_to = "mel"
      ) |>
      dplyr::mutate(
        mes = factor(mes, levels = meses)
      ) |>
      dplyr::arrange(codigo, ano, mes)
    
    class(resultado) <- c("boletim", class(resultado))
    
    resultado
  }
  


#' Junta a produção ao cadastro e calcula a produção relativa
#'
#' @param producao Tabela de produção no formato longo,
#' contendo código, ano, mês e quantidade de mel.
#' @param cadastro Tabela com as informações cadastrais
#' das unidades. Por padrão, utiliza o cadastro incluído
#' em inst/extdata.
#'
#' @returns Tabela integrada com as informações cadastrais
#' e a produção relativa por colmeia.
#'
#' @examples
#' producao <- empilhar_anos()
#' dados_completos <- juntar_cadastro(producao)
#' head(dados_completos)
#'
#' @export
juntar_cadastro <- function(
    producao,
    cadastro = ler_cadastro()) {
  
  if (!is.data.frame(producao)) {
    rlang::abort(
      "O argumento producao deve ser uma tabela.",
      class = "boletim_dados_invalidos"
    )
  }
  
  if (!is.data.frame(cadastro)) {
    rlang::abort(
      "O argumento cadastro deve ser uma tabela.",
      class = "boletim_dados_invalidos"
    )
  }
  
  validar_colunas(
    producao,
    c("codigo", "ano", "mes", "mel"),
    "producao"
  )
  
  validar_colunas(
    cadastro,
    c("codigo", "nome", "florada", "colmeias"),
    "cadastro"
  )
  
  producao |>
    dplyr::left_join(
      cadastro,
      by = "codigo",
      relationship = "many-to-one"
    ) |>
    dplyr::mutate(
      mel_relativo = mel / colmeias
    ) |>
    dplyr::arrange(codigo, ano, mes)
}
