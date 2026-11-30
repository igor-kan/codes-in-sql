CREATE VIEW v_d63_spearman AS WITH xr AS (SELECT dataset_id, pair_id, x, ROW_NUMBER() OVER (PARTITION BY dataset_id ORDER BY x ASC, pair_id ASC) AS rx
FROM d63_spearman_obs), yr AS (SELECT dataset_id, pair_id, y, ROW_NUMBER() OVER (PARTITION BY dataset_id ORDER BY y ASC, pair_id ASC) AS ry
FROM d63_spearman_obs), joined AS (SELECT xr.dataset_id AS dataset_id, (xr.rx - yr.ry) * (xr.rx - yr.ry) AS d2
FROM xr JOIN yr ON yr.dataset_id = xr.dataset_id AND yr.pair_id = xr.pair_id), agg AS (SELECT dataset_id, COUNT(*) AS n, SUM(d2) AS sd2
FROM joined
GROUP BY dataset_id) SELECT dataset_id, n, sd2, (n * (n * n - 1) - 6 * sd2) AS rho_num, (n * (n * n - 1)) AS rho_den
FROM agg;
INSERT OR IGNORE INTO spearman_rank_corr_d63_meta VALUES ('module', 'spearman_rank_corr_d63');
