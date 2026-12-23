CREATE TEMP TABLE _coupon_redemption_rate_d73_prop(flag INTEGER);
CREATE TEMP TRIGGER _coupon_redemption_rate_d73_prop_trg BEFORE INSERT ON _coupon_redemption_rate_d73_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d73_coupon_rates) = 2 AND (SELECT SUM(issued) FROM v_d73_coupon_rates) = 4 AND (SELECT COUNT(*) FROM v_d73_coupon_rates WHERE redeemed > issued) = 0 AND (SELECT COUNT(*) FROM v_d73_coupon_rates WHERE redemption_pct < 0 OR redemption_pct > 100) = 0) THEN RAISE(ABORT, 'property assertion failed for coupon_redemption_rate_d73') END; END;
INSERT INTO _coupon_redemption_rate_d73_prop VALUES (1);
