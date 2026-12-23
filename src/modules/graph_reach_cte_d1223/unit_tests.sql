INSERT INTO d1223_edges VALUES ('A','B'),('B','C'),('C','D'),('A','C'),('D','B');
CREATE TEMP TABLE _graph_reach_cte_d1223_chk(flag INTEGER);
CREATE TEMP TRIGGER _graph_reach_cte_d1223_chk_trg BEFORE INSERT ON _graph_reach_cte_d1223_chk
BEGIN SELECT CASE WHEN NOT ((SELECT min_hops FROM v_d1223_reach WHERE node='C') = 1 AND (SELECT min_hops FROM v_d1223_reach WHERE node='D') = 2) THEN RAISE(ABORT, 'unit assertion failed for graph_reach_cte_d1223') END; END;
INSERT INTO _graph_reach_cte_d1223_chk VALUES (1);
