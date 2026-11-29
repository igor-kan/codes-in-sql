CREATE TEMP TABLE _hamilton_apportionment_d62_prop(flag INTEGER);
CREATE TEMP TRIGGER _hamilton_apportionment_d62_prop_trg BEFORE INSERT ON _hamilton_apportionment_d62_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d62_apportion WHERE seats < (votes * 10) / (SELECT SUM(votes) FROM d62_apportion_parties)) = 0 AND (SELECT SUM(seats) FROM v_d62_apportion) = 10) THEN RAISE(ABORT, 'property assertion failed for hamilton_apportionment_d62') END; END;
INSERT INTO _hamilton_apportionment_d62_prop VALUES (1);
