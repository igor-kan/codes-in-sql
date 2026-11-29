CREATE TEMP TABLE _josephus_recursive_d62_prop(flag INTEGER);
CREATE TEMP TRIGGER _josephus_recursive_d62_prop_trg BEFORE INSERT ON _josephus_recursive_d62_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d62_josephus v JOIN d62_josephus p ON p.case_id=v.case_id WHERE v.survivor_position < 1 OR v.survivor_position > p.people) = 0 AND (SELECT COUNT(*) FROM v_d62_josephus) = (SELECT COUNT(*) FROM d62_josephus)) THEN RAISE(ABORT, 'property assertion failed for josephus_recursive_d62') END; END;
INSERT INTO _josephus_recursive_d62_prop VALUES (1);
