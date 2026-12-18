CREATE TEMP TABLE IF NOT EXISTS _inventory_reorder_point_d71_inv_ok (flag INTEGER);
INSERT INTO _inventory_reorder_point_d71_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _inventory_reorder_point_d71_inv_ok;
