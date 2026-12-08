INSERT INTO d67_pop_inputs VALUES (1, 13), (2, 255), (3, 0), (4, 1);
CREATE TEMP TABLE _binary_popcount_d67_chk(flag INTEGER);
CREATE TEMP TRIGGER _binary_popcount_d67_chk_trg BEFORE INSERT ON _binary_popcount_d67_chk
BEGIN SELECT CASE WHEN NOT ((SELECT popcount FROM v_d67_pop WHERE id = 1) = 3 AND (SELECT popcount FROM v_d67_pop WHERE id = 2) = 8 AND (SELECT popcount FROM v_d67_pop WHERE id = 3) = 0 AND (SELECT popcount FROM v_d67_pop WHERE id = 4) = 1 AND (SELECT COUNT(*) FROM v_d67_pop) = 4) THEN RAISE(ABORT, 'unit assertion failed for binary_popcount_d67') END; END;
INSERT INTO _binary_popcount_d67_chk VALUES (1);
