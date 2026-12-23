BEGIN IMMEDIATE;
INSERT INTO pick_accuracy_warehouse_d73_runs (ok, note) VALUES (1, 'tx_update');
UPDATE pick_accuracy_warehouse_d73_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
