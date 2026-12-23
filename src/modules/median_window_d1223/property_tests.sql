CREATE TEMP TABLE _median_window_d1223_prop(flag INTEGER);
CREATE TEMP TRIGGER _median_window_d1223_prop_trg BEFORE INSERT ON _median_window_d1223_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d1223_median) = 2) THEN RAISE(ABORT, 'property assertion failed for median_window_d1223') END; END;
INSERT INTO _median_window_d1223_prop VALUES (1);
