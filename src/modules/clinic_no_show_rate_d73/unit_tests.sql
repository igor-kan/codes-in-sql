INSERT INTO d73_appointments VALUES (1, 'N1', 'attended'), (2, 'N1', 'attended'), (3, 'N1', 'attended'), (4, 'N1', 'no_show'), (5, 'N2', 'attended'), (6, 'N2', 'attended'), (7, 'N2', 'cancelled'), (8, 'N2', 'cancelled');
CREATE TEMP TABLE _clinic_no_show_rate_d73_chk(flag INTEGER);
CREATE TEMP TRIGGER _clinic_no_show_rate_d73_chk_trg BEFORE INSERT ON _clinic_no_show_rate_d73_chk
BEGIN SELECT CASE WHEN NOT ((SELECT scheduled FROM v_d73_clinic_attendance WHERE clinic = 'N1') = 4 AND (SELECT attended FROM v_d73_clinic_attendance WHERE clinic = 'N1') = 3 AND (SELECT no_shows FROM v_d73_clinic_attendance WHERE clinic = 'N1') = 1 AND (SELECT no_show_pct FROM v_d73_clinic_attendance WHERE clinic = 'N1') = 25.0 AND (SELECT no_show_pct FROM v_d73_clinic_attendance WHERE clinic = 'N2') = 0.0) THEN RAISE(ABORT, 'unit assertion failed for clinic_no_show_rate_d73') END; END;
INSERT INTO _clinic_no_show_rate_d73_chk VALUES (1);
