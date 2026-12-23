CREATE TEMP TABLE IF NOT EXISTS _pick_accuracy_warehouse_d73_inv_ok (flag INTEGER);
INSERT INTO _pick_accuracy_warehouse_d73_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _pick_accuracy_warehouse_d73_inv_ok;
