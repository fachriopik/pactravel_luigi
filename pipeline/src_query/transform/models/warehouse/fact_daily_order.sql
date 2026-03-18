WITH flight AS (
    SELECT
        departure_date_key AS date_id,
        COUNT(*)           AS total_flight_booking,
        AVG(price)         AS avg_flight_price,
        SUM(price)         AS total_revenue_flight
    FROM {{ ref('fact_flight_booking') }}
    GROUP BY departure_date_key

),

hotel AS (
    SELECT
        checkin_date_key AS date_id,
        COUNT(*)         AS total_hotel_booking,
        SUM(price)       AS total_revenue_hotel
    FROM {{ ref('fact_hotel_booking') }}
    GROUP BY checkin_date_key

),

combined AS (
    SELECT
        COALESCE(f.date_id, h.date_id) AS date_id,
        COALESCE(f.total_flight_booking, 0) AS total_flight_booking,
        COALESCE(h.total_hotel_booking, 0)  AS total_hotel_booking,
        f.avg_flight_price,
        COALESCE(f.total_revenue_flight, 0) AS total_revenue_flight,
        COALESCE(h.total_revenue_hotel, 0)  AS total_revenue_hotel,
        COALESCE(f.total_flight_booking, 0) + COALESCE(h.total_hotel_booking, 0)
            AS total_booking

    FROM flight f
    FULL OUTER JOIN hotel h
        ON f.date_id = h.date_id

)

SELECT * FROM combined
