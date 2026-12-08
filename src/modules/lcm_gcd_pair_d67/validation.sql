INSERT INTO lcm_gcd_pair_d67_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM lcm_gcd_pair_d67_runs
WHERE ok = 1;
