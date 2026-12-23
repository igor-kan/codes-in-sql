CREATE VIEW v_d1223_abc AS WITH c AS (SELECT sku, rev, SUM(rev) OVER (ORDER BY rev DESC) / SUM(rev) OVER () AS share
FROM d1223_sku) SELECT sku, rev, CASE WHEN share <= 0.70 THEN 'A' WHEN share <= 0.90 THEN 'B' ELSE 'C' END AS tier
FROM c;
INSERT OR IGNORE INTO pareto_sku_d1223_meta VALUES ('module', 'pareto_sku_d1223');
