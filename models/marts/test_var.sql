{{ config(materialized='view') }}

select
    '{{ var("environment", "dev") }}' as environment,
    {{ var("min_amount", 100) }} as min_amount