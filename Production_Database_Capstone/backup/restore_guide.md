
# Database Restore Guide

## Database Details

Database Name: production_capstone_db
Database User: postgres
PostgreSQL Version: 17

## Backup Location

backup/database_backups/

## Restore Procedure

### Step 1: Create a new recovery database

Open SQL Shell (psql) and execute:

CREATE DATABASE production_capstone_recovery;

### Step 2: Restore the backup

Open Command Prompt.

Run the following command after replacing the backup filename with your actual backup file:

"C:\Program Files\PostgreSQL\17\bin\pg_restore.exe" -h localhost -p 5432 -U postgres -d production_capstone_recovery -v "C:\Users\ELCOT\Desktop\Production_Database_Capstone\backup\database_backups\YOUR_BACKUP_FILE.dump"

### Step 3: Verify restored tables

Connect to the recovery database:

psql -U postgres -d production_capstone_recovery

List tables:

\dt

### Step 4: Verify restored data

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;

## Important Notes

1. Always verify backup files before restoration.
2. Never overwrite the original production database during testing.
3. Keep backup files in a secure location.
4. Test database restoration regularly.
