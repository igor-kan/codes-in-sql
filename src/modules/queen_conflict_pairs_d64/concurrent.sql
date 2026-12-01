BEGIN IMMEDIATE;
INSERT INTO queen_conflict_pairs_d64_runs (ok, note) VALUES (1, 'tx_update');
UPDATE queen_conflict_pairs_d64_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
