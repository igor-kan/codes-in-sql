CREATE VIEW v_d64_simpson AS WITH agg AS (SELECT site_id, SUM(cnt) AS n, SUM(cnt * (cnt - 1)) AS num
FROM d64_simpson_counts
GROUP BY site_id) SELECT site_id, n, num, (num * 1000) / (n * (n - 1)) AS simpson_x1000
FROM agg
WHERE n >= 2;
INSERT OR IGNORE INTO simpson_diversity_index_d64_meta VALUES ('module', 'simpson_diversity_index_d64');
