-- 01_create_tablespaces.sql
-- Creates dedicated tablespaces for the HR demo schema.

CREATE TABLESPACE hr_data DATAFILE 'hr_data01.dbf' SIZE 200M AUTOEXTEND ON NEXT 50M;
CREATE TABLESPACE hr_index DATAFILE 'hr_index01.dbf' SIZE 100M AUTOEXTEND ON NEXT 25M;

-- Verify
-- SELECT tablespace_name, status FROM dba_tablespaces WHERE tablespace_name LIKE 'HR_%';
