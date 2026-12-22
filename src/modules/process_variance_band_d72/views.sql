CREATE VIEW v_d72_process AS SELECT line_id, COUNT(*) AS readings, ROUND(1.0 * SUM(measured) / COUNT(*), 4) AS mean_value, ROUND(MAX(measured) - MIN(measured), 4) AS spread, ROUND((1.0 * SUM(measured * measured) / COUNT(*)) - ((1.0 * SUM(measured) / COUNT(*)) * (1.0 * SUM(measured) / COUNT(*))), 4) AS pop_variance, SUM(CASE WHEN ABS(measured - target) > tolerance THEN 1 ELSE 0 END) AS out_of_tolerance
FROM d72_line_measurements
GROUP BY line_id;
INSERT OR IGNORE INTO process_variance_band_d72_meta VALUES ('module', 'process_variance_band_d72');
