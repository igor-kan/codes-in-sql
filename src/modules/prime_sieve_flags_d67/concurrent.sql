BEGIN IMMEDIATE;
INSERT INTO prime_sieve_flags_d67_runs (ok, note) VALUES (1, 'tx_update');
UPDATE prime_sieve_flags_d67_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
