#!/usr/bin/env bash
# expdp_backup.sh - Data Pump schema export
set -euo pipefail

: "${ORACLE_SID:=XE}"
: "${DUMP_DIR:=$HOME/oracle_dumps}"

mkdir -p "$DUMP_DIR"
echo "Exporting schema HR_ADMIN to $DUMP_DIR using DATA_PUMP_DIR mapping (requires DBA to set up DIRECTORY)."

# Example: create mapping once (as SYS)
# sqlplus / as sysdba <<SQL
# CREATE OR REPLACE DIRECTORY DATA_PUMP_DIR AS '${DUMP_DIR}';
# GRANT READ, WRITE ON DIRECTORY DATA_PUMP_DIR TO SYSTEM, HR_ADMIN;
# SQL

expdp system/YourSystemPassword@localhost/XEPDB1 PARFILE=oracle/datapump/expdp_schema.par
