CREATE VIEW v_d1223_streaks AS WITH isl AS (SELECT uid, day_num, day_num - ROW_NUMBER() OVER (PARTITION BY uid ORDER BY day_num) AS grp
FROM d1223_logins), len AS (SELECT uid, grp, COUNT(*) AS streak_len
FROM isl
GROUP BY uid, grp) SELECT uid, MAX(streak_len) AS max_streak
FROM len
GROUP BY uid;
INSERT OR IGNORE INTO streak_islands_d1223_meta VALUES ('module', 'streak_islands_d1223');
