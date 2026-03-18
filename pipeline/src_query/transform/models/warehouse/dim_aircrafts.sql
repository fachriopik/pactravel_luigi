SELECT
    {{ dbt_utils.generate_surrogate_key(['aircraft_id']) }} as sk_aircraft_id,
    aircraft_id,
    aircraft_name,
    aircraft_iata
FROM {{ ref('stg_aircrafts') }}