
SELECT
  o.order_id,
  o.customer_id,
  o.amount,
  o.order_date,
  c.country
FROM {{ ref('stg_orders') }} o
JOIN {{ ref('dim_customers') }} c
  ON o.customer_id = c.customer_id 
