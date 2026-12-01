BEGIN IMMEDIATE;
INSERT INTO markov_bigram_transition_d64_runs (ok, note) VALUES (1, 'tx_update');
UPDATE markov_bigram_transition_d64_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
