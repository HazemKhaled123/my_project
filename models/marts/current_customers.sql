{{config(materialized='view')}}

select customer_id ,  customer_name , city , dbt_valid_from  , dbt_valid_to
from {{ref('customers_snapshot')}} where customer_name = 'حازم'