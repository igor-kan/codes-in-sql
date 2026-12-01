CREATE VIEW v_d64_markov AS WITH pairs AS (SELECT stream_id, symbol AS src, LEAD(symbol) OVER (PARTITION BY stream_id ORDER BY seq) AS dst
FROM d64_markov_events), trans AS (SELECT stream_id, src, dst, COUNT(*) AS pair_cnt
FROM pairs
WHERE dst IS NOT NULL
GROUP BY stream_id, src, dst), src_tot AS (SELECT stream_id, src, SUM(pair_cnt) AS src_cnt
FROM trans
GROUP BY stream_id, src) SELECT t.stream_id AS stream_id, t.src AS src, t.dst AS dst, t.pair_cnt AS pair_cnt, s.src_cnt AS src_cnt, (t.pair_cnt * 100) / s.src_cnt AS prob_x100
FROM trans t JOIN src_tot s ON s.stream_id = t.stream_id AND s.src = t.src;
INSERT OR IGNORE INTO markov_bigram_transition_d64_meta VALUES ('module', 'markov_bigram_transition_d64');
