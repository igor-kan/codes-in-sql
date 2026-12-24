CREATE VIEW v_d1224_yoy AS SELECT seg, yr, rev, LAG(rev, 1) OVER (PARTITION BY seg ORDER BY yr) AS prev_rev, ROUND(100.0 * (rev - LAG(rev, 1) OVER (PARTITION BY seg ORDER BY yr)) / LAG(rev, 1) OVER (PARTITION BY seg ORDER BY yr), 2) AS yoy_pct
FROM d1224_rev;
INSERT OR IGNORE INTO yoy_delta_d1224_meta VALUES ('module', 'yoy_delta_d1224');
