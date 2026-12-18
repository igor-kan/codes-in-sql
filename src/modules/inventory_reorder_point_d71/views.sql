CREATE VIEW v_d71_reorder AS WITH roll AS (SELECT sku, SUM(demand) AS total_demand, COUNT(*) AS obs_days, MAX(lead_days) AS lead_days
FROM d71_sku_demand
GROUP BY sku), calc AS (SELECT sku, total_demand, obs_days, lead_days, ROUND(1.0 * total_demand / obs_days, 4) AS avg_daily, ROUND(1.5 * (1.0 * total_demand / obs_days) * lead_days, 4) AS reorder_point
FROM roll) SELECT sku, total_demand, avg_daily, reorder_point, CASE WHEN total_demand < reorder_point THEN 1 ELSE 0 END AS needs_reorder
FROM calc;
INSERT OR IGNORE INTO inventory_reorder_point_d71_meta VALUES ('module', 'inventory_reorder_point_d71');
