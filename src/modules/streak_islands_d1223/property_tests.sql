CREATE TEMP TABLE _streak_islands_d1223_prop(flag INTEGER);
CREATE TEMP TRIGGER _streak_islands_d1223_prop_trg BEFORE INSERT ON _streak_islands_d1223_prop
BEGIN SELECT CASE WHEN NOT ((SELECT MIN(max_streak >= 1) FROM v_d1223_streaks) = 1) THEN RAISE(ABORT, 'property assertion failed for streak_islands_d1223') END; END;
INSERT INTO _streak_islands_d1223_prop VALUES (1);
