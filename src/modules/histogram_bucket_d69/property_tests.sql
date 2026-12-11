CREATE TEMP TABLE _histogram_bucket_d69_prop(flag INTEGER);
CREATE TEMP TRIGGER _histogram_bucket_d69_prop_trg BEFORE INSERT ON _histogram_bucket_d69_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d69_hist) = 3 AND (SELECT SUM(cnt) FROM v_d69_hist) = 6 AND (SELECT COUNT(*) FROM v_d69_hist WHERE cnt < 1) = 0 AND (SELECT MAX(bucket) FROM v_d69_hist) = 20 AND (SELECT MIN(bucket) FROM v_d69_hist) = 0) THEN RAISE(ABORT, 'property assertion failed for histogram_bucket_d69') END; END;
INSERT INTO _histogram_bucket_d69_prop VALUES (1);
