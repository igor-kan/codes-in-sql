INSERT INTO taxicab_cube_pair_sums_d65_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM taxicab_cube_pair_sums_d65_runs
WHERE ok = 1;
