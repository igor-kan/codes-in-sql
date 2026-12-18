INSERT INTO d71_sku_demand VALUES ('A', 1, 60, 4), ('A', 2, 40, 4), ('A', 3, 50, 4), ('B', 1, 100, 1), ('B', 2, 100, 1), ('B', 3, 100, 1), ('C', 1, 10, 2), ('C', 2, 10, 2), ('C', 3, 10, 2);
CREATE TEMP TABLE _inventory_reorder_point_d71_chk(flag INTEGER);
CREATE TEMP TRIGGER _inventory_reorder_point_d71_chk_trg BEFORE INSERT ON _inventory_reorder_point_d71_chk
BEGIN SELECT CASE WHEN NOT ((SELECT avg_daily FROM v_d71_reorder WHERE sku = 'A') = 50.0 AND (SELECT reorder_point FROM v_d71_reorder WHERE sku = 'A') = 300.0 AND (SELECT needs_reorder FROM v_d71_reorder WHERE sku = 'A') = 1 AND (SELECT needs_reorder FROM v_d71_reorder WHERE sku = 'B') = 0 AND (SELECT needs_reorder FROM v_d71_reorder WHERE sku = 'C') = 0) THEN RAISE(ABORT, 'unit assertion failed for inventory_reorder_point_d71') END; END;
INSERT INTO _inventory_reorder_point_d71_chk VALUES (1);
