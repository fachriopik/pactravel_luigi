WITH stg_hotel_bookings AS (
    SELECT *
    FROM {{ ref('stg_hotel_bookings') }}

),

dim_customer AS (
    SELECT *
    FROM {{ ref('dim_customers') }}

),

dim_hotel AS (
    SELECT *
    FROM {{ ref('dim_hotels') }}

),

dim_date AS (
    SELECT *
    FROM {{ ref('dim_date') }}

),

fact_hotel_bookings AS (
    SELECT
        hb.trip_id AS booking_id,
        dc.sk_customer_id AS customer_key,
        dh.sk_hotel_id AS hotel_key,
        dd_checkin.date_id  AS checkin_date_key,
        dd_checkout.date_id AS checkout_date_key,
        hb.price,
        (hb.check_out_date::DATE - hb.check_in_date::DATE) AS total_nights,
        hb.breakfast_included
    FROM stg_hotel_bookings hb
    LEFT JOIN dim_customer dc
        ON hb.customer_id = dc.customer_id
    LEFT JOIN dim_hotel dh
        ON hb.hotel_id = dh.hotel_id
    LEFT JOIN dim_date dd_checkin
        ON hb.check_in_date::DATE = dd_checkin.date_actual
    LEFT JOIN dim_date dd_checkout
        ON hb.check_out_date::DATE = dd_checkout.date_actual
)

SELECT * FROM fact_hotel_bookings

