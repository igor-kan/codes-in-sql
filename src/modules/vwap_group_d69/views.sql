CREATE VIEW v_d69_vwap AS SELECT sym, SUM(px * qty) / SUM(qty) AS vwap, SUM(qty) AS total_qty, COUNT(*) AS trades
FROM d69_vwap_trades
GROUP BY sym;
INSERT OR IGNORE INTO vwap_group_d69_meta VALUES ('module', 'vwap_group_d69');
