CREATE TEMP TABLE _h_index_citations_d63_prop(flag INTEGER);
CREATE TEMP TRIGGER _h_index_citations_d63_prop_trg BEFORE INSERT ON _h_index_citations_d63_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d63_hindex v WHERE v.h_index < 0 OR v.h_index > (SELECT COUNT(*) FROM d63_hindex_papers p WHERE p.researcher_id = v.researcher_id)) = 0 AND (SELECT COUNT(*) FROM v_d63_hindex) = (SELECT COUNT(*) FROM d63_hindex_researchers)) THEN RAISE(ABORT, 'property assertion failed for h_index_citations_d63') END; END;
INSERT INTO _h_index_citations_d63_prop VALUES (1);
