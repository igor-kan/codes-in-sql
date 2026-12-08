CREATE TEMP TABLE _run_length_encode_d66_prop(flag INTEGER);
CREATE TEMP TRIGGER _run_length_encode_d66_prop_trg BEFORE INSERT ON _run_length_encode_d66_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d66_rle WHERE run_len < 1) = 0 AND (SELECT SUM(run_len) FROM v_d66_rle) = 7 AND (SELECT COUNT(*) FROM v_d66_rle) = 4) THEN RAISE(ABORT, 'property assertion failed for run_length_encode_d66') END; END;
INSERT INTO _run_length_encode_d66_prop VALUES (1);
