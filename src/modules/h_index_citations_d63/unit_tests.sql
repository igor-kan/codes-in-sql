INSERT INTO d63_hindex_researchers VALUES (1,'A'),(2,'B'),(3,'C');
INSERT INTO d63_hindex_papers VALUES (1,1,10),(1,2,8),(1,3,5),(1,4,3),(1,5,1),(2,1,4),(2,2,4),(2,3,4),(3,1,0);
CREATE TEMP TABLE _h_index_citations_d63_chk(flag INTEGER);
CREATE TEMP TRIGGER _h_index_citations_d63_chk_trg BEFORE INSERT ON _h_index_citations_d63_chk
BEGIN SELECT CASE WHEN NOT ((SELECT h_index FROM v_d63_hindex WHERE researcher_id=1) = 3 AND (SELECT h_index FROM v_d63_hindex WHERE researcher_id=2) = 3 AND (SELECT h_index FROM v_d63_hindex WHERE researcher_id=3) = 0) THEN RAISE(ABORT, 'unit assertion failed for h_index_citations_d63') END; END;
INSERT INTO _h_index_citations_d63_chk VALUES (1);
