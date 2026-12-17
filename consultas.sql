-- Pricing & Benchmarking — consultas de evidência
-- Base: dados-simulados.csv (produto, faixa, preco_proprio, mediana_concorrentes, indice_competitividade)

-- 1) Índice de competitividade por produto
SELECT
  produto,
  faixa,
  preco_proprio,
  mediana_concorrentes,
  preco_proprio / mediana_concorrentes AS indice_competitividade,
  CASE
    WHEN preco_proprio / mediana_concorrentes <= 0.98 THEN 'competitivo'
    WHEN preco_proprio / mediana_concorrentes <= 1.02 THEN 'em linha'
    ELSE 'acima do mercado'
  END AS leitura
FROM dados_simulados
ORDER BY indice_competitividade DESC;

-- 2) Mediana do IC por faixa de preço
-- (BigQuery: APPROX_QUANTILES; Databricks: percentile_approx)
SELECT
  faixa,
  COUNT(*) AS produtos,
  APPROX_QUANTILES(indice_competitividade, 2)[OFFSET(1)] AS ic_mediano,
  AVG(CASE WHEN indice_competitividade > 1.02 THEN 1 ELSE 0 END) AS pct_acima_do_mercado
FROM dados_simulados
GROUP BY faixa
ORDER BY faixa;
