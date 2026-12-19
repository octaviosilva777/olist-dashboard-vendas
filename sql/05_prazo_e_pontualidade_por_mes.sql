-- Apenas pedidos com datas de entrega e previsão válidas entram na comparação.
WITH entregas AS (
    SELECT o.order_id,
           strftime('%Y-%m', o.order_purchase_timestamp) AS mes,
           julianday(date(o.order_delivered_customer_date))
               - julianday(date(o.order_purchase_timestamp)) AS dias,
           CASE WHEN date(o.order_delivered_customer_date)
                     <= date(o.order_estimated_delivery_date)
                THEN 1 ELSE 0 END AS no_prazo
    FROM olist_orders_dataset AS o
    WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'
      AND date(o.order_delivered_customer_date) IS NOT NULL
      AND date(o.order_estimated_delivery_date) IS NOT NULL
)

SELECT mes, COUNT(*) AS entregas_com_datas,
       ROUND(AVG(dias), 2) AS prazo_medio_dias,
       ROUND(100.0 * AVG(no_prazo), 2) AS pontualidade_pct
FROM entregas
GROUP BY mes
ORDER BY mes;
