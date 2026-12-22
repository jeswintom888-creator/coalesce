@id("f43e340d-a94e-4a26-b5fa-df16561ea9e7")
@nodeType("e8d8d3dc-f3e7-4470-962d-1e765b217034")
@materializationType("table")
@description("Order fact. One row per order, enriched with customer attributes.")

SELECT
    o.order_key      AS order_key     @notNull,
    o.customer_key   AS customer_key,
    c.customer_name  AS customer_name,
    c.market_segment AS market_segment,
    o.order_status   AS order_status,
    o.order_total    AS order_total,
    o.order_date     AS order_date,
    o.order_priority AS order_priority,
    o.clerk          AS clerk,
    o.ship_priority  AS ship_priority
FROM {{ ref("TARGET", "STG_ORDERS") }} o
LEFT JOIN {{ ref("TARGET", "DIM_CUSTOMERS") }} c
    ON o.customer_key = c.customer_key
