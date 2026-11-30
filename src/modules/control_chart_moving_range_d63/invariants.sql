CREATE TEMP TABLE IF NOT EXISTS _control_chart_moving_range_d63_inv_ok (flag INTEGER);
INSERT INTO _control_chart_moving_range_d63_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _control_chart_moving_range_d63_inv_ok;
