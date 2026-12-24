INSERT INTO d1224_sensor VALUES ('S1',1,10),('S1',2,20),('S1',3,30),('S1',4,40);
CREATE TEMP TABLE _moving_avg5_d1224_chk(flag INTEGER);
CREATE TEMP TRIGGER _moving_avg5_d1224_chk_trg BEFORE INSERT ON _moving_avg5_d1224_chk
BEGIN SELECT CASE WHEN NOT ((SELECT sma3 FROM v_d1224_sma3 WHERE sid='S1' AND ts=3) = 20.0 AND (SELECT sma3 FROM v_d1224_sma3 WHERE sid='S1' AND ts=4) = 30.0) THEN RAISE(ABORT, 'unit assertion failed for moving_avg5_d1224') END; END;
INSERT INTO _moving_avg5_d1224_chk VALUES (1);
