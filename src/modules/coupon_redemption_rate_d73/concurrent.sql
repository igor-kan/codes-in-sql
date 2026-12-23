BEGIN IMMEDIATE;
INSERT INTO coupon_redemption_rate_d73_runs (ok, note) VALUES (1, 'tx_update');
UPDATE coupon_redemption_rate_d73_runs
SET ok = 1
WHERE ok = 1;
COMMIT;
