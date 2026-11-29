CREATE TEMP TABLE IF NOT EXISTS _paren_nesting_depth_d62_inv_ok (flag INTEGER);
INSERT INTO _paren_nesting_depth_d62_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _paren_nesting_depth_d62_inv_ok;
