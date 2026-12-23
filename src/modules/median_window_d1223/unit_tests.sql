INSERT INTO d1223_obs VALUES ('ODD',10),('ODD',2),('ODD',5),('EVEN',1),('EVEN',3),('EVEN',5),('EVEN',9);
CREATE TEMP TABLE _median_window_d1223_chk(flag INTEGER);
CREATE TEMP TRIGGER _median_window_d1223_chk_trg BEFORE INSERT ON _median_window_d1223_chk
BEGIN SELECT CASE WHEN NOT ((SELECT med FROM v_d1223_median WHERE grp='ODD') = 5.0 AND (SELECT med FROM v_d1223_median WHERE grp='EVEN') = 4.0) THEN RAISE(ABORT, 'unit assertion failed for median_window_d1223') END; END;
INSERT INTO _median_window_d1223_chk VALUES (1);
