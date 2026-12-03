BEGIN IMMEDIATE;
INSERT INTO armstrong_cube_digits_d65_runs (ok, note) VALUES (1, 'tx_update');
UPDATE armstrong_cube_digits_d65_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
