BEGIN IMMEDIATE;
INSERT INTO happy_number_digit_walk_d65_runs (ok, note) VALUES (1, 'tx_update');
UPDATE happy_number_digit_walk_d65_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
