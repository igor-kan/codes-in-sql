CREATE TEMP TABLE _solar_capacity_factor_d73_prop(flag INTEGER);
CREATE TEMP TRIGGER _solar_capacity_factor_d73_prop_trg BEFORE INSERT ON _solar_capacity_factor_d73_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d73_capacity_factor) = 2 AND (SELECT SUM(readings) FROM v_d73_capacity_factor) = 3 AND (SELECT COUNT(*) FROM v_d73_capacity_factor WHERE capacity_factor_pct < 0 OR capacity_factor_pct > 100) = 0 AND (SELECT COUNT(*) FROM v_d73_capacity_factor WHERE peak_ratio_pct < 0 OR peak_ratio_pct > 100) = 0) THEN RAISE(ABORT, 'property assertion failed for solar_capacity_factor_d73') END; END;
INSERT INTO _solar_capacity_factor_d73_prop VALUES (1);
