CREATE VIEW v_d71_uplift AS WITH agg AS (SELECT variant, COUNT(*) AS users, SUM(converted) AS conv
FROM d71_exp_users
GROUP BY variant), ctrl AS (SELECT 1.0 * conv / users AS base_rate
FROM agg
WHERE variant = 'control') SELECT a.variant, a.users, a.conv, ROUND(1.0 * a.conv / a.users, 4) AS rate, ROUND((1.0 * a.conv / a.users) / c.base_rate, 4) AS rel_lift
FROM agg a CROSS JOIN ctrl c;
INSERT OR IGNORE INTO ab_conversion_uplift_d71_meta VALUES ('module', 'ab_conversion_uplift_d71');
