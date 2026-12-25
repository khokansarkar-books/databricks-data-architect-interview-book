-- Databricks Data Architect Interview Guide, January 2027 edition
-- Q25. Primary and foreign keys are informational in Databricks. Why declare them anyway?
-- Listing as printed in the book. Object names are fictional; change them for your workspace.

ALTER TABLE gold.dim_customer ALTER COLUMN customer_sk SET NOT NULL;
ALTER TABLE gold.dim_customer ADD CONSTRAINT pk_customer PRIMARY KEY (customer_sk) RELY;
ALTER TABLE gold.fact_sales ADD CONSTRAINT fk_sales_customer
  FOREIGN KEY (customer_sk) REFERENCES gold.dim_customer (customer_sk);
