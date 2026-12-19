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
),
avaliacoes_por_pedido AS (
    SELECT order_id, AVG(review_score) AS nota
    FROM olist_order_reviews_dataset
    WHERE review_score BETWEEN 1 AND 5
    GROUP BY order_id
)
SELECT CASE e.no_prazo WHEN 1 THEN 'No prazo' ELSE 'Atrasado' END AS status_entrega,
       COUNT(*) AS pedidos_avaliados,
       ROUND(AVG(a.nota), 2) AS nota_media
FROM entregas AS e
JOIN avaliacoes_por_pedido AS a ON a.order_id = e.order_id
GROUP BY e.no_prazo
ORDER BY e.no_prazo DESC;
