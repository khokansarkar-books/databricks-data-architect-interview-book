-- Databricks Data Architect Interview Guide, January 2027 edition
-- Q14. What does predictive optimization do, and when would you turn it off?
-- Listing as printed in the book. Object names are fictional; change them for your workspace.

ALTER CATALOG finance ENABLE PREDICTIVE OPTIMIZATION;
ALTER SCHEMA finance.archive DISABLE PREDICTIVE OPTIMIZATION;
ALTER TABLE finance.gold.ledger INHERIT PREDICTIVE OPTIMIZATION;
