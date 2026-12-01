# Changelog

## boletim 0.1.0

### Novidades

- Disponibilização do conjunto de dados `DATASET`, com 288 registros de
  produção mensal de oito unidades produtoras, abrangendo os anos de
  2023 a 2025.

- Implementação de funções para leitura dos arquivos de cadastro e
  produção, organização dos registros anuais e integração das
  informações das unidades produtoras.

- Implementação de funções para conferência da produção e cálculo de
  resumos estatísticos por unidade produtora, categoria, ano e
  sazonalidade, incluindo médias, extremos e variações anuais.

- Criação da classe S3 `boletim`, com métodos específicos para impressão
  ([`print()`](https://rdrr.io/r/base/print.html)), resumo
  ([`summary()`](https://rdrr.io/r/base/summary.html)) e visualização
  gráfica ([`plot()`](https://rdrr.io/r/graphics/plot.default.html)).

- Inclusão de uma vinheta com análise exploratória da produção de mel,
  utilizando Quarto.

- Implementação de testes automatizados com `testthat` e configuração de
  integração contínua com GitHub Actions.

- Disponibilização de site de documentação com `pkgdown`, publicado pelo
  GitHub Pages.
