CREATE TEMP TABLE _run_length_encode_d68_prop(flag INTEGER);
CREATE TEMP TRIGGER _run_length_encode_d68_prop_trg BEFORE INSERT ON _run_length_encode_d68_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d68_rle) = 7 AND (SELECT COUNT(*) FROM v_d68_rle WHERE run_len < 1) = 0 AND (SELECT SUM(run_len) FROM v_d68_rle WHERE id = 1) = 6 AND (SELECT MIN(start_pos) FROM v_d68_rle WHERE id = 1) = 1 AND (SELECT COUNT(*) FROM v_d68_rle WHERE id = 2) = 3) THEN RAISE(ABORT, 'property assertion failed for run_length_encode_d68') END; END;
INSERT INTO _run_length_encode_d68_prop VALUES (1);
