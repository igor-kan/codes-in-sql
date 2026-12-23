INSERT INTO d1223_logins VALUES (1,10),(1,11),(1,12),(1,15),(1,16),(2,1),(2,3);
CREATE TEMP TABLE _streak_islands_d1223_chk(flag INTEGER);
CREATE TEMP TRIGGER _streak_islands_d1223_chk_trg BEFORE INSERT ON _streak_islands_d1223_chk
BEGIN SELECT CASE WHEN NOT ((SELECT max_streak FROM v_d1223_streaks WHERE uid=1) = 3 AND (SELECT max_streak FROM v_d1223_streaks WHERE uid=2) = 1) THEN RAISE(ABORT, 'unit assertion failed for streak_islands_d1223') END; END;
INSERT INTO _streak_islands_d1223_chk VALUES (1);
