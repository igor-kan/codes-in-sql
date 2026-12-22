CREATE VIEW v_d72_expiry_risk AS SELECT warehouse, SUM(qty) AS total_qty, SUM(CASE WHEN expiry_day <= today THEN qty ELSE 0 END) AS expired_qty, SUM(CASE WHEN expiry_day > today AND expiry_day <= today + 7 THEN qty ELSE 0 END) AS near_expiry_qty, SUM(CASE WHEN expiry_day > today + 7 THEN qty ELSE 0 END) AS fresh_qty, ROUND(1.0 * SUM(CASE WHEN expiry_day <= today + 7 THEN qty ELSE 0 END) / SUM(qty), 4) AS risk_rate
FROM d72_stock_batches
GROUP BY warehouse;
INSERT OR IGNORE INTO expiry_batch_risk_d72_meta VALUES ('module', 'expiry_batch_risk_d72');
