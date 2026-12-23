INSERT INTO pick_accuracy_warehouse_d73_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM pick_accuracy_warehouse_d73_runs
WHERE ok = 1;
