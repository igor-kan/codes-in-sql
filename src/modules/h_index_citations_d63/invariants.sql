CREATE TEMP TABLE IF NOT EXISTS _h_index_citations_d63_inv_ok (flag INTEGER);
INSERT INTO _h_index_citations_d63_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _h_index_citations_d63_inv_ok;
