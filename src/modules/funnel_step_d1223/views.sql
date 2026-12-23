CREATE VIEW v_d1223_funnel AS SELECT COUNT(DISTINCT a.uid) AS s1, COUNT(DISTINCT b.uid) AS s2, COUNT(DISTINCT c.uid) AS s3
FROM d1223_funnel a LEFT JOIN d1223_funnel b ON a.uid=b.uid AND b.stage=2 AND b.ts>=a.ts LEFT JOIN d1223_funnel c ON b.uid=c.uid AND c.stage=3 AND c.ts>=b.ts
WHERE a.stage=1;
INSERT OR IGNORE INTO funnel_step_d1223_meta VALUES ('module', 'funnel_step_d1223');
