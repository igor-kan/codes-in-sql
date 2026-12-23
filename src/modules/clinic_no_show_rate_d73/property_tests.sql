CREATE TEMP TABLE _clinic_no_show_rate_d73_prop(flag INTEGER);
CREATE TEMP TRIGGER _clinic_no_show_rate_d73_prop_trg BEFORE INSERT ON _clinic_no_show_rate_d73_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d73_clinic_attendance) = 2 AND (SELECT SUM(scheduled) FROM v_d73_clinic_attendance) = 8 AND (SELECT COUNT(*) FROM v_d73_clinic_attendance WHERE attended + no_shows > scheduled) = 0 AND (SELECT COUNT(*) FROM v_d73_clinic_attendance WHERE no_show_pct < 0 OR no_show_pct > 100) = 0) THEN RAISE(ABORT, 'property assertion failed for clinic_no_show_rate_d73') END; END;
INSERT INTO _clinic_no_show_rate_d73_prop VALUES (1);
