# Dados de produção de mel

Conjunto de dados com informações mensais da produção de mel de unidades
produtoras nos anos de 2023, 2024 e 2025. Cada linha representa uma
unidade produtora em determinado mês e ano.

## Format

Um tibble com 288 linhas e 8 variáveis:

- codigo:

  Código de identificação da unidade produtora.

- ano:

  Ano de referência da produção.

- mes:

  Mês de referência, representado por um fator com níveis de janeiro a
  dezembro.

- mel:

  Quantidade mensal de mel produzido, em quilogramas.

- nome:

  Nome da unidade produtora.

- florada:

  Tipo de florada da unidade produtora.

- colmeias:

  Número de colmeias da unidade produtora.

- mel_relativo:

  Produção mensal de mel por colmeia, em quilogramas por colmeia.

Os valores ausentes de produção são representados por NA e não foram
substituídos por zero.
