BEGIN IMMEDIATE;
INSERT INTO taxicab_cube_pair_sums_d65_runs (ok, note) VALUES (1, 'tx_update');
UPDATE taxicab_cube_pair_sums_d65_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
