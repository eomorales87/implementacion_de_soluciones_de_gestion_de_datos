-- BigQuery examples
CREATE TABLE analytics.sales (
  order_id STRING,
  customer_id STRING,
  order_date DATE,
  total_amount NUMERIC
)
PARTITION BY DATE(order_date)
CLUSTER BY customer_id;

-- Consulta: top clientes últimos 30 días
SELECT customer_id, SUM(total_amount) AS total
FROM analytics.sales
WHERE order_date BETWEEN DATE_SUB(CURRENT_DATE(), INTERVAL 30 DAY) AND CURRENT_DATE()
GROUP BY customer_id
ORDER BY total DESC
LIMIT 100;
