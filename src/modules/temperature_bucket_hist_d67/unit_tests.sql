INSERT INTO d67_readings VALUES (1, -5.0), (2, 10.0), (3, 18.0), (4, 22.0), (5, 30.0), (6, 40.0), (7, 15.0);
CREATE TEMP TABLE _temperature_bucket_hist_d67_chk(flag INTEGER);
CREATE TEMP TRIGGER _temperature_bucket_hist_d67_chk_trg BEFORE INSERT ON _temperature_bucket_hist_d67_chk
BEGIN SELECT CASE WHEN NOT ((SELECT SUM(cnt) FROM v_d67_temp_bucket) = 7 AND (SELECT cnt FROM v_d67_temp_bucket WHERE bucket = 'cool') = 3 AND (SELECT cnt FROM v_d67_temp_bucket WHERE bucket = 'warm') = 2 AND (SELECT cnt FROM v_d67_temp_bucket WHERE bucket = 'freezing') = 1) THEN RAISE(ABORT, 'unit assertion failed for temperature_bucket_hist_d67') END; END;
INSERT INTO _temperature_bucket_hist_d67_chk VALUES (1);
