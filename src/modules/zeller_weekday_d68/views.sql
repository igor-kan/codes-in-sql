CREATE VIEW v_d68_zeller AS WITH adj AS (SELECT id, d, CASE WHEN m0 < 3 THEN m0 + 12 ELSE m0 END AS m, CASE WHEN m0 < 3 THEN y - 1 ELSE y END AS yy
FROM d68_zeller_dates), calc AS (SELECT id, (d + (13 * (m + 1)) / 5 + (yy % 100) + ((yy % 100) / 4) + ((yy / 100) / 4) + 5 * (yy / 100)) % 7 AS h
FROM adj) SELECT id, h, CASE h WHEN 0 THEN 'Saturday' WHEN 1 THEN 'Sunday' WHEN 2 THEN 'Monday' WHEN 3 THEN 'Tuesday' WHEN 4 THEN 'Wednesday' WHEN 5 THEN 'Thursday' ELSE 'Friday' END AS day_name
FROM calc;
INSERT OR IGNORE INTO zeller_weekday_d68_meta VALUES ('module', 'zeller_weekday_d68');
