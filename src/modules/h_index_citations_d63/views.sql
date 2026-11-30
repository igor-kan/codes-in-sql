CREATE VIEW v_d63_hindex AS WITH ranked AS (SELECT researcher_id, citations, ROW_NUMBER() OVER (PARTITION BY researcher_id ORDER BY citations DESC, paper_id ASC) AS r
FROM d63_hindex_papers) SELECT s.researcher_id, COALESCE((SELECT MAX(r.r)
FROM ranked r
WHERE r.researcher_id = s.researcher_id AND r.citations >= r.r), 0) AS h_index
FROM d63_hindex_researchers s;
INSERT OR IGNORE INTO h_index_citations_d63_meta VALUES ('module', 'h_index_citations_d63');
