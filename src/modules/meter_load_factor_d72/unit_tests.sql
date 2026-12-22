INSERT INTO d72_meter_daily VALUES ('M1', 1, 240, 20), ('M1', 2, 240, 10), ('M2', 1, 288, 12);
CREATE TEMP TABLE _meter_load_factor_d72_chk(flag INTEGER);
CREATE TEMP TRIGGER _meter_load_factor_d72_chk_trg BEFORE INSERT ON _meter_load_factor_d72_chk
BEGIN SELECT CASE WHEN NOT ((SELECT avg_demand_kw FROM v_d72_load_factor WHERE meter_id = 'M1') = 10.0 AND (SELECT load_factor FROM v_d72_load_factor WHERE meter_id = 'M1') = 0.5 AND (SELECT max_peak_kw FROM v_d72_load_factor WHERE meter_id = 'M1') = 20.0 AND (SELECT load_factor FROM v_d72_load_factor WHERE meter_id = 'M2') = 1.0) THEN RAISE(ABORT, 'unit assertion failed for meter_load_factor_d72') END; END;
INSERT INTO _meter_load_factor_d72_chk VALUES (1);
