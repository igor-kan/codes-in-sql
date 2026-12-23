CREATE TEMP TABLE _drawdown_peak_d1223_prop(flag INTEGER);
CREATE TEMP TRIGGER _drawdown_peak_d1223_prop_trg BEFORE INSERT ON _drawdown_peak_d1223_prop
BEGIN SELECT CASE WHEN NOT ((SELECT MIN(dd_frac >= 0.0 AND dd_frac <= 1.0) FROM v_d1223_dd) = 1) THEN RAISE(ABORT, 'property assertion failed for drawdown_peak_d1223') END; END;
INSERT INTO _drawdown_peak_d1223_prop VALUES (1);
