CREATE TEMP TABLE _moving_average_window_d68_prop(flag INTEGER);
CREATE TEMP TRIGGER _moving_average_window_d68_prop_trg BEFORE INSERT ON _moving_average_window_d68_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d68_ma) = 5 AND (SELECT COUNT(*) FROM v_d68_ma WHERE ma3 < 10.0 OR ma3 > 50.0) = 0 AND (SELECT COUNT(*) FROM v_d68_ma WHERE ma3 > val) = 0) THEN RAISE(ABORT, 'property assertion failed for moving_average_window_d68') END; END;
INSERT INTO _moving_average_window_d68_prop VALUES (1);
