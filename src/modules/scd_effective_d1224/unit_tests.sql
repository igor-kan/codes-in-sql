INSERT INTO d1224_scd VALUES ('U1','FREE',1,10),('U1','PRO',10,25),('U1','ENT',25,999);
INSERT INTO d1224_asof VALUES (5),(10),(30);
CREATE TEMP TABLE _scd_effective_d1224_chk(flag INTEGER);
CREATE TEMP TRIGGER _scd_effective_d1224_chk_trg BEFORE INSERT ON _scd_effective_d1224_chk
BEGIN SELECT CASE WHEN NOT ((SELECT tier FROM v_d1224_point WHERE q_date=5) = 'FREE' AND (SELECT tier FROM v_d1224_point WHERE q_date=10) = 'PRO' AND (SELECT tier FROM v_d1224_point WHERE q_date=30) = 'ENT') THEN RAISE(ABORT, 'unit assertion failed for scd_effective_d1224') END; END;
INSERT INTO _scd_effective_d1224_chk VALUES (1);
