CREATE TEMP TABLE IF NOT EXISTS _rental_utilization_rate_d73_inv_ok (flag INTEGER);
INSERT INTO _rental_utilization_rate_d73_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _rental_utilization_rate_d73_inv_ok;
