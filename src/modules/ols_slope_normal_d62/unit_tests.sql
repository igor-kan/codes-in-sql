INSERT INTO d62_reg_points VALUES (1,1,2),(1,2,4),(1,3,6),(2,1,1),(2,2,2),(2,3,4);
CREATE TEMP TABLE _ols_slope_normal_d62_chk(flag INTEGER);
CREATE TEMP TRIGGER _ols_slope_normal_d62_chk_trg BEFORE INSERT ON _ols_slope_normal_d62_chk
BEGIN SELECT CASE WHEN NOT ((SELECT slope_num FROM v_d62_ols WHERE series_id=1) = 12 AND (SELECT slope_den FROM v_d62_ols WHERE series_id=1) = 6) THEN RAISE(ABORT, 'unit assertion failed for ols_slope_normal_d62') END; END;
INSERT INTO _ols_slope_normal_d62_chk VALUES (1);
