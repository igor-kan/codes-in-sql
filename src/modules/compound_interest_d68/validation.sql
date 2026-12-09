INSERT INTO compound_interest_d68_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM compound_interest_d68_runs
WHERE ok = 1;
