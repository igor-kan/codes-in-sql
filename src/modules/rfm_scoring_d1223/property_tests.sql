CREATE TEMP TABLE _rfm_scoring_d1223_prop(flag INTEGER);
CREATE TEMP TRIGGER _rfm_scoring_d1223_prop_trg BEFORE INSERT ON _rfm_scoring_d1223_prop
BEGIN SELECT CASE WHEN NOT ((SELECT MIN(r_score BETWEEN 1 AND 3 AND f_score BETWEEN 1 AND 3 AND m_score BETWEEN 1 AND 3) FROM v_d1223_rfm) = 1) THEN RAISE(ABORT, 'property assertion failed for rfm_scoring_d1223') END; END;
INSERT INTO _rfm_scoring_d1223_prop VALUES (1);
