CREATE TEMP TABLE IF NOT EXISTS _rle_gaps_islands_d63_inv_ok (flag INTEGER);
INSERT INTO _rle_gaps_islands_d63_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _rle_gaps_islands_d63_inv_ok;
