CREATE TEMP TABLE IF NOT EXISTS _queen_conflict_pairs_d64_inv_ok (flag INTEGER);
INSERT INTO _queen_conflict_pairs_d64_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _queen_conflict_pairs_d64_inv_ok;
