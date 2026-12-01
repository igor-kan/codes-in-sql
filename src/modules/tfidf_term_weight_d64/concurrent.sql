BEGIN IMMEDIATE;
INSERT INTO tfidf_term_weight_d64_runs (ok, note) VALUES (1, 'tx_update');
UPDATE tfidf_term_weight_d64_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
