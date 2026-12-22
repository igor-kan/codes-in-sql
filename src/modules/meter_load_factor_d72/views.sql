CREATE VIEW v_d72_load_factor AS WITH per_meter AS (SELECT meter_id, COUNT(*) AS days, SUM(kwh) AS total_kwh, MAX(peak_kw) AS max_peak_kw, AVG(kwh) / 24.0 AS avg_demand_kw
FROM d72_meter_daily
GROUP BY meter_id) SELECT meter_id, days, total_kwh, ROUND(avg_demand_kw, 4) AS avg_demand_kw, max_peak_kw, ROUND(avg_demand_kw / max_peak_kw, 4) AS load_factor
FROM per_meter;
INSERT OR IGNORE INTO meter_load_factor_d72_meta VALUES ('module', 'meter_load_factor_d72');
