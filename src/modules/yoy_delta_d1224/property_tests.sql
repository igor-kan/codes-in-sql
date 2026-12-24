CREATE TEMP TABLE _yoy_delta_d1224_prop(flag INTEGER);
CREATE TEMP TRIGGER _yoy_delta_d1224_prop_trg BEFORE INSERT ON _yoy_delta_d1224_prop
BEGIN SELECT CASE WHEN NOT ((SELECT prev_rev IS NULL FROM v_d1224_yoy WHERE seg='CLOUD' AND yr=2023) = 1) THEN RAISE(ABORT, 'property assertion failed for yoy_delta_d1224') END; END;
INSERT INTO _yoy_delta_d1224_prop VALUES (1);
