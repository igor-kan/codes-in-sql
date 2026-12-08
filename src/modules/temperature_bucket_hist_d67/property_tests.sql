CREATE TEMP TABLE _temperature_bucket_hist_d67_prop(flag INTEGER);
CREATE TEMP TRIGGER _temperature_bucket_hist_d67_prop_trg BEFORE INSERT ON _temperature_bucket_hist_d67_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d67_temp_bucket) = 4 AND (SELECT COUNT(*) FROM v_d67_temp_bucket WHERE cnt < 1) = 0 AND (SELECT SUM(cnt) FROM v_d67_temp_bucket) = 7) THEN RAISE(ABORT, 'property assertion failed for temperature_bucket_hist_d67') END; END;
INSERT INTO _temperature_bucket_hist_d67_prop VALUES (1);
