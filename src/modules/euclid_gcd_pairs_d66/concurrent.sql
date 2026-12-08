BEGIN IMMEDIATE;
INSERT INTO euclid_gcd_pairs_d66_runs (ok, note) VALUES (1, 'tx_update');
UPDATE euclid_gcd_pairs_d66_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
