BEGIN IMMEDIATE;
INSERT INTO catalan_sequence_d64_runs (ok, note) VALUES (1, 'tx_update');
UPDATE catalan_sequence_d64_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
