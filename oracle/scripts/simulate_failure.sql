-- simulate_failure.sql
-- Demo: simulate accidental drop and show recovery path (use ONLY in non-prod).

-- Danger: drops the table for demo
DROP TABLE employees PURGE;

-- After this, use:
--  - RMAN restore/recover (full DB or tablespace PITR in advanced setups), or
--  - Data Pump import with impdp (schema/table)
