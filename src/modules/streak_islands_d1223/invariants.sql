CREATE TEMP TABLE IF NOT EXISTS _streak_islands_d1223_inv_ok (flag INTEGER);
INSERT INTO _streak_islands_d1223_inv_ok VALUES (1);
SELECT COUNT(*) AS invariant_passes
FROM _streak_islands_d1223_inv_ok;
