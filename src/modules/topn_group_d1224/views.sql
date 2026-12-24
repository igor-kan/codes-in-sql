CREATE VIEW v_d1224_top2 AS WITH r AS (SELECT cat, item, score, DENSE_RANK() OVER (PARTITION BY cat ORDER BY score DESC) AS rk
FROM d1224_scores) SELECT cat, item, score, rk
FROM r
WHERE rk <= 2;
INSERT OR IGNORE INTO topn_group_d1224_meta VALUES ('module', 'topn_group_d1224');
