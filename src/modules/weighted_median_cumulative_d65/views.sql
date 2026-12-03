CREATE VIEW v_d65_weighted_median AS WITH ranked AS (SELECT group_id, value, weight, SUM(weight) OVER (PARTITION BY group_id ORDER BY value, item_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cum_weight, SUM(weight) OVER (PARTITION BY group_id) AS total_weight
FROM d65_wmed_items), picked AS (SELECT group_id, MIN(value) AS median_value, MAX(total_weight) AS total_weight
FROM ranked
WHERE cum_weight * 2 >= total_weight
GROUP BY group_id) SELECT group_id, median_value, total_weight
FROM picked;
INSERT OR IGNORE INTO weighted_median_cumulative_d65_meta VALUES ('module', 'weighted_median_cumulative_d65');
