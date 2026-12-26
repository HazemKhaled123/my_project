{{ config(materialized='view') }}

select
    customer_id,
    customer_name,
    total_spent

from {{ ref('customer_orders_summary') }}

{% if var("environment", "dev") == "production" %}
    where total_spent > 1000
{% else %}
    where total_spent = 450
{% endif %}