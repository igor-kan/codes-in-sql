INSERT INTO d68_zeller_dates VALUES (1, 2000, 1, 1), (2, 2024, 2, 29), (3, 2021, 12, 25), (4, 2023, 6, 15);
CREATE TEMP TABLE _zeller_weekday_d68_chk(flag INTEGER);
CREATE TEMP TRIGGER _zeller_weekday_d68_chk_trg BEFORE INSERT ON _zeller_weekday_d68_chk
BEGIN SELECT CASE WHEN NOT ((SELECT day_name FROM v_d68_zeller WHERE id = 1) = 'Saturday' AND (SELECT day_name FROM v_d68_zeller WHERE id = 2) = 'Thursday' AND (SELECT day_name FROM v_d68_zeller WHERE id = 3) = 'Saturday' AND (SELECT day_name FROM v_d68_zeller WHERE id = 4) = 'Thursday') THEN RAISE(ABORT, 'unit assertion failed for zeller_weekday_d68') END; END;
INSERT INTO _zeller_weekday_d68_chk VALUES (1);
