CREATE VIEW v_d68_rle AS WITH RECURSIVE chars(id, word, pos, ch) AS (SELECT id, word, 1, substr(word, 1, 1)
FROM d68_rle_words
UNION ALL SELECT id, word, pos + 1, substr(word, pos + 1, 1)
FROM chars
WHERE pos < length(word)), flagged AS (SELECT id, pos, ch, CASE WHEN pos = 1 OR ch <> LAG(ch) OVER (PARTITION BY id ORDER BY pos) THEN 1 ELSE 0 END AS is_start
FROM chars), runs AS (SELECT id, pos, ch, SUM(is_start) OVER (PARTITION BY id ORDER BY pos ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS run_id
FROM flagged) SELECT id, run_id, MIN(ch) AS run_char, COUNT(*) AS run_len, MIN(pos) AS start_pos
FROM runs
GROUP BY id, run_id;
INSERT OR IGNORE INTO run_length_encode_d68_meta VALUES ('module', 'run_length_encode_d68');
