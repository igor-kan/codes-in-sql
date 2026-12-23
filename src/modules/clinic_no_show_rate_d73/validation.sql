INSERT INTO clinic_no_show_rate_d73_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM clinic_no_show_rate_d73_runs
WHERE ok = 1;
