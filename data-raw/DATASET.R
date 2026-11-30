
# ============================================================
# Preparacao do conjunto de dados DATASET
# ============================================================

# Carrega as funcoes atuais do pacote em desenvolvimento
devtools::load_all()

# Le e empilha os arquivos anuais de producao
producao <- empilhar_anos()

# Le o cadastro das unidades produtoras
cadastro <- ler_cadastro()

# Integra a producao ao cadastro
DATASET <- juntar_cadastro(producao, cadastro)

# Confere a estrutura do conjunto de dados
stopifnot(
  inherits(DATASET, "boletim"),
  nrow(DATASET) == 288,
  ncol(DATASET) == 8
)

# Salva o conjunto de dados no pacote
usethis::use_data(DATASET, overwrite = TRUE)
