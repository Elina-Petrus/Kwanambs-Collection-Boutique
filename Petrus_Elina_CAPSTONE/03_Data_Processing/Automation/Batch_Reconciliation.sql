-- Reviewing the outcome of each processing run
SELECT
    batch_runs.run_id,
    processed_at,
    input_count,
    SUM(CASE WHEN reason = 'Accepted' THEN 1 ELSE 0 END) AS accepted,
    SUM(CASE WHEN reason LIKE 'Duplicate%' THEN 1 ELSE 0 END) AS duplicates,
    SUM(CASE WHEN reason <> 'Accepted'
              AND reason NOT LIKE 'Duplicate%' THEN 1 ELSE 0 END) AS rejected,
    input_count - COUNT(batch_audit.source_row) AS unaccounted,
    sales_before,
    sales_after,
    sales_after - sales_before AS added_sales
FROM batch_runs
LEFT JOIN batch_audit ON batch_runs.run_id = batch_audit.run_id
GROUP BY batch_runs.run_id
ORDER BY batch_runs.run_id;

-- Reviewing the excluded records
SELECT run_id, source_row, sale_id, reason
FROM batch_audit
WHERE reason <> 'Accepted'
ORDER BY run_id, source_row;

-- Checking the database
PRAGMA integrity_check;
