INSERT INTO prime_trial_division_d69_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM prime_trial_division_d69_runs
WHERE ok = 1;
