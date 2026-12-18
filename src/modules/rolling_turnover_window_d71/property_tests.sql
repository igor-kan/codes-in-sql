CREATE TEMP TABLE _rolling_turnover_window_d71_prop(flag INTEGER);
CREATE TEMP TRIGGER _rolling_turnover_window_d71_prop_trg BEFORE INSERT ON _rolling_turnover_window_d71_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d71_turnover) = 4 AND (SELECT cogs3 FROM v_d71_turnover WHERE day = 4) = 90 AND (SELECT COUNT(*) FROM v_d71_turnover WHERE turnover3 <= 0) = 0 AND (SELECT SUM(cogs3) FROM v_d71_turnover) = 190) THEN RAISE(ABORT, 'property assertion failed for rolling_turnover_window_d71') END; END;
INSERT INTO _rolling_turnover_window_d71_prop VALUES (1);
