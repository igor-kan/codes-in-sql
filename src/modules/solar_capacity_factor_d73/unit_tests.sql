INSERT INTO d73_solar_hourly VALUES (1, 'P1', 50, 100), (2, 'P1', 100, 100), (3, 'P2', 20, 80);
CREATE TEMP TABLE _solar_capacity_factor_d73_chk(flag INTEGER);
CREATE TEMP TRIGGER _solar_capacity_factor_d73_chk_trg BEFORE INSERT ON _solar_capacity_factor_d73_chk
BEGIN SELECT CASE WHEN NOT ((SELECT readings FROM v_d73_capacity_factor WHERE plant_id = 'P1') = 2 AND (SELECT total_mwh FROM v_d73_capacity_factor WHERE plant_id = 'P1') = 150.0 AND (SELECT capacity_factor_pct FROM v_d73_capacity_factor WHERE plant_id = 'P1') = 75.0 AND (SELECT peak_ratio_pct FROM v_d73_capacity_factor WHERE plant_id = 'P1') = 100.0 AND (SELECT capacity_factor_pct FROM v_d73_capacity_factor WHERE plant_id = 'P2') = 25.0) THEN RAISE(ABORT, 'unit assertion failed for solar_capacity_factor_d73') END; END;
INSERT INTO _solar_capacity_factor_d73_chk VALUES (1);
