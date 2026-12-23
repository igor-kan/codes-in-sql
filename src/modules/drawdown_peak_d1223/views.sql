CREATE VIEW v_d1223_dd AS WITH hw AS (SELECT day_idx, equity, MAX(equity) OVER (ORDER BY day_idx ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS peak
FROM d1223_equity) SELECT day_idx, equity, peak, (peak - equity) / peak AS dd_frac
FROM hw;
INSERT OR IGNORE INTO drawdown_peak_d1223_meta VALUES ('module', 'drawdown_peak_d1223');
