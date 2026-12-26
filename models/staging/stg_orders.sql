{{config(materialized='view')}}

with source as (
    select * from {{source('raw_data' , 'raw_orders')}}
),
renamed as (
    select order_id , customer_id , amount , cast(order_date as date) as order_date,
    current_timestamp as loaded_at from source
)
select * from renamed