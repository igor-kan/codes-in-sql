BEGIN IMMEDIATE;
INSERT INTO expiry_batch_risk_d72_runs (ok, note) VALUES (1, 'tx_update');
UPDATE expiry_batch_risk_d72_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
