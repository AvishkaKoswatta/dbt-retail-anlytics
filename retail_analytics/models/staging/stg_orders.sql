-- SELECT
--   order_id,
--   customer_id,
--   amount,
--   order_date
-- FROM {{ source('raw', 'orders') }}
-- WHERE amount > 0

SELECT DISTINCT
  order_id,
  customer_id,
  amount,
  order_date
FROM {{ source('raw', 'orders') }}
WHERE amount > 0
