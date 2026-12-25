-- Databricks Data Architect Interview Guide, January 2027 edition
-- Q41. Explain the privilege model: grants, inheritance, USE CATALOG, USE SCHEMA and ownership.
-- Listing as printed in the book. Object names are fictional; change them for your workspace.

-- Analysts can read every gold table in sales_prod, now and in future
GRANT USE CATALOG ON CATALOG sales_prod TO `sales-analysts`;
GRANT USE SCHEMA, SELECT ON SCHEMA sales_prod.gold TO `sales-analysts`;

-- Pipeline service principal writes silver and gold
GRANT USE CATALOG ON CATALOG sales_prod TO `sp-sales-pipelines`;
GRANT USE SCHEMA, SELECT, MODIFY, CREATE TABLE ON SCHEMA sales_prod.silver TO `sp-sales-pipelines`;
