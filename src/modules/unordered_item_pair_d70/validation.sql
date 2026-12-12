INSERT INTO unordered_item_pair_d70_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM unordered_item_pair_d70_runs
WHERE ok = 1;
