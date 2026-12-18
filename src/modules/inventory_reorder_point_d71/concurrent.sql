BEGIN IMMEDIATE;
INSERT INTO inventory_reorder_point_d71_runs (ok, note) VALUES (1, 'tx_update');
UPDATE inventory_reorder_point_d71_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
