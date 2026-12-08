BEGIN IMMEDIATE;
INSERT INTO lcm_gcd_pair_d67_runs (ok, note) VALUES (1, 'tx_update');
UPDATE lcm_gcd_pair_d67_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
