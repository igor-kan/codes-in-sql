INSERT INTO funnel_step_d1223_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM funnel_step_d1223_runs
WHERE ok = 1;
