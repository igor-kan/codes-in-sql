INSERT INTO binary_popcount_d67_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM binary_popcount_d67_runs
WHERE ok = 1;
