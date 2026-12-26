{{config(materialized='view')}}

with source as(
    select * from {{source('raw_data' , 'raw_customers')}}
),
renamed as (
    select customer_id , customer_name , city , current_timestamp as loaded_at
    from source
)

select * from renamed