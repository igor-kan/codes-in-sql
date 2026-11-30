BEGIN IMMEDIATE;
INSERT INTO pascal_binomial_row_d63_runs (ok, note) VALUES (1, 'tx_update');
UPDATE pascal_binomial_row_d63_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
