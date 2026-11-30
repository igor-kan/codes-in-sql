INSERT INTO d63_rle_events VALUES (1,1,'A'),(1,2,'A'),(1,3,'B'),(1,4,'B'),(1,5,'B'),(1,6,'A'),(2,1,'X'),(2,2,'Y'),(2,3,'Y'),(2,4,'X'),(2,5,'X');
CREATE TEMP TABLE _rle_gaps_islands_d63_chk(flag INTEGER);
CREATE TEMP TRIGGER _rle_gaps_islands_d63_chk_trg BEFORE INSERT ON _rle_gaps_islands_d63_chk
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d63_rle WHERE stream_id=1) = 3 AND (SELECT run_len FROM v_d63_rle WHERE stream_id=1 AND run_id=2) = 3 AND (SELECT run_len FROM v_d63_rle WHERE stream_id=2 AND run_id=3) = 2) THEN RAISE(ABORT, 'unit assertion failed for rle_gaps_islands_d63') END; END;
INSERT INTO _rle_gaps_islands_d63_chk VALUES (1);
