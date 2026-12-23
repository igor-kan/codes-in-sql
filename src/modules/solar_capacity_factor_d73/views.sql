CREATE VIEW v_d73_capacity_factor AS SELECT plant_id, COUNT(*) AS readings, SUM(generated_mwh) AS total_mwh, MAX(capacity_mw) AS capacity_mw, MAX(generated_mwh) AS peak_mwh, ROUND(100.0 * SUM(generated_mwh) / (MAX(capacity_mw) * COUNT(*)), 2) AS capacity_factor_pct, ROUND(100.0 * MAX(generated_mwh) / MAX(capacity_mw), 2) AS peak_ratio_pct
FROM d73_solar_hourly
GROUP BY plant_id;
INSERT OR IGNORE INTO solar_capacity_factor_d73_meta VALUES ('module', 'solar_capacity_factor_d73');
