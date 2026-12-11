INSERT INTO histogram_bucket_d69_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM histogram_bucket_d69_runs
WHERE ok = 1;
