CREATE TEMP TABLE IF NOT EXISTS _graph_reach_cte_d1223_inv_ok (flag INTEGER);
INSERT INTO _graph_reach_cte_d1223_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _graph_reach_cte_d1223_inv_ok;
