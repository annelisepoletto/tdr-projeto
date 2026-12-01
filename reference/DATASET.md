# Dados de produção de mel

Conjunto de dados com informações mensais sobre a produção de mel de
unidades produtoras de uma cooperativa, nos anos de 2023, 2024 e 2025.

## Formato

Um tibble da classe `boletim` com 288 linhas e 8 variáveis:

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

  Categoria de florada da unidade produtora.

- colmeias:

  Número de colmeias em produção da unidade.

- mel_relativo:

  Produção mensal de mel por colmeia, em quilogramas por colmeia.

## Detalhes

Cada linha representa uma unidade produtora em determinado mês e ano. O
conjunto reúne informações sobre a identificação das unidades, a
categoria de florada, o número de colmeias, a produção mensal e a
produtividade relativa.

O objeto pertence à classe `boletim` e mantém a estrutura de um tibble.

Os dados abrangem oito unidades produtoras com registros de produção,
distribuídos ao longo de três anos.

Os meses sem registro são representados por `NA`, conforme a indicação
"-" nos arquivos originais. Esses valores não são substituídos por zero,
pois a ausência de registro não significa produção nula.
Consequentemente, a produtividade relativa também permanece como `NA`
nesses meses.
