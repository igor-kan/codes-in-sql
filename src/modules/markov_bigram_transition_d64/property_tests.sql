CREATE TEMP TABLE _markov_bigram_transition_d64_prop(flag INTEGER);
CREATE TEMP TRIGGER _markov_bigram_transition_d64_prop_trg BEFORE INSERT ON _markov_bigram_transition_d64_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d64_markov WHERE pair_cnt > src_cnt OR pair_cnt <= 0) = 0 AND (SELECT COUNT(*) FROM (SELECT stream_id, src FROM v_d64_markov GROUP BY stream_id, src HAVING SUM(pair_cnt) != MAX(src_cnt))) = 0) THEN RAISE(ABORT, 'property assertion failed for markov_bigram_transition_d64') END; END;
INSERT INTO _markov_bigram_transition_d64_prop VALUES (1);
