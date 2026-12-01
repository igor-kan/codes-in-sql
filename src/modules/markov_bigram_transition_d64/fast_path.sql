CREATE INDEX IF NOT EXISTS idx_markov_bigram_transition_d64_runs_ok ON markov_bigram_transition_d64_runs(ok);
SELECT COUNT(*) AS run_count
FROM markov_bigram_transition_d64_runs
WHERE ok = 1;
