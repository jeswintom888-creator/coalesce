@id("6a5ded79-eee7-451a-b00b-16d49cd39be2")
@nodeType("e8d8d3dc-f3e7-4470-962d-1e765b217034")
@materializationType("table")
@description("Staging table for TPC-H orders. One row per order.")

SELECT
    O_ORDERKEY                    AS order_key     @notNull,
    O_CUSTKEY                     AS customer_key,
    O_ORDERSTATUS                 AS order_status,
    O_TOTALPRICE::DECIMAL(12,2)   AS order_total,
    O_ORDERDATE                   AS order_date,
    O_ORDERPRIORITY               AS order_priority,
    O_CLERK                       AS clerk,
    O_SHIPPRIORITY                AS ship_priority,
    O_COMMENT                     AS comment
FROM {{ ref("SRC", "ORDERS") }}
