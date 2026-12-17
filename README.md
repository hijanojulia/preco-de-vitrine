# Preço de Vitrine


![Comparação de preços por faixa, dados simulados](grafico-precos.png)

Comparo preços de itens do meu dia a dia, como skincare e itens de casa, para entender quando uma promoção é promoção mesmo e quando é só vitrine bonita.

> Dados públicos/simulados para demonstração do método. Nenhum dado interno de empresa.

## Problema

Preço não é número isolado: é posição relativa. Este projeto mede essa posição por produto, marca e faixa de preço.

## Método

1. **Coleta e pareamento** . mesmo produto/modelo entre lojas, com validação manual dos pares
2. **Razão de preços** . preço da loja A dividido pela mediana das outras lojas
3. **Leitura por faixa** . onde a diferença de preço aparece mais
4. **Conclusão do estudo** . onde vale esperar promoção e onde o preço já está justo

## Exemplo de consulta, razão de preços

```sql
SELECT
  produto,
  marca,
  preco_loja_a,
  mediana_outras_lojas,
  preco_loja_a / mediana_outras_lojas AS razao_precos,
  CASE
    WHEN preco_loja_a / mediana_outras_lojas <= 0.98 THEN 'mais barato'
    WHEN preco_loja_a / mediana_outras_lojas <= 1.02 THEN 'em linha'
    ELSE 'acima do mercado'
  END AS leitura
FROM precos_pareados_simulados
ORDER BY razao_precos DESC;
```

## O que este projeto demonstra

Comparação de preços, SQL e análise por faixa de preço

## Evidência (base simulada deste repositório)

Base: `dados-simulados.csv` . 40 produtos pareados. Consultas em `consultas.sql`.

| Faixa | IC mediano | Leitura |
|---|---|---|
| Até R$ 500 | 0,932 | mais barato |
| R$ 500–1k | 1,032 | acima do mercado |
| R$ 1k–2k | 1,038 | acima do mercado |
| R$ 2k–4k | 1,016 | em linha |

**Leitura:** metade dos itens está acima de 1,02, concentrada nas faixas intermediárias. É ali que vale pesquisar antes de comprar. Na faixa de entrada, a loja A está em linha.

**Limitação:** pareamento simulado. Numa coleta real, cada item precisa de conferência e a mediana pede um número mínimo de lojas.

## O que eu aprendi / ensino aqui
Mediana em vez de média para preço (outlier não manda na leitura), índice relativo em vez de preço absoluto e decisão por faixa, não produto a produto no escuro.
