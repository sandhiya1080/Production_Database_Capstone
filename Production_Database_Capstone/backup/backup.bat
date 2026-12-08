
@echo off

SET "PG_BIN=C:\Program Files\PostgreSQL\17\bin"
SET "DB_NAME=production_capstone_db"
SET "DB_USER=postgres"
SET "BACKUP_DIR=%~dp0database_backups"

if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"

for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH-mm-ss"') do set "BACKUP_DATE=%%i"

SET "BACKUP_FILE=%BACKUP_DIR%\%DB_NAME%_%BACKUP_DATE%.dump"

echo Starting database backup...

"%PG_BIN%\pg_dump.exe" -h localhost -p 5432 -U %DB_USER% -F c -b -v -f "%BACKUP_FILE%" %DB_NAME%

if errorlevel 1 (
    echo Backup failed!
) else (
    echo Backup completed successfully!
    echo File: %BACKUP_FILE%
)

pause
