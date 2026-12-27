# Distribuições de Probabilidade

Projeto em **R** com exemplos aplicados das distribuições binomial, Poisson, normal e exponencial. Consolida cálculos e visualizações introdutórias em um único script reprodutível.

## Problema resolvido

Transformar exemplos soltos de aula em um script que calcula probabilidades clássicas e gera as visualizações da distribuição normal.

## O que o script entrega

- tabela com os principais exemplos numéricos (binomial, Poisson, normal e exponencial);
- três gráficos de área sob a curva da normal padrão.

## Stack

- R (>= 4.0) — apenas **R base**, sem dependências externas.

## Estrutura

```text
distribuicoes-de-probabilidade/
├── README.md
├── packages.R          # declara ausência de dependências (R base)
├── outputs/
└── src/
    └── distribuicoes_probabilidade.R
```

## Como executar

A partir da **raiz do projeto**:

```bash
Rscript src/distribuicoes_probabilidade.R
```

Não é necessário instalar pacotes (R base).

## Resultado esperado

Arquivos gerados em `outputs/`:

- `probability_examples.csv` — tabela de exemplos numéricos;
- `normal_area_95_135.png`, `normal_area_acima_148.png`, `normal_area_ate_140.png` — áreas sob a normal.

## Licença

Código sob a [licença MIT](LICENSE). Dados, enunciados e outros materiais de terceiros seguem os termos de origem.
