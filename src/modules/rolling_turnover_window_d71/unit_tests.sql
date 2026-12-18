INSERT INTO d71_daily_stock VALUES (1, 10, 100), (2, 20, 100), (3, 30, 100), (4, 40, 100);
CREATE TEMP TABLE _rolling_turnover_window_d71_chk(flag INTEGER);
CREATE TEMP TRIGGER _rolling_turnover_window_d71_chk_trg BEFORE INSERT ON _rolling_turnover_window_d71_chk
BEGIN SELECT CASE WHEN NOT ((SELECT turnover3 FROM v_d71_turnover WHERE day = 1) = 0.1 AND (SELECT turnover3 FROM v_d71_turnover WHERE day = 2) = 0.3 AND (SELECT turnover3 FROM v_d71_turnover WHERE day = 3) = 0.6 AND (SELECT turnover3 FROM v_d71_turnover WHERE day = 4) = 0.9) THEN RAISE(ABORT, 'unit assertion failed for rolling_turnover_window_d71') END; END;
INSERT INTO _rolling_turnover_window_d71_chk VALUES (1);
