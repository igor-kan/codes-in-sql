CREATE VIEW v_d1223_reach AS WITH RECURSIVE walk(node, hops, path) AS (SELECT 'A', 0, '|A|'
UNION ALL SELECT e.dst, w.hops + 1, w.path || e.dst || '|'
FROM walk w JOIN d1223_edges e ON w.node = e.src
WHERE instr(w.path, '|' || e.dst || '|') = 0 AND w.hops < 10) SELECT node, MIN(hops) AS min_hops
FROM walk
GROUP BY node;
INSERT OR IGNORE INTO graph_reach_cte_d1223_meta VALUES ('module', 'graph_reach_cte_d1223');
