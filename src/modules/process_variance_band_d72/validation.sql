INSERT INTO process_variance_band_d72_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM process_variance_band_d72_runs
WHERE ok = 1;
