INSERT INTO d73_coupons VALUES (1, 'spring', 1, 100), (2, 'spring', 1, 200), (3, 'spring', 0, 300), (4, 'fall', 0, 50);
CREATE TEMP TABLE _coupon_redemption_rate_d73_chk(flag INTEGER);
CREATE TEMP TRIGGER _coupon_redemption_rate_d73_chk_trg BEFORE INSERT ON _coupon_redemption_rate_d73_chk
BEGIN SELECT CASE WHEN NOT ((SELECT issued FROM v_d73_coupon_rates WHERE campaign = 'spring') = 3 AND (SELECT redeemed FROM v_d73_coupon_rates WHERE campaign = 'spring') = 2 AND (SELECT redemption_pct FROM v_d73_coupon_rates WHERE campaign = 'spring') = 66.67 AND (SELECT open_liability_cents FROM v_d73_coupon_rates WHERE campaign = 'spring') = 300 AND (SELECT unredeemed FROM v_d73_coupon_rates WHERE campaign = 'fall') = 1) THEN RAISE(ABORT, 'unit assertion failed for coupon_redemption_rate_d73') END; END;
INSERT INTO _coupon_redemption_rate_d73_chk VALUES (1);
