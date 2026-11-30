CREATE TEMP TABLE _spearman_rank_corr_d63_prop(flag INTEGER);
CREATE TEMP TRIGGER _spearman_rank_corr_d63_prop_trg BEFORE INSERT ON _spearman_rank_corr_d63_prop
BEGIN SELECT CASE WHEN NOT ((SELECT COUNT(*) FROM v_d63_spearman WHERE n >= 2 AND (rho_den <= 0 OR rho_num * rho_num > rho_den * rho_den)) = 0 AND (SELECT COUNT(*) FROM v_d63_spearman) = (SELECT COUNT(DISTINCT dataset_id) FROM d63_spearman_obs)) THEN RAISE(ABORT, 'property assertion failed for spearman_rank_corr_d63') END; END;
INSERT INTO _spearman_rank_corr_d63_prop VALUES (1);
