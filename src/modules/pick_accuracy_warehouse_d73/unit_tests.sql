INSERT INTO d73_pick_lines VALUES (1, 'K1', 100, 2), (2, 'K1', 100, 0), (3, 'K2', 50, 5);
CREATE TEMP TABLE _pick_accuracy_warehouse_d73_chk(flag INTEGER);
CREATE TEMP TRIGGER _pick_accuracy_warehouse_d73_chk_trg BEFORE INSERT ON _pick_accuracy_warehouse_d73_chk
BEGIN SELECT CASE WHEN NOT ((SELECT lines FROM v_d73_pick_accuracy WHERE picker = 'K1') = 2 AND (SELECT picked_units FROM v_d73_pick_accuracy WHERE picker = 'K1') = 200 AND (SELECT error_units FROM v_d73_pick_accuracy WHERE picker = 'K1') = 2 AND (SELECT accuracy_pct FROM v_d73_pick_accuracy WHERE picker = 'K1') = 99.0 AND (SELECT accuracy_pct FROM v_d73_pick_accuracy WHERE picker = 'K2') = 90.0) THEN RAISE(ABORT, 'unit assertion failed for pick_accuracy_warehouse_d73') END; END;
INSERT INTO _pick_accuracy_warehouse_d73_chk VALUES (1);
