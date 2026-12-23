CREATE VIEW v_d73_first_response AS SELECT queue, COUNT(*) AS tickets, ROUND(AVG(first_response_minutes), 2) AS avg_minutes, MAX(first_response_minutes) AS max_minutes, SUM(CASE WHEN first_response_minutes <= target_minutes THEN 1 ELSE 0 END) AS within_target, ROUND(100.0 * SUM(CASE WHEN first_response_minutes <= target_minutes THEN 1 ELSE 0 END) / COUNT(*), 2) AS target_rate_pct
FROM d73_support_tickets
GROUP BY queue;
INSERT OR IGNORE INTO ticket_first_response_d73_meta VALUES ('module', 'ticket_first_response_d73');
