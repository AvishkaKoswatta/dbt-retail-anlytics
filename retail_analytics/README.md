# Retail Analytics — DBT(Data Build Tool) project

## What is dbt and why use it
dbt (data build tool) is a tool that transforms data in warehouse 
- Write modular, version-controlled SQL models.
- Apply tests and documentation alongside models.
- Reuse logic with macros and ref() to build reliable pipelines.
- Track changes with snapshots.

## What this project does
A small dbt project that builds a retail analytics mart from raw source tables:
- Staging: clean and standardize raw `customers` and `orders`.
- Dimensions: deduplicate and enrich customer records (dim_customers).
- Facts: build a orders fact table joined to dimensions (fct_orders).
- Snapshots: capture changes in customers and orders over time.
- Tests: basic schema tests (not_null, unique, relationships) are declared in YAML.

## Create dbt project
- Install dbt: `pip install dbt-postgres`
- Initialize project: `dbt init retail_analytics`

### Choose: 
Database: postgres
Host: localhost
Port: 5432
User / Password
DB name: retail_db
Schema: analytics

## Postgresql
`CREATE TABLE public.customers (id INT,name TEXT,country TEXT);`
`CREATE TABLE public.orders (order_id INT,customer_id INT,amount NUMERIC,order_date DATE);`

## Common dbt commands
- Validate environment: `dbt debug`
- Build models: `dbt run`
- Run tests: `dbt test`
- Create snapshots: `dbt snapshot`
- Generate docs: `dbt docs generate`
- Serve docs locally: `dbt docs serve`

