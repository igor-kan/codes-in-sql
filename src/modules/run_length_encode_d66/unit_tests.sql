INSERT INTO d66_rle_inputs VALUES (1, 5), (2, 5), (3, 5), (4, 7), (5, 7), (6, 9), (7, 5);
CREATE TEMP TABLE _run_length_encode_d66_chk(flag INTEGER);
CREATE TEMP TRIGGER _run_length_encode_d66_chk_trg BEFORE INSERT ON _run_length_encode_d66_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d66_rle) = 4 AND (SELECT run_len FROM v_d66_rle WHERE first_pos = 1) = 3 AND (SELECT val FROM v_d66_rle WHERE first_pos = 1) = 5 AND (SELECT SUM(run_len) FROM v_d66_rle) = 7) THEN RAISE(ABORT, 'unit assertion failed for run_length_encode_d66') END; END;
INSERT INTO _run_length_encode_d66_chk VALUES (1);
