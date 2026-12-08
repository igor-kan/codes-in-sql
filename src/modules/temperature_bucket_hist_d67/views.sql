CREATE VIEW v_d67_temp_bucket AS SELECT CASE WHEN temp < 0.0 THEN 'freezing' WHEN temp < 20.0 THEN 'cool' WHEN temp < 35.0 THEN 'warm' ELSE 'hot' END AS bucket, COUNT(*) AS cnt
FROM d67_readings
GROUP BY bucket;
INSERT OR IGNORE INTO temperature_bucket_hist_d67_meta VALUES ('module', 'temperature_bucket_hist_d67');
