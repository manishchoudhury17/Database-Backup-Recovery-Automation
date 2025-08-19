-- 02_create_user.sql
-- Creates an application user and grants minimal privileges.

-- Adjust password as needed
CREATE USER hr_admin IDENTIFIED BY "Strong#Pwd"
  DEFAULT TABLESPACE hr_data
  TEMPORARY TABLESPACE temp
  QUOTA UNLIMITED ON hr_data
  QUOTA UNLIMITED ON hr_index;

GRANT CONNECT, RESOURCE TO hr_admin;
GRANT CREATE VIEW, CREATE PROCEDURE, CREATE SEQUENCE, CREATE TRIGGER TO hr_admin;

-- Needed for Data Pump directory usage (granted later to SYSTEM-managed DIRECTORY).
