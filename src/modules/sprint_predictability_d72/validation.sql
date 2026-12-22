INSERT INTO sprint_predictability_d72_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM sprint_predictability_d72_runs
WHERE ok = 1;
