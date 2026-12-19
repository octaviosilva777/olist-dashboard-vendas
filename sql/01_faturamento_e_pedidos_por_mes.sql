-- Confira os totais antes de comparar os meses com o Power BI.
SELECT ROUND(SUM(i.price), 2) AS faturamento,
       COUNT(DISTINCT o.order_id) AS pedidos_entregues
FROM olist_orders_dataset AS o
JOIN olist_order_items_dataset AS i ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01';

-- A data da compra define o mês.
SELECT strftime('%Y-%m', o.order_purchase_timestamp) AS mes,
       ROUND(SUM(i.price), 2) AS faturamento,
       COUNT(DISTINCT o.order_id) AS pedidos_entregues
FROM olist_orders_dataset AS o
JOIN olist_order_items_dataset AS i ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'
GROUP BY mes
ORDER BY mes;
