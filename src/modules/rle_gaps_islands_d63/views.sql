CREATE VIEW v_d63_rle AS WITH flags AS (SELECT stream_id, seq, symbol, CASE WHEN symbol = LAG(symbol) OVER (PARTITION BY stream_id ORDER BY seq) THEN 0 ELSE 1 END AS is_start
FROM d63_rle_events), grp AS (SELECT stream_id, seq, symbol, SUM(is_start) OVER (PARTITION BY stream_id ORDER BY seq ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS run_id
FROM flags) SELECT stream_id, run_id, symbol, COUNT(*) AS run_len, MIN(seq) AS start_seq, MAX(seq) AS end_seq
FROM grp
GROUP BY stream_id, run_id, symbol;
INSERT OR IGNORE INTO rle_gaps_islands_d63_meta VALUES ('module', 'rle_gaps_islands_d63');
