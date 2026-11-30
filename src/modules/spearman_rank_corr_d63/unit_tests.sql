INSERT INTO d63_spearman_obs VALUES (1,1,1,1),(1,2,2,2),(1,3,3,3),(1,4,4,4),(2,1,1,4),(2,2,2,3),(2,3,3,2),(2,4,4,1);
CREATE TEMP TABLE _spearman_rank_corr_d63_chk(flag INTEGER);
CREATE TEMP TRIGGER _spearman_rank_corr_d63_chk_trg BEFORE INSERT ON _spearman_rank_corr_d63_chk
BEGIN SELECT CASE WHEN NOT ((SELECT rho_num FROM v_d63_spearman WHERE dataset_id=1) = (SELECT rho_den FROM v_d63_spearman WHERE dataset_id=1) AND (SELECT rho_num FROM v_d63_spearman WHERE dataset_id=2) = -1 * (SELECT rho_den FROM v_d63_spearman WHERE dataset_id=2) AND (SELECT rho_den FROM v_d63_spearman WHERE dataset_id=1) = 60) THEN RAISE(ABORT, 'unit assertion failed for spearman_rank_corr_d63') END; END;
INSERT INTO _spearman_rank_corr_d63_chk VALUES (1);
