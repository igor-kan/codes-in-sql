INSERT INTO d65_pop_inputs VALUES (1, 7), (2, 8), (3, 255), (4, 0);
CREATE TEMP TABLE _popcount_bit_weight_d65_chk(flag INTEGER);
CREATE TEMP TRIGGER _popcount_bit_weight_d65_chk_trg BEFORE INSERT ON _popcount_bit_weight_d65_chk
BEGIN SELECT CASE WHEN NOT ((SELECT popcount FROM v_d65_popcount WHERE id = 1) = 3 AND (SELECT popcount FROM v_d65_popcount WHERE id = 2) = 1 AND (SELECT popcount FROM v_d65_popcount WHERE id = 3) = 8 AND (SELECT popcount FROM v_d65_popcount WHERE id = 4) = 0 AND (SELECT COUNT(*) FROM v_d65_popcount) = 4) THEN RAISE(ABORT, 'unit assertion failed for popcount_bit_weight_d65') END; END;
INSERT INTO _popcount_bit_weight_d65_chk VALUES (1);
