CREATE VIEW v_d1223_rfm AS WITH agg AS (SELECT cid, MIN(day_ago) AS rec, COUNT(*) AS freq, SUM(amt) AS mon
FROM d1223_rfm_orders
GROUP BY cid) SELECT cid, rec, freq, mon, NTILE(3) OVER (ORDER BY rec DESC) AS r_score, NTILE(3) OVER (ORDER BY freq ASC) AS f_score, NTILE(3) OVER (ORDER BY mon ASC) AS m_score
FROM agg;
INSERT OR IGNORE INTO rfm_scoring_d1223_meta VALUES ('module', 'rfm_scoring_d1223');
