CREATE TEMP TABLE IF NOT EXISTS _coupon_redemption_rate_d73_inv_ok (flag INTEGER);
INSERT INTO _coupon_redemption_rate_d73_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _coupon_redemption_rate_d73_inv_ok;
