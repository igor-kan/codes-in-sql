INSERT INTO rolling_turnover_window_d71_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM rolling_turnover_window_d71_runs
WHERE ok = 1;
