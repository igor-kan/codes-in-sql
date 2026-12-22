CREATE TEMP TABLE _net_promoter_score_d72_prop(flag INTEGER);
CREATE TEMP TRIGGER _net_promoter_score_d72_prop_trg BEFORE INSERT ON _net_promoter_score_d72_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d72_nps) = 2 AND (SELECT SUM(respondents) FROM v_d72_nps) = 8 AND (SELECT COUNT(*) FROM v_d72_nps WHERE nps < -100 OR nps > 100) = 0 AND (SELECT COUNT(*) FROM v_d72_nps WHERE promoters + detractors > respondents) = 0) THEN RAISE(ABORT, 'property assertion failed for net_promoter_score_d72') END; END;
INSERT INTO _net_promoter_score_d72_prop VALUES (1);
