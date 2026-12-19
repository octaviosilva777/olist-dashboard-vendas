-- Cliente recorrente tem pelo menos dois pedidos entregues no recorte.
WITH por_cliente AS (
    SELECT c.customer_unique_id, COUNT(DISTINCT o.order_id) AS pedidos
    FROM olist_orders_dataset AS o
    JOIN olist_customers_dataset AS c ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'
      AND c.customer_unique_id IS NOT NULL
    GROUP BY c.customer_unique_id
)
SELECT COUNT(*) AS clientes,
       SUM(CASE WHEN pedidos > 1 THEN 1 ELSE 0 END) AS clientes_recorrentes,
       ROUND(100.0 * AVG(CASE WHEN pedidos > 1 THEN 1.0 ELSE 0.0 END), 2) AS recompra_pct
FROM por_cliente;
