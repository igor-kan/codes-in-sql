INSERT INTO d1223_funnel VALUES (1,1,10),(1,2,20),(1,3,30),(2,1,10),(2,2,25),(3,1,10),(3,2,5);
CREATE TEMP TABLE _funnel_step_d1223_chk(flag INTEGER);
CREATE TEMP TRIGGER _funnel_step_d1223_chk_trg BEFORE INSERT ON _funnel_step_d1223_chk
BEGIN SELECT CASE WHEN NOT ((SELECT s1 FROM v_d1223_funnel) = 3 AND (SELECT s2 FROM v_d1223_funnel) = 2 AND (SELECT s3 FROM v_d1223_funnel) = 1) THEN RAISE(ABORT, 'unit assertion failed for funnel_step_d1223') END; END;
INSERT INTO _funnel_step_d1223_chk VALUES (1);
