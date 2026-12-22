# Coalesce Sample Workspace

A small, self-contained Coalesce Transform workspace you can use to test the platform.

It models the Snowflake TPC-H sample data (`SNOWFLAKE_SAMPLE_DATA.TPCH_SF1`) as a four-node pipeline:

```
SRC.CUSTOMER ──▶ TARGET.STG_CUSTOMERS ──▶ TARGET.DIM_CUSTOMERS ──┐
                                                       │         ▼
SRC.ORDERS   ──▶ TARGET.STG_ORDERS   ──────────────────┴──▶ TARGET.FCT_ORDERS
```

## Contents

| Path | What it is |
| --- | --- |
| `data.yml` | Workspace manifest. `fileVersion: 3`, platform `snowflake`. |
| `locations.yml` | Storage locations: `SRC` (sample data) and `TARGET` (your dev schema). |
| `nodeTypes/SQL Table-.../` | A local SQL Node Type (`fileVersion: 2`) with `create.sql.j2` and `run.sql.j2` templates. |
| `nodes/SRC-CUSTOMER.yml` | Source node for the TPC-H `CUSTOMER` table. |
| `nodes/SRC-ORDERS.yml` | Source node for the TPC-H `ORDERS` table. |
| `nodes/TARGET-STG_CUSTOMERS.sql` | Stage node. Cleans and renames customer columns. |
| `nodes/TARGET-STG_ORDERS.sql` | Stage node. Cleans and casts order columns. |
| `nodes/TARGET-DIM_CUSTOMERS.sql` | Customer dimension with lifetime order metrics. |
| `nodes/TARGET-FCT_ORDERS.sql` | Order fact joined to the customer dimension. |
| `jobs/BUILD_TARGET.yml` | Job that selects every node in `TARGET` and its upstream nodes. |
| `subgraphs/ANALYTICS.yml` | Subgraph that groups the four `TARGET` nodes. |

`workspace.yml` is local only and is ignored by Git. Each developer creates it with `coa init`.

## Node annotations used

- `@id("...")` and `@nodeType("...")`: required first lines of a SQL node. The node type id is the `id` field in `nodeTypes/SQL Table-.../definition.yml`.
- `@materializationType("table")`: the node is created as a table.
- `@description("...")`: node documentation.
- `@notNull`: column-level annotation. The column is created `NOT NULL`.
- `@writeMode("append")`: optional. The node type supports `truncateInsert` (default) and `append`.

## Use it locally with the Coalesce CLI (`coa`)

1. Clone this repo and open the folder in Coalesce Desktop, or install `coa` (`npm install -g @coalescesoftware/coa`).
2. Run `coa init --profile <name>` and map the locations:

   | Location | Database | Schema |
   | --- | --- | --- |
   | `SRC` | `SNOWFLAKE_SAMPLE_DATA` | `TPCH_SF1` |
   | `TARGET` | your development database | your development schema |

3. Check the workspace:

   ```bash
   coa validate
   coa create --include '{ location: "TARGET" }+' --dry-run --verbose
   coa run    --include '{ location: "TARGET" }+' --dry-run --verbose
   ```

4. When the dry-runs look right, create and run the tables:

   ```bash
   coa create --include '{ location: "TARGET" }+'
   coa run    --include '{ location: "TARGET" }+'
   ```

## Use it in the Coalesce platform

Link this Git repository to a Workspace, install the local node type, then set Storage Mappings for `SRC` and `TARGET` in your Environment. `coa plan` shows the objects a deploy will create. `coa deploy` applies the plan, and `coa refresh` loads the data.

Never point `TARGET` at a production schema.
