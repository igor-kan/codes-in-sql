BEGIN IMMEDIATE;
INSERT INTO graph_reach_cte_d1223_runs (ok, note) VALUES (1, 'tx_update');
UPDATE graph_reach_cte_d1223_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
