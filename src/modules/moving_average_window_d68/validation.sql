INSERT INTO moving_average_window_d68_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM moving_average_window_d68_runs
WHERE ok = 1;
