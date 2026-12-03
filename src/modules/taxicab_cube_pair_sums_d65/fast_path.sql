CREATE INDEX IF NOT EXISTS idx_taxicab_cube_pair_sums_d65_runs_ok ON taxicab_cube_pair_sums_d65_runs(ok);
SELECT COUNT(*) AS run_count
FROM taxicab_cube_pair_sums_d65_runs
WHERE ok = 1;
