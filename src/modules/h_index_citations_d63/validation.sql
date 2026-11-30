INSERT INTO h_index_citations_d63_runs (ok, note) VALUES (1, 'validated');
SELECT COUNT(*) AS validated_rows
FROM h_index_citations_d63_runs
WHERE ok = 1;
