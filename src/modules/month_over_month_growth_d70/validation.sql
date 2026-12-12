INSERT INTO month_over_month_growth_d70_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM month_over_month_growth_d70_runs
WHERE ok = 1;
