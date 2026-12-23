INSERT INTO d1223_equity VALUES (1,100),(2,120),(3,90),(4,110),(5,130);
CREATE TEMP TABLE _drawdown_peak_d1223_chk(flag INTEGER);
CREATE TEMP TRIGGER _drawdown_peak_d1223_chk_trg BEFORE INSERT ON _drawdown_peak_d1223_chk
BEGIN SELECT CASE WHEN NOT ((SELECT ROUND(MAX(dd_frac), 4) FROM v_d1223_dd) = 0.25) THEN RAISE(ABORT, 'unit assertion failed for drawdown_peak_d1223') END; END;
INSERT INTO _drawdown_peak_d1223_chk VALUES (1);
