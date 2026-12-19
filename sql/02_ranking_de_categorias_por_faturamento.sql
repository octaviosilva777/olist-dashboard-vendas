-- Top 10 por receita de produtos, sem frete.
SELECT COALESCE(t.product_category_name_english, p.product_category_name, 'sem categoria') AS categoria,
       ROUND(SUM(i.price), 2) AS faturamento
FROM olist_orders_dataset AS o
JOIN olist_order_items_dataset AS i ON i.order_id = o.order_id
LEFT JOIN olist_products_dataset AS p ON p.product_id = i.product_id
LEFT JOIN product_category_name_translation AS t
    ON t.product_category_name = p.product_category_name
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'
GROUP BY categoria
ORDER BY SUM(i.price) DESC, categoria
LIMIT 10;
