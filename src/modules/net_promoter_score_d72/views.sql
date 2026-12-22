CREATE VIEW v_d72_nps AS SELECT segment, COUNT(*) AS respondents, SUM(CASE WHEN score >= 9 THEN 1 ELSE 0 END) AS promoters, SUM(CASE WHEN score <= 6 THEN 1 ELSE 0 END) AS detractors, ROUND(100.0 * (SUM(CASE WHEN score >= 9 THEN 1 ELSE 0 END) - SUM(CASE WHEN score <= 6 THEN 1 ELSE 0 END)) / COUNT(*), 2) AS nps
FROM d72_nps_survey
GROUP BY segment;
INSERT OR IGNORE INTO net_promoter_score_d72_meta VALUES ('module', 'net_promoter_score_d72');
