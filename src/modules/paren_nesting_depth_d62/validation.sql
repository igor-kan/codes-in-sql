INSERT INTO paren_nesting_depth_d62_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM paren_nesting_depth_d62_runs
WHERE ok = 1;
