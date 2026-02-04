{% snapshot orders_snapshot
    target_schema='analytics'
    unique_key='order_id'
    strategy='check'
    check_cols=['customer_id','amount','order_date']
%}

SELECT
    order_id,
    customer_id,
    amount,
    order_date
FROM {{ source('raw', 'orders') }}

{% endsnapshot %}
