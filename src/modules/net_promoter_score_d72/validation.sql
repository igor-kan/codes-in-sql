INSERT INTO net_promoter_score_d72_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM net_promoter_score_d72_runs
WHERE ok = 1;
