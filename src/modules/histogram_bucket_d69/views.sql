CREATE VIEW v_d69_hist AS SELECT (val / 10) * 10 AS bucket, COUNT(*) AS cnt, MIN(val) AS lo, MAX(val) AS hi
FROM d69_hist_values
GROUP BY val / 10;
INSERT OR IGNORE INTO histogram_bucket_d69_meta VALUES ('module', 'histogram_bucket_d69');
