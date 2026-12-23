CREATE VIEW v_d73_rental_util AS SELECT asset_id, COUNT(*) AS rentals, SUM(rented_hours) AS rented_hours, SUM(idle_hours) AS idle_hours, ROUND(100.0 * SUM(rented_hours) / (SUM(rented_hours) + SUM(idle_hours)), 2) AS utilization_pct
FROM d73_rentals
GROUP BY asset_id;
INSERT OR IGNORE INTO rental_utilization_rate_d73_meta VALUES ('module', 'rental_utilization_rate_d73');
