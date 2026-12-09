INSERT INTO d68_ma_series VALUES (1, 1, 10.0), (2, 2, 20.0), (3, 3, 30.0), (4, 4, 40.0), (5, 5, 50.0);
CREATE TEMP TABLE _moving_average_window_d68_chk(flag INTEGER);
CREATE TEMP TRIGGER _moving_average_window_d68_chk_trg BEFORE INSERT ON _moving_average_window_d68_chk
BEGIN SELECT CASE WHEN NOT ((SELECT ma3 FROM v_d68_ma WHERE t = 3) = 20.0 AND (SELECT ma3 FROM v_d68_ma WHERE t = 4) = 30.0 AND (SELECT ma3 FROM v_d68_ma WHERE t = 5) = 40.0 AND (SELECT ma3 FROM v_d68_ma WHERE t = 1) = 10.0 AND (SELECT ma3 FROM v_d68_ma WHERE t = 2) = 15.0) THEN RAISE(ABORT, 'unit assertion failed for moving_average_window_d68') END; END;
INSERT INTO _moving_average_window_d68_chk VALUES (1);
