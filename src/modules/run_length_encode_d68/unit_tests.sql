INSERT INTO d68_rle_words VALUES (1, 'aaabbc'), (2, 'xyz'), (3, 'zzzz');
CREATE TEMP TABLE _run_length_encode_d68_chk(flag INTEGER);
CREATE TEMP TRIGGER _run_length_encode_d68_chk_trg BEFORE INSERT ON _run_length_encode_d68_chk
BEGIN SELECT CASE WHEN NOT ((SELECT run_len FROM v_d68_rle WHERE id = 1 AND run_char = 'a') = 3 AND (SELECT run_len FROM v_d68_rle WHERE id = 1 AND run_char = 'b') = 2 AND (SELECT run_len FROM v_d68_rle WHERE id = 1 AND run_char = 'c') = 1 AND (SELECT COUNT(*) FROM v_d68_rle WHERE id = 1) = 3 AND (SELECT run_len FROM v_d68_rle WHERE id = 3 AND run_char = 'z') = 4) THEN RAISE(ABORT, 'unit assertion failed for run_length_encode_d68') END; END;
INSERT INTO _run_length_encode_d68_chk VALUES (1);
