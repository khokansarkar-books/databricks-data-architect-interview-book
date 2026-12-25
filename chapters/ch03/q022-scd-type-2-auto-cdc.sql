-- Databricks Data Architect Interview Guide, January 2027 edition
-- Q22. How do you implement SCD Type 1 and Type 2 on Databricks?
-- Listing as printed in the book. Object names are fictional; change them for your workspace.

CREATE OR REFRESH STREAMING TABLE silver.customers_history;

CREATE FLOW customers_scd2 AS AUTO CDC INTO silver.customers_history
FROM STREAM(bronze.customers_cdc)
KEYS (customer_id)
APPLY AS DELETE WHEN operation = 'DELETE'
SEQUENCE BY change_ts
COLUMNS * EXCEPT (operation, change_ts)
STORED AS SCD TYPE 2
TRACK HISTORY ON * EXCEPT (last_login_ts);
