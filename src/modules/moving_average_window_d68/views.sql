CREATE VIEW v_d68_ma AS SELECT id, t, val, AVG(val) OVER (ORDER BY t ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS ma3
FROM d68_ma_series;
INSERT OR IGNORE INTO moving_average_window_d68_meta VALUES ('module', 'moving_average_window_d68');
