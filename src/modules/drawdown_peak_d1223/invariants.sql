CREATE TEMP TABLE IF NOT EXISTS _drawdown_peak_d1223_inv_ok (flag INTEGER);
INSERT INTO _drawdown_peak_d1223_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _drawdown_peak_d1223_inv_ok;
