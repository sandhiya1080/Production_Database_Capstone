
# Production Database Migration & Backup Strategy Capstone

## Project Overview

This project demonstrates a production-style PostgreSQL database architecture with version-controlled migrations, stored procedures, audit triggers, materialized views, and backup and recovery strategies.

## Technology Used

- PostgreSQL 17
- SQL
- PL/pgSQL
- Visual Studio Code
- Windows Batch Script
- GitHub

## Database Name

production_capstone_db

## Project Structure

Production_Database_Capstone/
|
|-- migrations/
|   |-- 001_create_tables_up.sql
|   |-- 001_create_tables_down.sql
|
|-- procedures/
|   |-- audit_procedures.sql
|
|-- triggers/
|   |-- audit_triggers.sql
|
|-- views/
|   |-- analytical_views.sql
|
|-- backup/
|   |-- backup.bat
|   |-- restore_guide.md
|   |-- database_backups/
|
|-- docs/
|   |-- disaster_recovery.md
|
|-- README.md

## Database Features

### 1. Database Migrations

- UP migration to create database tables.
- DOWN migration to roll back database changes.
- Migration version tracking.

### 2. Stored Procedures

- Update customer order status.
- Validate order status.
- Handle invalid order IDs.

### 3. Audit Logging

- Automatic INSERT logging.
- Automatic UPDATE logging.
- Automatic DELETE logging.
- Store old and new record data in JSONB format.

### 4. Materialized Views

- Customer sales summary.
- Product sales summary.
- Refresh materialized views when source data changes.

### 5. Backup Strategy

- PostgreSQL pg_dump.
- Timestamped backup files.
- Custom-format database backups.

### 6. Disaster Recovery

- Restore database using pg_restore.
- Recovery database testing.
- Data verification.

## How to Run

1. Create the PostgreSQL database.
2. Execute the UP migration script.
3. Execute the stored procedure script.
4. Execute the trigger script.
5. Execute the materialized view script.
6. Run the backup script.
7. Follow restore_guide.md to test recovery.

## Backup Command

pg_dump -U postgres -d production_capstone_db -F c -f backup.dump

## Restore Command

pg_restore -U postgres -d production_capstone_recovery backup.dump

## Conclusion

This project demonstrates database migration management, automated audit logging, analytical reporting, backup creation, and disaster recovery using PostgreSQL.
