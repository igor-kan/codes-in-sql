INSERT INTO coupon_redemption_rate_d73_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM coupon_redemption_rate_d73_runs
WHERE ok = 1;
