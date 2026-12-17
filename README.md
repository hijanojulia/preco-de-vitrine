# Preço de Vitrine


![Índice de competitividade por faixa de preço, dados simulados](imagem-ic.png)

Posicionamento de preço frente aos concorrentes: onde estamos caros, onde estamos baratos e onde há espaço para ganhar share sem destruir margem.

> Dados públicos/simulados para demonstração do método. Nenhum dado interno de empresa.

## Problema

Preço não é número isolado: é posição relativa. Este projeto mede essa posição por produto, marca e faixa de preço.

## Método

1. **Coleta e pareamento** . mesmo produto/modelo entre lojas, com validação manual dos pares
2. **Índice de competitividade (IC)** . preço próprio dividido pela mediana dos concorrentes
3. **Leitura por faixa** . gaps de sortimento e de preço por faixa e persona
4. **Recomendação** . onde ajustar, onde segurar e onde o problema não é preço, é sortimento

## Exemplo de consulta (índice de competitividade)

```sql
SELECT
  produto,
  marca,
  preco_proprio,
  mediana_concorrentes,
  preco_proprio / mediana_concorrentes AS indice_competitividade,
  CASE
    WHEN preco_proprio / mediana_concorrentes <= 0.98 THEN 'competitivo'
    WHEN preco_proprio / mediana_concorrentes <= 1.02 THEN 'em linha'
    ELSE 'acima do mercado'
  END AS leitura
FROM precos_pareados_simulados
ORDER BY indice_competitividade DESC;
```

## O que este projeto demonstra

Pricing · comparação de preços · SQL · análise de faixas de preço · sortimento · recomendação orientada a dados

## Evidência (base simulada deste repositório)

Base: `dados-simulados.csv` . 40 produtos pareados. Consultas em `consultas.sql`.

| Faixa | IC mediano | Leitura |
|---|---|---|
| Até R$ 500 | 0,932 | competitivo |
| R$ 500–1k | 1,032 | acima do mercado |
| R$ 1k–2k | 1,038 | acima do mercado |
| R$ 2k–4k | 1,016 | em linha |

**Insight:** 50% dos produtos estão acima de 1,02, concentrados nas faixas intermediárias . é ali que preço provavelmente está custando share. Na faixa de entrada, estamos competitivos: segurar e usar como porta de entrada.

**Limitação:** pareamento simulado; em produção, cada par produto/modelo precisa de validação e a mediana exige número mínimo de concorrentes.

## O que eu aprendi / ensino aqui
Mediana em vez de média para preço (outlier não manda na leitura), índice relativo em vez de preço absoluto e decisão por faixa, não produto a produto no escuro.
