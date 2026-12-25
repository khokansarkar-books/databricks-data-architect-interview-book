-- Databricks Data Architect Interview Guide, January 2027 edition
-- Q101. The monthly bill has doubled. Walk through your investigation. 🔴
-- Listing as printed in the book. Object names are fictional; change them for your workspace.

-- Workloads whose cost grew most: this month vs last month
WITH cost AS (
  SELECT date_trunc('MONTH', u.usage_date) AS month,
         coalesce(u.usage_metadata.job_id, u.usage_metadata.warehouse_id,
                  u.usage_metadata.endpoint_name, 'other') AS workload,
         SUM(u.usage_quantity * p.pricing.default) AS list_cost
  FROM system.billing.usage u
  JOIN system.billing.list_prices p
    ON u.sku_name = p.sku_name AND u.cloud = p.cloud
   AND u.usage_start_time >= p.price_start_time
   AND (p.price_end_time IS NULL OR u.usage_end_time <= p.price_end_time)
  WHERE u.usage_date >= add_months(date_trunc('MONTH', current_date()), -1)
  GROUP BY ALL)
SELECT workload,
       SUM(CASE WHEN month = date_trunc('MONTH', current_date()) THEN list_cost END) AS this_month,
       SUM(CASE WHEN month < date_trunc('MONTH', current_date()) THEN list_cost END) AS last_month
FROM cost GROUP BY workload ORDER BY this_month - coalesce(last_month, 0) DESC LIMIT 20;
