CREATE VIEW v_d1224_point AS SELECT q.q_date, s.eid, s.tier
FROM d1224_asof q JOIN d1224_scd s ON q.q_date >= s.eff_from AND q.q_date < s.eff_to;
INSERT OR IGNORE INTO scd_effective_d1224_meta VALUES ('module', 'scd_effective_d1224');
