BEGIN IMMEDIATE;
INSERT INTO pascal_row_binomial_d66_runs (ok, note) VALUES (1, 'tx_update');
UPDATE pascal_row_binomial_d66_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
