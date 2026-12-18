INSERT INTO inventory_reorder_point_d71_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM inventory_reorder_point_d71_runs
WHERE ok = 1;
