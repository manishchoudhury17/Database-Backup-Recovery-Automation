@echo off
REM expdp_backup.bat - Data Pump schema export (Windows)

if "%DUMP_DIR%"=="" set DUMP_DIR=%USERPROFILE%\oracle_dumps
if not exist "%DUMP_DIR%" mkdir "%DUMP_DIR%"

REM Ensure DATA_PUMP_DIR maps to %DUMP_DIR% (DBA action). Then:
expdp system/YourSystemPassword@localhost/XEPDB1 PARFILE=oracle\datapump\expdp_schema.par
