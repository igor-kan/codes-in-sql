INSERT INTO temperature_bucket_hist_d67_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM temperature_bucket_hist_d67_runs
WHERE ok = 1;
