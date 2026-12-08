INSERT INTO collatz_convergence_d66_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM collatz_convergence_d66_runs
WHERE ok = 1;
