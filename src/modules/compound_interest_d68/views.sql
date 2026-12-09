CREATE VIEW v_d68_compound AS WITH RECURSIVE sched(id, yr, balance) AS (SELECT id, 0, principal
FROM d68_interest_params
UNION ALL SELECT s.id, s.yr + 1, s.balance * (1.0 + p.rate)
FROM sched s JOIN d68_interest_params p ON s.id = p.id
WHERE s.yr < p.years) SELECT id, yr, balance
FROM sched;
INSERT OR IGNORE INTO compound_interest_d68_meta VALUES ('module', 'compound_interest_d68');
