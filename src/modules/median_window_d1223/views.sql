CREATE VIEW v_d1223_median AS WITH r AS (SELECT grp, val, ROW_NUMBER() OVER (PARTITION BY grp ORDER BY val) AS rn, COUNT(*) OVER (PARTITION BY grp) AS cnt
FROM d1223_obs) SELECT grp, AVG(val) AS med
FROM r
WHERE rn IN ((cnt + 1) / 2, (cnt + 2) / 2)
GROUP BY grp;
INSERT OR IGNORE INTO median_window_d1223_meta VALUES ('module', 'median_window_d1223');
