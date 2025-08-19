# Database Backup & Recovery Automation (Oracle)

Production-style **backup and recovery automation** for an Employee Management schema using **Oracle** tools:
- **RMAN** for full DB backup & restore/recover
- **Data Pump (expdp/impdp)** for schema-level export/import
- **PL/SQL package** to log backup runs
- Scripts for **Linux/macOS (.sh)** and **Windows (.bat)**

> This project is designed to be resume-friendly and realistic. You can run the parts that fit your environment.
> RMAN and Data Pump require a local or remote Oracle installation (Express/Standard/Enterprise).

## Contents
```
oracle/
  schema/
    01_create_tablespaces.sql
    02_create_user.sql
    03_create_schema.sql
    04_seed_data.sql
  plsql/
    pkg_backup_log.sql
  rman/
    full_backup.rman
    restore_recover.rman
  datapump/
    expdp_schema.par
    impdp_schema.par
  scripts/
    backup_full.sh
    backup_full.bat
    expdp_backup.sh
    expdp_backup.bat
    validate_restore.sql
    simulate_failure.sql
    flashback_example.sql
```

## Quick Start (Demo Flow)

### 0) Prereqs
- Oracle XE/SE/EE installed and running
- An **OS user** with permission to run `rman`, `sqlplus`, and `{expdp,impdp}`
- Create directories for backups and dumps (examples below use `~/oracle_backups` and `~/oracle_dumps`)

### 1) Create Schema (SYSTEM or other DBA user)
```bash
sqlplus system/YourSystemPassword@localhost/XEPDB1 @oracle/schema/01_create_tablespaces.sql
sqlplus system/YourSystemPassword@localhost/XEPDB1 @oracle/schema/02_create_user.sql
sqlplus hr_admin/Strong#Pwd@localhost/XEPDB1 @oracle/schema/03_create_schema.sql
sqlplus hr_admin/Strong#Pwd@localhost/XEPDB1 @oracle/schema/04_seed_data.sql
```

### 2) Log Backup Runs (optional)
```bash
sqlplus hr_admin/Strong#Pwd@localhost/XEPDB1 @oracle/plsql/pkg_backup_log.sql
```

### 3) RMAN Full Backup
Linux/macOS:
```bash
bash oracle/scripts/backup_full.sh
```
Windows:
```bat
oracle\scripts\backup_full.bat
```

### 4) Data Pump Schema Export
Linux/macOS:
```bash
bash oracle/scripts/expdp_backup.sh
```
Windows:
```bat
oracle\scripts\expdp_backup.bat
```

### 5) Simulate Failure & Validate Recovery
```bash
sqlplus hr_admin/Strong#Pwd@localhost/XEPDB1 @oracle/scripts/simulate_failure.sql
# Restore/recover with RMAN (see rman/restore_recover.rman) or re-import with Data Pump
sqlplus hr_admin/Strong#Pwd@localhost/XEPDB1 @oracle/scripts/validate_restore.sql
```

### 6) (Optional) Flashback
If Flashback Database / Query is enabled in your environment:
```bash
sqlplus hr_admin/Strong#Pwd@localhost/XEPDB1 @oracle/scripts/flashback_example.sql
```

## Notes
- Update connection strings to match your service name (e.g., `XEPDB1`, `ORCLPDB1`, or `ORCL`).
- Update paths in scripts for your OS (backup directories, ORACLE_SID, ORACLE_HOME if needed).
- The RMAN scripts assume **ARCHIVELOG** mode for point-in-time recovery. Full restore flows are shown.
