@id("539365da-d630-4bf3-95e4-9c51d1d9d803")
@nodeType("e8d8d3dc-f3e7-4470-962d-1e765b217034")
@materializationType("table")
@description("Customer dimension. One row per customer with lifetime order metrics.")

WITH order_summary AS (
    SELECT
        customer_key,
        COUNT(*)          AS total_orders,
        SUM(order_total)  AS lifetime_value,
        MIN(order_date)   AS first_order_date,
        MAX(order_date)   AS last_order_date
    FROM {{ ref("TARGET", "STG_ORDERS") }}
    GROUP BY customer_key
)

SELECT
    c.customer_key                                  AS customer_key @notNull,
    c.customer_name                                 AS customer_name,
    c.address                                       AS address,
    c.nation_key                                    AS nation_key,
    c.phone                                         AS phone,
    c.account_balance                               AS account_balance,
    c.market_segment                                AS market_segment,
    COALESCE(o.total_orders, 0)                     AS total_orders,
    COALESCE(o.lifetime_value, 0::DECIMAL(12,2))    AS lifetime_value,
    o.first_order_date                              AS first_order_date,
    o.last_order_date                               AS last_order_date
FROM {{ ref("TARGET", "STG_CUSTOMERS") }} c
LEFT JOIN order_summary o
    ON c.customer_key = o.customer_key
