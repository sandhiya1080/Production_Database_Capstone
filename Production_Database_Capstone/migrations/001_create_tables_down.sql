
DROP TABLE IF EXISTS order_items CASCADE;

DROP TABLE IF EXISTS orders CASCADE;

DROP TABLE IF EXISTS products CASCADE;

DROP TABLE IF EXISTS customers CASCADE;

DROP TABLE IF EXISTS audit_logs CASCADE;

DELETE FROM schema_migrations
WHERE version = '001_create_tables';

DROP TABLE IF EXISTS schema_migrations CASCADE;
