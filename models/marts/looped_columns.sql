{{config(materialized='view')}}

select customer_id , customer_name , city , 
{% for city in ["القاهرة", "الإسكندرية", "الجيزة"] %}
case when city = '{{city}}' then 1 else 0 end as is_{{loop.index}},
{% endfor %}
total_spent from {{ref('customer_orders_summary')}}