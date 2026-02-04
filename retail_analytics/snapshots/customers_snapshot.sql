{% snapshot customers_snapshot %}

SELECT
    id AS customer_id,
    name,
    country,
    updated_at
FROM {{ source('raw', 'customers') }}

{% endsnapshot %}
