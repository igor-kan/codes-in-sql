INSERT INTO markov_bigram_transition_d64_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM markov_bigram_transition_d64_runs
WHERE ok = 1;
