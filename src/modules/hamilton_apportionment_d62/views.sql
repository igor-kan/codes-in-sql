CREATE VIEW v_d62_apportion AS WITH t AS (SELECT party_id, votes, SUM(votes) OVER () AS total_votes
FROM d62_apportion_parties), q AS (SELECT party_id, votes, total_votes, (votes * 10) / total_votes AS base_seats, (votes * 10) % total_votes AS remainder, ROW_NUMBER() OVER (ORDER BY ((votes * 10) % total_votes) DESC, party_id ASC) AS rem_rank
FROM t), leftover AS (SELECT 10 - SUM(base_seats) AS extra
FROM q) SELECT q.party_id, q.votes, q.base_seats + (CASE WHEN q.rem_rank <= (SELECT extra
FROM leftover) THEN 1 ELSE 0 END) AS seats, q.remainder
FROM q;
INSERT OR IGNORE INTO hamilton_apportionment_d62_meta VALUES ('module', 'hamilton_apportionment_d62');
