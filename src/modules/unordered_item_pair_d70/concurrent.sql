BEGIN IMMEDIATE;
INSERT INTO unordered_item_pair_d70_runs (ok, note) VALUES (1, 'tx_update');
UPDATE unordered_item_pair_d70_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
