CREATE VIEW v_d72_predictability AS SELECT team, COUNT(*) AS sprints, SUM(committed) AS total_committed, SUM(completed) AS total_completed, ROUND(AVG(1.0 * completed / committed), 4) AS avg_completion_ratio, SUM(CASE WHEN completed < committed THEN 1 ELSE 0 END) AS missed_sprints, ROUND(1.0 * SUM(CASE WHEN completed < committed THEN 1 ELSE 0 END) / COUNT(*), 4) AS missed_rate
FROM d72_sprint_results
GROUP BY team;
INSERT OR IGNORE INTO sprint_predictability_d72_meta VALUES ('module', 'sprint_predictability_d72');
