INSERT INTO d64_markov_events VALUES (1, 1, 'A'), (1, 2, 'B'), (1, 3, 'A'), (1, 4, 'A'), (1, 5, 'B'), (1, 6, 'B'), (2, 1, 'X'), (2, 2, 'Y'), (2, 3, 'X');
CREATE TEMP TABLE _markov_bigram_transition_d64_chk(flag INTEGER);
CREATE TEMP TRIGGER _markov_bigram_transition_d64_chk_trg BEFORE INSERT ON _markov_bigram_transition_d64_chk
BEGIN SELECT CASE WHEN NOT ((SELECT pair_cnt FROM v_d64_markov WHERE stream_id = 1 AND src = 'A' AND dst = 'B') = 2 AND (SELECT prob_x100 FROM v_d64_markov WHERE stream_id = 1 AND src = 'A' AND dst = 'B') = 66 AND (SELECT prob_x100 FROM v_d64_markov WHERE stream_id = 2 AND src = 'X' AND dst = 'Y') = 100 AND (SELECT COUNT(*) FROM v_d64_markov) = 6) THEN RAISE(ABORT, 'unit assertion failed for markov_bigram_transition_d64') END; END;
INSERT INTO _markov_bigram_transition_d64_chk VALUES (1);
