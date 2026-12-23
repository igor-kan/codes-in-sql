INSERT INTO d1223_rfm_orders VALUES (1,1,100),(1,2,200),(1,3,150),(2,20,50),(2,25,30),(3,90,10);
CREATE TEMP TABLE _rfm_scoring_d1223_chk(flag INTEGER);
CREATE TEMP TRIGGER _rfm_scoring_d1223_chk_trg BEFORE INSERT ON _rfm_scoring_d1223_chk
BEGIN SELECT CASE WHEN NOT ((SELECT m_score FROM v_d1223_rfm WHERE cid=1) = 3 AND (SELECT r_score FROM v_d1223_rfm WHERE cid=3) = 1) THEN RAISE(ABORT, 'unit assertion failed for rfm_scoring_d1223') END; END;
INSERT INTO _rfm_scoring_d1223_chk VALUES (1);
