CREATE VIEW v_d66_rle AS WITH marked AS (SELECT pos, val, CASE WHEN val = LAG(val) OVER (ORDER BY pos) THEN 0 ELSE 1 END AS is_start
FROM d66_rle_inputs), grouped AS (SELECT pos, val, SUM(is_start) OVER (ORDER BY pos ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS grp
FROM marked) SELECT grp, MIN(val) AS val, COUNT(*) AS run_len, MIN(pos) AS first_pos, MAX(pos) AS last_pos
FROM grouped
GROUP BY grp;
INSERT OR IGNORE INTO run_length_encode_d66_meta VALUES ('module', 'run_length_encode_d66');
