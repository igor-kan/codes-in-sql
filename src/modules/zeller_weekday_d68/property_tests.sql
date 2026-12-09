CREATE TEMP TABLE _zeller_weekday_d68_prop(flag INTEGER);
CREATE TEMP TRIGGER _zeller_weekday_d68_prop_trg BEFORE INSERT ON _zeller_weekday_d68_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d68_zeller) = 4 AND (SELECT COUNT(*) FROM v_d68_zeller WHERE h < 0 OR h > 6) = 0 AND (SELECT COUNT(*) FROM v_d68_zeller WHERE day_name = 'Saturday') = 2 AND (SELECT COUNT(*) FROM v_d68_zeller WHERE day_name = 'Thursday') = 2) THEN RAISE(ABORT, 'property assertion failed for zeller_weekday_d68') END; END;
INSERT INTO _zeller_weekday_d68_prop VALUES (1);
