BEGIN IMMEDIATE;
INSERT INTO pareto_sku_d1223_runs (ok, note) VALUES (1, 'tx_update');
UPDATE pareto_sku_d1223_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
