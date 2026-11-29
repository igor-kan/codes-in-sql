CREATE TEMP TABLE _ols_slope_normal_d62_prop(flag INTEGER);
CREATE TEMP TRIGGER _ols_slope_normal_d62_prop_trg BEFORE INSERT ON _ols_slope_normal_d62_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d62_ols WHERE slope_den <= 0) = 0 AND (SELECT 2*(SELECT slope_num FROM v_d62_ols WHERE series_id=2)) = (SELECT 3*(SELECT slope_den FROM v_d62_ols WHERE series_id=2))) THEN RAISE(ABORT, 'property assertion failed for ols_slope_normal_d62') END; END;
INSERT INTO _ols_slope_normal_d62_prop VALUES (1);
