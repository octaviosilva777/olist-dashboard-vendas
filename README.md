# Dashboard de Vendas E-commerce | Olist

Projeto de portfólio de Business Intelligence desenvolvido em Power BI, com o objetivo de transformar dados reais de e-commerce em informações que apoiem decisões comerciais, logísticas e de retenção de clientes.

## Visão geral

O projeto analisa os pedidos entregues pela Olist entre janeiro de 2017 e agosto de 2018. O dashboard reúne três páginas interativas que permitem investigar o desempenho das vendas, das categorias de produtos, das entregas e da satisfação dos clientes.

## Principais indicadores

| Indicador | Resultado |
|---|---:|
| Faturamento de produtos | R$ 13,18 milhões |
| Pedidos entregues | 96.211 |
| Ticket médio | R$ 137,00 |
| Crescimento do faturamento (jan–ago/2018 vs. jan–ago/2017) | 141,1% |
| Frete sobre o preço dos produtos | 16,6% |
| Tempo médio de entrega | 12,5 dias |
| Entregas no prazo | 93,2% |
| Nota média por pedido | 4,2/5 |
| Clientes que realizaram mais de uma compra | 3% |

## Dashboard

### 1. Visão Geral

Acompanhamento do faturamento, da evolução mensal das vendas, dos principais estados e das categorias com maior participação na receita.

![Visão Geral](Imagens/visao-geral.png)

### 2. Produtos e Categorias

Análise do ranking de categorias, do ticket médio e do crescimento das 15 categorias com maior faturamento, comparando janeiro a agosto de 2017 e de 2018.

![Produtos e Categorias](Imagens/produtos_e-categorias.png)

### 3. Logística e Satisfação

Comparação de prazos de entrega, percentual de entregas no prazo, peso do frete por estado, ticket médio regional e notas de avaliação de pedidos entregues no prazo ou com atraso.

![Logística e Satisfação](Imagens/logistica_e_satisfacao.png)

#### Critério de classificação do frete

Na tabela por estado, a formatação condicional do indicador de frete sobre o preço dos produtos utiliza as seguintes faixas:

| Classificação | Frete sobre o preço | Cor |
|---|---|---|
| Favorável | Até 18% (inclusive) | Verde |
| Atenção | Acima de 18% e abaixo de 20% | Amarelo |
| Crítico | 20% ou mais | Vermelho |

O limite de 18% foi adotado pelo autor como referência analítica, considerando o percentual consolidado de frete de 16,6% no recorte estudado. Essas faixas são critérios exploratórios para facilitar a identificação de oportunidades logísticas, não metas oficiais da Olist nem limites de rentabilidade comprovados.

## Ferramentas e competências

- **Power BI Desktop** — construção do relatório e dos visuais interativos.
- **Power Query (M)** — tratamento, integração e preparação dos dados.
- **DAX** — criação de medidas, indicadores e cálculos de inteligência temporal.
- **Modelagem dimensional** — organização das tabelas em modelo estrela.
- **GitHub** — documentação e disponibilização do projeto.

## Fonte e preparação dos dados

Fonte: [Brazilian E-Commerce Public Dataset by Olist — Kaggle](https://www.kaggle.com/olistbr/brazilian-ecommerce).

A base pública contém dados comerciais anonimizados de pedidos realizados em marketplaces brasileiros entre 2016 e 2018. O recorte utilizado foi de janeiro de 2017 a agosto de 2018, devido ao baixo volume de dados em 2016 e à incompletude do período final de 2018.

Foram utilizadas as tabelas de pedidos (`orders`), itens (`order_items`), clientes (`customers`), produtos (`products`), tradução de categorias (`product_category_name_translation`) e avaliações (`order_reviews`).

Principais etapas de tratamento:

- Filtragem de pedidos com status `delivered`.
- Integração de pedidos, itens, clientes, produtos e categorias.
- Agregação das avaliações por pedido antes da junção, evitando a multiplicação de linhas.
- Preenchimento das categorias ausentes com `sem categoria`.
- Criação das regiões brasileiras a partir da UF.
- Utilização de `customer_unique_id` para identificar clientes únicos e calcular recompra.
- Criação da dimensão calendário para análises temporais.

## Modelo de dados

O modelo estrela tem como granularidade uma linha por item de pedido na tabela fato.

| Tabela | Função |
|---|---|
| `fato_vendas` | Itens dos pedidos, valores, frete e informações de entrega e avaliação |
| `dim_clientes` | Identificação dos clientes e localização geográfica |
| `dim_produtos` | Informações de produtos e categorias |
| `dim_calendario` | Atributos de data e análises temporais |
| `_Medidas` | Organização das medidas DAX |

## Definições das métricas

| Métrica | Critério de cálculo |
|---|---|
| Faturamento | Soma de `price`, excluindo o frete |
| Pedidos | Contagem distinta de pedidos |
| Ticket médio | Faturamento dividido pelos pedidos distintos. Por categoria, representa o gasto naquela categoria por pedido que a contém |
| Frete % do preço | Frete total dividido pelo faturamento de produtos |
| Nota média | Média calculada por pedido avaliado, evitando que pedidos com vários itens tenham peso maior |
| Tempo médio de entrega | Média do intervalo entre compra e entrega, em dias |
| Entregas no prazo | Percentual de pedidos entregues até a data estimada |
| % Recompra | Clientes com mais de um pedido dividido pelo total de clientes únicos no período |
| Crescimento anual | Variação percentual do faturamento de jan–ago/2018 em relação a jan–ago/2017 |

## Principais insights de negócio

### 1. Crescimento expressivo do faturamento

O faturamento passou de R$ 2,99 milhões entre janeiro e agosto de 2017 para R$ 7,22 milhões no mesmo período de 2018, crescimento de **141,1%**. Novembro de 2017 apresentou um pico de R$ 988 mil, possivelmente relacionado à Black Friday. O período disponível é insuficiente para confirmar um padrão recorrente de sazonalidade.

### 2. Categorias com alta receita e crescimento

Health Beauty, Watches Gifts e Bed Bath Table lideram o faturamento. Health Beauty e Watches Gifts também estão entre as três categorias com maior crescimento no grupo analisado, ambas acima de **200%**. A combinação de receita e expansão indica uma oportunidade de investigar novos produtos e investimentos nessas categorias.

### 3. Concentração geográfica e potencial de expansão

São Paulo, Rio de Janeiro e Minas Gerais concentram **63,4%** do faturamento, com São Paulo representando 38,4% do total. O Pará foi selecionado como hipótese de expansão por combinar demanda existente, ticket médio acima da média e indicadores logísticos com margem para melhoria.

| Indicador | Pará | Mato Grosso |
|---|---:|---:|
| Pedidos | 942 | 885 |
| Faturamento | R$ 173.382,99 | R$ 152.143,82 |
| Ticket médio | R$ 184,10 | R$ 171,90 |
| Frete % do preço | 21,5% | 19,0% |
| Tempo médio de entrega | 23,7 dias | 18,0 dias |
| Entregas no prazo | 88,7% | 94,0% |

O Pará registra 6,4% mais pedidos que Mato Grosso e um ticket médio 34,4% acima da média nacional, apesar de apresentar maior tempo de entrega e menor pontualidade. Melhorias logísticas poderiam contribuir para a expansão comercial no estado, hipótese que deve ser validada.

### 4. Associação entre atrasos e satisfação

A nota média dos pedidos entregues no prazo é de **4,3**, enquanto a dos pedidos entregues com atraso é de **2,3**. A diferença de 2 pontos evidencia uma associação entre desempenho logístico e satisfação com a experiência de compra.

### 5. Baixa recorrência de compras

Apenas **3%** dos clientes realizaram mais de uma compra no período analisado. Esse resultado indica baixa recorrência observada e uma oportunidade de testar estratégias de retenção, considerando o tempo de acompanhamento de cada cliente.

## Recomendações de negócio

| Recomendação | Ação proposta | Indicadores de sucesso |
|---|---|---|
| Expansão da capacidade logística regional | Estudar a viabilidade de centros de distribuição ou parceiros logísticos para atender o Pará e estados vizinhos, considerando demanda e custos. | Tempo de entrega, frete % do preço, entregas no prazo, pedidos e faturamento regional |
| Ampliação do portfólio | Testar a introdução gradual de produtos em Health Beauty e Watches Gifts, incentivando vendedores e monitorando o desempenho semanal por categoria e localização. | Faturamento, pedidos e participação dos novos produtos na receita da categoria |
| Retenção e recompra | Testar recomendações personalizadas, ofertas complementares no carrinho e campanhas pós-compra. Avaliar uma meta inicial experimental de recompra de 3% para 4% em janelas equivalentes de observação. | % Recompra, clientes recorrentes, ticket médio e faturamento de clientes recorrentes |

## Limitações da análise

- O recorte inclui apenas pedidos entregues. Cancelamentos e pedidos sem entrega estão fora dos indicadores apresentados.
- O faturamento corresponde ao preço dos produtos. A base utilizada não permite concluir sobre lucro ou margem de contribuição.
- O período disponível limita a confirmação de sazonalidade. Taxas de crescimento de categorias com baixa base de comparação devem ser interpretadas com cautela.
- A escolha do Pará indica uma oportunidade a testar. Estimar o efeito de uma expansão logística exige informações adicionais sobre a origem dos pedidos, a demanda e os custos operacionais.
- A associação entre atrasos e notas de avaliação não estabelece causalidade.
- A recompra observada é afetada pelo tempo disponível para cada cliente realizar uma segunda compra; comparações de retenção devem considerar janelas equivalentes.

## Como acessar o projeto

1. Baixe o arquivo `olist-dashboard-vendas.pbix` deste repositório.
2. Abra-o no Power BI Desktop.
3. Navegue pelas três páginas e utilize os filtros de período, região e estado.

Para atualizar os dados, obtenha os arquivos CSV na fonte original e ajuste as conexões conforme necessário no Power Query.

## Estrutura prevista do repositório

```text
olist-dashboard-vendas/
├── README.md
├── olist-dashboard-vendas.pbix
└── Imagens/
    ├── visao-geral.png
    ├── produtos_e-categorias.png
    └── logistica_e_satisfacao.png
```

## Próximas etapas

- Publicar uma demonstração em vídeo do dashboard e compartilhar os resultados no LinkedIn.
- Reproduzir as perguntas de negócio em PostgreSQL, utilizando JOINs, CTEs e funções de janela.

## Créditos

Dados disponibilizados pela Olist no Kaggle, sob licença [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). Projeto desenvolvido para fins de portfólio e aprendizado.

## Autor

**Octavio Silva dos Santos**

- [Repositório do projeto no GitHub](https://github.com/octaviosilva777/olist-dashboard-vendas)

- [LinkedIn](https://www.linkedin.com/in/octavio-silva-926542377/)
