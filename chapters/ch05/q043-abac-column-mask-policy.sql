-- Databricks Data Architect Interview Guide, January 2027 edition
-- Q43. How do you design an ABAC model with governed tags and identity-provider attributes?
-- Listing as printed in the book. Object names are fictional; change them for your workspace.

CREATE FUNCTION governance.mask_ssn(ssn STRING, show_last INT)
  RETURNS STRING RETURN CONCAT('***-**-', RIGHT(ssn, show_last));

CREATE POLICY mask_ssn_columns
ON CATALOG hr_prod
COLUMN MASK governance.mask_ssn
TO `account users` EXCEPT `compliance-team`
FOR TABLES
MATCH COLUMNS has_tag_value('pii', 'ssn') AS ssn_col
ON COLUMN ssn_col
USING COLUMNS (4);
