with dim_customers AS (
    SELECT
        customer_id,
        customer_first_name as first_name,
        customer_family_name as family_name,
        customer_gender as gender,
        customer_country as country
    FROM {{ ref('stg_customers') }}
),

final_dim_customer as(
    SELECT
    {{ dbt_utils.generate_surrogate_key(['customer_id']) }} as sk_customer_id,
    *
    FROM dim_customers
)

SELECT * FROM final_dim_customer
