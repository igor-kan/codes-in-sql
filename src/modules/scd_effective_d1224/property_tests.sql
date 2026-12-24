CREATE TEMP TABLE _scd_effective_d1224_prop(flag INTEGER);
CREATE TEMP TRIGGER _scd_effective_d1224_prop_trg BEFORE INSERT ON _scd_effective_d1224_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d1224_point) = 3) THEN RAISE(ABORT, 'property assertion failed for scd_effective_d1224') END; END;
INSERT INTO _scd_effective_d1224_prop VALUES (1);
