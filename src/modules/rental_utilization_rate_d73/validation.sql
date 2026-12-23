INSERT INTO rental_utilization_rate_d73_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM rental_utilization_rate_d73_runs
WHERE ok = 1;
