CREATE VIEW v_d73_coupon_rates AS SELECT campaign, COUNT(*) AS issued, SUM(redeemed) AS redeemed, SUM(CASE WHEN redeemed = 0 THEN 1 ELSE 0 END) AS unredeemed, ROUND(100.0 * SUM(redeemed) / COUNT(*), 2) AS redemption_pct, SUM(CASE WHEN redeemed = 0 THEN discount_cents ELSE 0 END) AS open_liability_cents
FROM d73_coupons
GROUP BY campaign;
INSERT OR IGNORE INTO coupon_redemption_rate_d73_meta VALUES ('module', 'coupon_redemption_rate_d73');
