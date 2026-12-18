INSERT INTO ab_conversion_uplift_d71_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM ab_conversion_uplift_d71_runs
WHERE ok = 1;
