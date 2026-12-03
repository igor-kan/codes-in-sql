INSERT INTO popcount_bit_weight_d65_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM popcount_bit_weight_d65_runs
WHERE ok = 1;
