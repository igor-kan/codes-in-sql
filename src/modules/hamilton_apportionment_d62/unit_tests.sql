INSERT INTO d62_apportion_parties VALUES (1,43),(2,32),(3,25);
CREATE TEMP TABLE _hamilton_apportionment_d62_chk(flag INTEGER);
CREATE TEMP TRIGGER _hamilton_apportionment_d62_chk_trg BEFORE INSERT ON _hamilton_apportionment_d62_chk
BEGIN SELECT CASE WHEN NOT ((SELECT SUM(seats) FROM v_d62_apportion) = 10 AND (SELECT seats FROM v_d62_apportion WHERE party_id=3) = 3) THEN RAISE(ABORT, 'unit assertion failed for hamilton_apportionment_d62') END; END;
INSERT INTO _hamilton_apportionment_d62_chk VALUES (1);
