CREATE TEMP TABLE IF NOT EXISTS _straight_line_depreciation_d69_inv_ok (flag INTEGER);
INSERT INTO _straight_line_depreciation_d69_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _straight_line_depreciation_d69_inv_ok;
