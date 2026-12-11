INSERT INTO straight_line_depreciation_d69_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM straight_line_depreciation_d69_runs
WHERE ok = 1;
