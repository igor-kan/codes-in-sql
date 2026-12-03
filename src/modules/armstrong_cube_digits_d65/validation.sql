INSERT INTO armstrong_cube_digits_d65_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM armstrong_cube_digits_d65_runs
WHERE ok = 1;
