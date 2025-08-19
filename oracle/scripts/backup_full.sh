#!/usr/bin/env bash
# backup_full.sh - RMAN full backup wrapper
set -euo pipefail

: "${ORACLE_SID:=XE}"
: "${ORACLE_HOME:?Set ORACLE_HOME}"
: "${BACKUP_DIR:=$HOME/oracle_backups}"

mkdir -p "$BACKUP_DIR"
echo "Starting RMAN full backup to $BACKUP_DIR ..."

rman target / <<EOF
RUN {
  CONFIGURE CONTROLFILE AUTOBACKUP ON;
  BACKUP DATABASE PLUS ARCHIVELOG
    FORMAT '${BACKUP_DIR}/full_%d_%T_%U.bkp'
    TAG 'FULL_BACKUP';
  CROSSCHECK BACKUP;
  LIST BACKUP SUMMARY;
}
EOF

echo "Backup complete."
