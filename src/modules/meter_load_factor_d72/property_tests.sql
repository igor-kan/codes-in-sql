CREATE TEMP TABLE _meter_load_factor_d72_prop(flag INTEGER);
CREATE TEMP TRIGGER _meter_load_factor_d72_prop_trg BEFORE INSERT ON _meter_load_factor_d72_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d72_load_factor) = 2 AND (SELECT SUM(total_kwh) FROM v_d72_load_factor) = 768.0 AND (SELECT COUNT(*) FROM v_d72_load_factor WHERE load_factor <= 0 OR load_factor > 1) = 0 AND (SELECT COUNT(*) FROM v_d72_load_factor WHERE avg_demand_kw > max_peak_kw) = 0) THEN RAISE(ABORT, 'property assertion failed for meter_load_factor_d72') END; END;
INSERT INTO _meter_load_factor_d72_prop VALUES (1);
