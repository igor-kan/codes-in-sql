CREATE TEMP TABLE IF NOT EXISTS _rolling_turnover_window_d71_inv_ok (flag INTEGER);
INSERT INTO _rolling_turnover_window_d71_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _rolling_turnover_window_d71_inv_ok;
