-- flashback_example.sql
-- Requires FLASHBACK privileges and proper configuration (undo retention, archive log, etc.).

-- Example: recover rows deleted in the last 30 minutes using Flashback Query
-- (Adjust table/columns and timestamp as needed)

-- SELECT * FROM employees AS OF TIMESTAMP (SYSTIMESTAMP - INTERVAL '30' MINUTE)
-- WHERE status = 'ACTIVE';

-- Example: Flashback Table (needs FLASHBACK TABLE privilege and row movement)
-- ALTER TABLE employees ENABLE ROW MOVEMENT;
-- FLASHBACK TABLE employees TO TIMESTAMP (SYSTIMESTAMP - INTERVAL '5' MINUTE);
