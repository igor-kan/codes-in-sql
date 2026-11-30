CREATE TEMP TABLE _rle_gaps_islands_d63_prop(flag INTEGER);
CREATE TEMP TRIGGER _rle_gaps_islands_d63_prop_trg BEFORE INSERT ON _rle_gaps_islands_d63_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d63_rle WHERE run_len < 1 OR end_seq < start_seq) = 0 AND (SELECT SUM(run_len) FROM v_d63_rle) = (SELECT COUNT(*) FROM d63_rle_events)) THEN RAISE(ABORT, 'property assertion failed for rle_gaps_islands_d63') END; END;
INSERT INTO _rle_gaps_islands_d63_prop VALUES (1);
