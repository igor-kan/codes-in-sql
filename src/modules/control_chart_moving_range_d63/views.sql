CREATE VIEW v_d63_control AS WITH mr AS (SELECT series_id, seq, x, ABS(x - LAG(x) OVER (PARTITION BY series_id ORDER BY seq)) AS mr
FROM d63_control_points), agg AS (SELECT series_id, COUNT(*) AS n, SUM(x) AS sum_x, SUM(COALESCE(mr, 0)) AS mr_total
FROM mr
GROUP BY series_id) SELECT series_id, n, sum_x, mr_total, (100 * sum_x * (n - 1)) + (266 * mr_total * n) AS ucl_x100_num, (100 * sum_x * (n - 1)) - (266 * mr_total * n) AS lcl_x100_num, n * (n - 1) AS den
FROM agg
WHERE n >= 2;
INSERT OR IGNORE INTO control_chart_moving_range_d63_meta VALUES ('module', 'control_chart_moving_range_d63');
