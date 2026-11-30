# Carrega as funções do pacote
source("R/leitura.R")
source("R/transformar.R")
source("R/resumos.R")

# Lê o cadastro das unidades produtoras
cadastro <- ler_cadastro(
  "data-raw/dados/cadastro.csv"
)

# Lê e empilha os arquivos anuais de produção
producao <- empilhar_anos(
  c(
    "data-raw/dados/mel_2023.csv",
    "data-raw/dados/mel_2024.csv",
    "data-raw/dados/mel_2025.csv"
  )
)

# Integra a produção ao cadastro
DATASET <- juntar_cadastro(
  producao,
  cadastro
)

# Salva o conjunto de dados no pacote
usethis::use_data(DATASET, overwrite = TRUE)