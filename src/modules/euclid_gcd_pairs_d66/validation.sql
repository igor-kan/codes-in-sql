INSERT INTO euclid_gcd_pairs_d66_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM euclid_gcd_pairs_d66_runs
WHERE ok = 1;
