CREATE TEMP TABLE _binary_popcount_d67_prop(flag INTEGER);
CREATE TEMP TRIGGER _binary_popcount_d67_prop_trg BEFORE INSERT ON _binary_popcount_d67_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d67_pop WHERE popcount < 0 OR popcount > 8) = 0 AND (SELECT SUM(popcount) FROM v_d67_pop) = 12 AND (SELECT COUNT(*) FROM v_d67_pop) = 4) THEN RAISE(ABORT, 'property assertion failed for binary_popcount_d67') END; END;
INSERT INTO _binary_popcount_d67_prop VALUES (1);
