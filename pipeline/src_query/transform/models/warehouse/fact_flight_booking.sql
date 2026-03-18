{{ config(
    materialized='incremental',
    unique_key='booking_id'
) }}

WITH stg_flight_bookings AS (
    SELECT *
    FROM {{ ref('stg_flight_bookings') }}
),

dim_customers AS (
    SELECT *
    FROM {{ ref('dim_customers') }}
),

dim_airlines AS (
    SELECT *
    FROM {{ ref('dim_airlines') }}
),

dim_aircrafts AS (
    SELECT *
    FROM {{ ref('dim_aircrafts') }}
),

dim_airport AS (
    SELECT *
    FROM {{ ref('dim_airport') }}
),

dim_date AS (
    SELECT *
    FROM {{ ref('dim_date') }}
),

fact_flight_bookings AS (
    SELECT
        fb.trip_id AS booking_id,
        dc.sk_customer_id AS customer_key,
        da.sk_airline_id AS airline_key,
        dac.sk_aircraft_id AS aircraft_key,
        dep.sk_airport_id AS departure_airport_key,
        arr.sk_airport_id AS arrival_airport_key,
        dd.date_id AS departure_date_key,
        fb.price
    FROM stg_flight_bookings fb
    LEFT JOIN dim_customers dc
        ON fb.customer_id = dc.customer_id
    LEFT JOIN dim_airlines da
        ON fb.airline_id = da.airline_id
    LEFT JOIN dim_aircrafts dac
        ON fb.aircraft_id = dac.aircraft_id
    LEFT JOIN dim_airport dep
        ON fb.airport_src = dep.airport_id
    LEFT JOIN dim_airport arr
        ON fb.airport_dst = arr.airport_id
    LEFT JOIN dim_date dd
        ON fb.departure_date::DATE = dd.date_actual
)

SELECT * FROM fact_flight_bookings
