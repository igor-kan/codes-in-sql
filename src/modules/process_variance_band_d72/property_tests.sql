CREATE TEMP TABLE _process_variance_band_d72_prop(flag INTEGER);
CREATE TEMP TRIGGER _process_variance_band_d72_prop_trg BEFORE INSERT ON _process_variance_band_d72_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d72_process) = 2 AND (SELECT SUM(readings) FROM v_d72_process) = 5 AND (SELECT COUNT(*) FROM v_d72_process WHERE pop_variance < 0) = 0 AND (SELECT COUNT(*) FROM v_d72_process WHERE out_of_tolerance > readings) = 0) THEN RAISE(ABORT, 'property assertion failed for process_variance_band_d72') END; END;
INSERT INTO _process_variance_band_d72_prop VALUES (1);
