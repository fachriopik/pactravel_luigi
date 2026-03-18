SELECT
    {{ dbt_utils.generate_surrogate_key(['hotel_id']) }} as sk_hotel_id,
    hotel_id,
    hotel_name,
    city,
    country
FROM {{ ref('stg_hotel') }}