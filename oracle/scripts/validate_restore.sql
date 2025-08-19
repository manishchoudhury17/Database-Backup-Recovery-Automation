-- validate_restore.sql
-- Simple validation query to run after restore/import.

SET PAGESIZE 200
SET LINESIZE 200

COLUMN dept FORMAT A20
COLUMN name FORMAT A20
COLUMN job FORMAT A15

SELECT COUNT(*) AS employees_total FROM employees;

SELECT d.name AS dept, COUNT(*) AS cnt
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.name
ORDER BY cnt DESC;
