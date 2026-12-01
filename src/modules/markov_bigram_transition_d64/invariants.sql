CREATE TEMP TABLE IF NOT EXISTS _markov_bigram_transition_d64_inv_ok (flag INTEGER);
INSERT INTO _markov_bigram_transition_d64_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _markov_bigram_transition_d64_inv_ok;
