-- A participação usa todas as UFs como denominador, antes do Top 10.
WITH por_uf AS (
    SELECT c.customer_state AS uf, SUM(i.price) AS receita
    FROM olist_orders_dataset AS o
    JOIN olist_order_items_dataset AS i ON i.order_id = o.order_id
    JOIN olist_customers_dataset AS c ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'
    GROUP BY c.customer_state
)
SELECT uf, ROUND(receita, 2) AS faturamento,
       ROUND(100.0 * receita / NULLIF(SUM(receita) OVER (), 0), 2) AS participacao_pct
FROM por_uf
ORDER BY receita DESC, uf
LIMIT 10;
