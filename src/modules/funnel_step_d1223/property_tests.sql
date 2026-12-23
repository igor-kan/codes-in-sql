CREATE TEMP TABLE _funnel_step_d1223_prop(flag INTEGER);
CREATE TEMP TRIGGER _funnel_step_d1223_prop_trg BEFORE INSERT ON _funnel_step_d1223_prop
BEGIN SELECT CASE WHEN NOT ((SELECT s3 <= s2 AND s2 <= s1 FROM v_d1223_funnel) = 1) THEN RAISE(ABORT, 'property assertion failed for funnel_step_d1223') END; END;
INSERT INTO _funnel_step_d1223_prop VALUES (1);
