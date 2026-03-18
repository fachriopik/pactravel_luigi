SELECT
    {{ dbt_utils.generate_surrogate_key(['airline_id']) }} as sk_airline_id,
    airline_id,
    airline_name,
    country,
    airline_iata
FROM {{ ref('stg_airlines') }}
