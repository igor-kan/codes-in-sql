CREATE VIEW v_d62_ols AS WITH s AS (SELECT series_id, COUNT(*) AS n, SUM(x) AS sx, SUM(y) AS sy, SUM(x*x) AS sxx, SUM(x*y) AS sxy
FROM d62_reg_points
GROUP BY series_id) SELECT series_id, n, (n*sxy - sx*sy) AS slope_num, (n*sxx - sx*sx) AS slope_den
FROM s;
INSERT OR IGNORE INTO ols_slope_normal_d62_meta VALUES ('module', 'ols_slope_normal_d62');
