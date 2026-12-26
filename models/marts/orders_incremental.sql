{{config(materialized = 'incremental' , unique_key = 'order_id')}}

with source as (
    select * from {{ref('stg_orders')}}
)
select order_id , customer_id , amount , order_date , loaded_at from source

{% if is_incremental() %}
    where order_date >= (select max(order_date) from {{this}})
{% endif %}