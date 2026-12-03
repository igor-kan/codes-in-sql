BEGIN IMMEDIATE;
INSERT INTO popcount_bit_weight_d65_runs (ok, note) VALUES (1, 'tx_update');
UPDATE popcount_bit_weight_d65_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
