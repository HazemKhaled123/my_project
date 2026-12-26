{{config(materialized='view')}}

select customer_id , customer_name , {{cents_to_dollars('total_spent')}} as total_spent_dollars,
{{cents_to_dollars('total_spent' , 0)}} as total_spent_rounded from {{ref("customer_orders_summary")}}