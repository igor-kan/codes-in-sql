CREATE VIEW v_d71_sla AS SELECT priority, COUNT(*) AS tickets, SUM(CASE WHEN closed_hr - opened_hr <= sla_hr THEN 1 ELSE 0 END) AS met, SUM(CASE WHEN closed_hr - opened_hr > sla_hr THEN 1 ELSE 0 END) AS breached, ROUND(1.0 * SUM(CASE WHEN closed_hr - opened_hr <= sla_hr THEN 1 ELSE 0 END) / COUNT(*), 4) AS met_rate
FROM d71_tickets
GROUP BY priority;
INSERT OR IGNORE INTO sla_ticket_resolution_d71_meta VALUES ('module', 'sla_ticket_resolution_d71');
