CREATE TEMP TABLE _popcount_bit_weight_d65_prop(flag INTEGER);
CREATE TEMP TRIGGER _popcount_bit_weight_d65_prop_trg BEFORE INSERT ON _popcount_bit_weight_d65_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d65_popcount p WHERE p.popcount < 0 OR p.popcount > (SELECT i.value FROM d65_pop_inputs i WHERE i.id = p.id)) = 0 AND (SELECT COUNT(*) FROM v_d65_popcount) = 4) THEN RAISE(ABORT, 'property assertion failed for popcount_bit_weight_d65') END; END;
INSERT INTO _popcount_bit_weight_d65_prop VALUES (1);
