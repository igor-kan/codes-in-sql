CREATE VIEW v_d73_pick_accuracy AS SELECT picker, COUNT(*) AS lines, SUM(picked_units) AS picked_units, SUM(error_units) AS error_units, ROUND(100.0 * (SUM(picked_units) - SUM(error_units)) / SUM(picked_units), 2) AS accuracy_pct
FROM d73_pick_lines
GROUP BY picker;
INSERT OR IGNORE INTO pick_accuracy_warehouse_d73_meta VALUES ('module', 'pick_accuracy_warehouse_d73');
