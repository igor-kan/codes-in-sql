INSERT INTO interval_merge_overlap_d66_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM interval_merge_overlap_d66_runs
WHERE ok = 1;
