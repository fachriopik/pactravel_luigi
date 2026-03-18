SELECT 
    {{ dbt_utils.generate_surrogate_key(['airport_id']) }} as sk_airport_id,
    airport_id,
    airport_name,
    city
FROM {{ ref('stg_airports') }}
