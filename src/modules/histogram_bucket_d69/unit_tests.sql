INSERT INTO d69_hist_values VALUES (1, 1), (2, 5), (3, 12), (4, 15), (5, 19), (6, 25);
CREATE TEMP TABLE _histogram_bucket_d69_chk(flag INTEGER);
CREATE TEMP TRIGGER _histogram_bucket_d69_chk_trg BEFORE INSERT ON _histogram_bucket_d69_chk
BEGIN SELECT CASE WHEN NOT ((SELECT cnt FROM v_d69_hist WHERE bucket = 0) = 2 AND (SELECT cnt FROM v_d69_hist WHERE bucket = 10) = 3 AND (SELECT cnt FROM v_d69_hist WHERE bucket = 20) = 1 AND (SELECT lo FROM v_d69_hist WHERE bucket = 10) = 12 AND (SELECT COUNT(*) FROM v_d69_hist) = 3) THEN RAISE(ABORT, 'unit assertion failed for histogram_bucket_d69') END; END;
INSERT INTO _histogram_bucket_d69_chk VALUES (1);
