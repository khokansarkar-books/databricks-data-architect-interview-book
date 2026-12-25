-- Databricks Data Architect Interview Guide, January 2027 edition
-- Q13. Liquid clustering, partitioning or Z-ORDER: how do you design data layout today?
-- Listing as printed in the book. Object names are fictional; change them for your workspace.

CREATE TABLE sales.gold.orders (
  order_id BIGINT, customer_id BIGINT, order_date DATE, amount DECIMAL(18,2)
) CLUSTER BY AUTO;
