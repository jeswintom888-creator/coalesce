@id("0f6d890c-becc-4ac0-b994-161ca8511b0e")
@nodeType("e8d8d3dc-f3e7-4470-962d-1e765b217034")
@materializationType("table")
@description("Staging table for TPC-H customers. One row per customer.")

SELECT
    C_CUSTKEY                    AS customer_key   @notNull,
    C_NAME                       AS customer_name,
    C_ADDRESS                    AS address,
    C_NATIONKEY                  AS nation_key,
    C_PHONE                      AS phone,
    C_ACCTBAL::DECIMAL(12,2)     AS account_balance,
    C_MKTSEGMENT                 AS market_segment,
    C_COMMENT                    AS comment
FROM {{ ref("SRC", "CUSTOMER") }}
