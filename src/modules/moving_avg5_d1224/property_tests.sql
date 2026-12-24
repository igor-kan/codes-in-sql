CREATE TEMP TABLE _moving_avg5_d1224_prop(flag INTEGER);
CREATE TEMP TRIGGER _moving_avg5_d1224_prop_trg BEFORE INSERT ON _moving_avg5_d1224_prop
BEGIN SELECT CASE WHEN NOT ((SELECT MIN(sma3 >= lo3 AND sma3 <= hi3) FROM v_d1224_sma3) = 1) THEN RAISE(ABORT, 'property assertion failed for moving_avg5_d1224') END; END;
INSERT INTO _moving_avg5_d1224_prop VALUES (1);
