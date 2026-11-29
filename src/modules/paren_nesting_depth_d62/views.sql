CREATE VIEW v_d62_parens AS SELECT expr_id, seq, symbol, SUM(CASE WHEN symbol='(' THEN 1 ELSE -1 END) OVER (PARTITION BY expr_id ORDER BY seq ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS depth
FROM d62_parens;
CREATE VIEW v_d62_parens_summary AS SELECT expr_id, MAX(depth) AS max_depth, MIN(depth) AS min_depth, SUM(CASE WHEN symbol='(' THEN 1 ELSE -1 END) AS final_balance
FROM v_d62_parens
GROUP BY expr_id;
INSERT OR IGNORE INTO paren_nesting_depth_d62_meta VALUES ('module', 'paren_nesting_depth_d62');
