CREATE INDEX IF NOT EXISTS idx_coupon_redemption_rate_d73_runs_ok ON coupon_redemption_rate_d73_runs(ok);
SELECT COUNT(*) AS run_count
FROM coupon_redemption_rate_d73_runs
WHERE ok = 1;
