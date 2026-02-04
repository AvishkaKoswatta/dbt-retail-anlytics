SELECT DISTINCT
  id AS customer_id,
  name,
  country
FROM {{ ref('stg_customers') }}
