INSERT INTO control_chart_moving_range_d63_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM control_chart_moving_range_d63_runs
WHERE ok = 1;
