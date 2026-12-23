CREATE VIEW v_d73_clinic_attendance AS SELECT clinic, COUNT(*) AS scheduled, SUM(CASE WHEN status = 'attended' THEN 1 ELSE 0 END) AS attended, SUM(CASE WHEN status = 'no_show' THEN 1 ELSE 0 END) AS no_shows, ROUND(100.0 * SUM(CASE WHEN status = 'no_show' THEN 1 ELSE 0 END) / NULLIF(SUM(CASE WHEN status IN ('attended', 'no_show') THEN 1 ELSE 0 END), 0), 2) AS no_show_pct
FROM d73_appointments
GROUP BY clinic;
INSERT OR IGNORE INTO clinic_no_show_rate_d73_meta VALUES ('module', 'clinic_no_show_rate_d73');
