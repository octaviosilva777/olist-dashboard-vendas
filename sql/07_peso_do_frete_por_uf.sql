-- O indicador divide o frete agregado pela receita de produtos da UF.
SELECT c.customer_state AS uf,
       ROUND(SUM(i.price), 2) AS faturamento,
       ROUND(SUM(i.freight_value), 2) AS frete_total,
       ROUND(100.0 * SUM(i.freight_value) / NULLIF(SUM(i.price), 0), 2) AS frete_pct
FROM olist_orders_dataset AS o
JOIN olist_order_items_dataset AS i ON i.order_id = o.order_id
JOIN olist_customers_dataset AS c ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'
GROUP BY c.customer_state
ORDER BY frete_pct DESC, uf;
