CREATE VIEW v_d70_mom AS WITH b AS (SELECT month, revenue, LAG(revenue) OVER (ORDER BY month) AS prev_rev
FROM d70_monthly) SELECT month, revenue, prev_rev, CASE WHEN prev_rev IS NULL THEN NULL ELSE ROUND((revenue - prev_rev) / prev_rev, 6) END AS growth
FROM b;
INSERT OR IGNORE INTO month_over_month_growth_d70_meta VALUES ('module', 'month_over_month_growth_d70');
