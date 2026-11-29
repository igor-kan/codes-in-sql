CREATE VIEW v_d62_josephus AS WITH RECURSIVE j(case_id, n, survivor) AS (SELECT case_id, 1, 0
FROM d62_josephus
UNION ALL SELECT j.case_id, j.n + 1, (j.survivor + p.step) % (j.n + 1)
FROM j JOIN d62_josephus p ON p.case_id = j.case_id
WHERE j.n < p.people) SELECT case_id, MAX(n) AS people, survivor + 1 AS survivor_position
FROM j
GROUP BY case_id;
INSERT OR IGNORE INTO josephus_recursive_d62_meta VALUES ('module', 'josephus_recursive_d62');
