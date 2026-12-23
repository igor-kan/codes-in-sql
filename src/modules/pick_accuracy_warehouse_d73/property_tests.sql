CREATE TEMP TABLE _pick_accuracy_warehouse_d73_prop(flag INTEGER);
CREATE TEMP TRIGGER _pick_accuracy_warehouse_d73_prop_trg BEFORE INSERT ON _pick_accuracy_warehouse_d73_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d73_pick_accuracy) = 2 AND (SELECT SUM(lines) FROM v_d73_pick_accuracy) = 3 AND (SELECT COUNT(*) FROM v_d73_pick_accuracy WHERE error_units > picked_units) = 0 AND (SELECT COUNT(*) FROM v_d73_pick_accuracy WHERE accuracy_pct < 0 OR accuracy_pct > 100) = 0) THEN RAISE(ABORT, 'property assertion failed for pick_accuracy_warehouse_d73') END; END;
INSERT INTO _pick_accuracy_warehouse_d73_prop VALUES (1);
