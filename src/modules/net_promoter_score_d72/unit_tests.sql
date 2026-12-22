INSERT INTO d72_nps_survey VALUES (1, 'core', 10), (2, 'core', 9), (3, 'core', 8), (4, 'core', 7), (5, 'core', 6), (6, 'smb', 5), (7, 'smb', 4), (8, 'smb', 3);
CREATE TEMP TABLE _net_promoter_score_d72_chk(flag INTEGER);
CREATE TEMP TRIGGER _net_promoter_score_d72_chk_trg BEFORE INSERT ON _net_promoter_score_d72_chk
BEGIN SELECT CASE WHEN NOT ((SELECT respondents FROM v_d72_nps WHERE segment = 'core') = 5 AND (SELECT promoters FROM v_d72_nps WHERE segment = 'core') = 2 AND (SELECT detractors FROM v_d72_nps WHERE segment = 'core') = 1 AND (SELECT nps FROM v_d72_nps WHERE segment = 'core') = 20.0 AND (SELECT nps FROM v_d72_nps WHERE segment = 'smb') = -100.0) THEN RAISE(ABORT, 'unit assertion failed for net_promoter_score_d72') END; END;
INSERT INTO _net_promoter_score_d72_chk VALUES (1);
