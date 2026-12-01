BEGIN IMMEDIATE;
INSERT INTO pythagorean_triples_d64_runs (ok, note) VALUES (1, 'tx_update');
UPDATE pythagorean_triples_d64_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
