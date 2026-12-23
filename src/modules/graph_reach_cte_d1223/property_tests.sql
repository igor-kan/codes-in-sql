CREATE TEMP TABLE _graph_reach_cte_d1223_prop(flag INTEGER);
CREATE TEMP TRIGGER _graph_reach_cte_d1223_prop_trg BEFORE INSERT ON _graph_reach_cte_d1223_prop
BEGIN SELECT CASE WHEN NOT ((SELECT MIN(min_hops >= 0) FROM v_d1223_reach) = 1) THEN RAISE(ABORT, 'property assertion failed for graph_reach_cte_d1223') END; END;
INSERT INTO _graph_reach_cte_d1223_prop VALUES (1);
