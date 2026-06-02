# dbt_test — Bakehouse medallion pipeline

Medallion architecture over Databricks Unity Catalog: copy `samples.bakehouse` into the workspace catalog, then transform through silver and gold.

## Data flow

| Layer | Location | Description |
|-------|----------|-------------|
| Source | `samples.bakehouse.*` | Catalog Samples (read-only) |
| Bronze | `{profile_catalog}.angel_bronze.*` (profile `schema: angel`) | 1:1 copy + `_bronze_loaded_at` |
| Silver | `{profile_catalog}.angel_silver.*` | Cleansed entities and joins |
| Gold | `{profile_catalog}.angel_gold.*` | Analytics marts |

## Prerequisites

- `dbt-databricks` installed and `profiles.yml` configured with Unity Catalog
- `catalog` in profile = writable workspace catalog
- PAT scopes: `sql` + `unity-catalog` (or BI Tools)
- `SELECT` on `samples.bakehouse`; `CREATE TABLE` / `MODIFY` on `angel_bronze`, `angel_silver`, `angel_gold` schemas (set `schema: angel` in `profiles.yml`)

Verify source tables:

```sql
SHOW TABLES IN samples.bakehouse;
```

## Commands

From this directory (`dbt_test/`):

```bash
# Activate venv if needed
..\.venv\Scripts\Activate.ps1

# Validate project parses
dbt parse

# Build full pipeline (bronze → silver → gold)
dbt run --select bronze+

# Run tests
dbt test --select bronze silver gold

# Build one layer
dbt run --select tag:bronze
dbt run --select tag:silver
dbt run --select tag:gold
```

## Project layout

```
models/
  sources/bakehouse.yml    # samples.bakehouse sources
  bronze/                  # 6 bronze copy models
  silver/                  # Cleansed + integrated models
  gold/                    # 5 consumption marts
```

See [schema_definition.md](../schema_definition.md) at the repo root for source column reference.
