CREATE TEMP TABLE _running_bal_d1224_prop(flag INTEGER);
CREATE TEMP TRIGGER _running_bal_d1224_prop_trg BEFORE INSERT ON _running_bal_d1224_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d1224_bal) = 5) THEN RAISE(ABORT, 'property assertion failed for running_bal_d1224') END; END;
INSERT INTO _running_bal_d1224_prop VALUES (1);
