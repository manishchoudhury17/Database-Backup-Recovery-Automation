@echo off
REM backup_full.bat - RMAN full backup wrapper (Windows)
setlocal enabledelayedexpansion

if "%ORACLE_HOME%"=="" (
  echo Set ORACLE_HOME first.
  exit /b 1
)

if "%BACKUP_DIR%"=="" set BACKUP_DIR=%USERPROFILE%\oracle_backups
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"

echo Starting RMAN full backup to %BACKUP_DIR% ...
rman target / cmdfile=rman\full_backup.rman log=%BACKUP_DIR%\full_backup.log
echo Backup complete.
