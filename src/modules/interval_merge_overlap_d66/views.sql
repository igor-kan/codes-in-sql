CREATE VIEW v_d66_merged AS WITH ordered AS (SELECT id, start_pt, end_pt, MAX(end_pt) OVER (ORDER BY start_pt, id ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) AS prev_max_end
FROM d66_intervals), marked AS (SELECT id, start_pt, end_pt, CASE WHEN prev_max_end IS NULL OR start_pt > prev_max_end THEN 1 ELSE 0 END AS is_new
FROM ordered), grouped AS (SELECT id, start_pt, end_pt, SUM(is_new) OVER (ORDER BY start_pt, id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS grp
FROM marked) SELECT grp, MIN(start_pt) AS merged_start, MAX(end_pt) AS merged_end, COUNT(*) AS merged_count
FROM grouped
GROUP BY grp;
INSERT OR IGNORE INTO interval_merge_overlap_d66_meta VALUES ('module', 'interval_merge_overlap_d66');
