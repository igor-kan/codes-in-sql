CREATE TEMP TABLE _inventory_reorder_point_d71_prop(flag INTEGER);
CREATE TEMP TRIGGER _inventory_reorder_point_d71_prop_trg BEFORE INSERT ON _inventory_reorder_point_d71_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d71_reorder) = 3 AND (SELECT SUM(needs_reorder) FROM v_d71_reorder) = 1 AND (SELECT COUNT(*) FROM v_d71_reorder WHERE reorder_point <= 0) = 0 AND (SELECT COUNT(*) FROM v_d71_reorder WHERE avg_daily <= 0) = 0) THEN RAISE(ABORT, 'property assertion failed for inventory_reorder_point_d71') END; END;
INSERT INTO _inventory_reorder_point_d71_prop VALUES (1);
