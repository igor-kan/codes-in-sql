BEGIN IMMEDIATE;
INSERT INTO h_index_citations_d63_runs (ok, note) VALUES (1, 'tx_update');
UPDATE h_index_citations_d63_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
