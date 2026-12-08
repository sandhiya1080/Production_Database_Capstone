
CREATE OR REPLACE FUNCTION log_customer_changes()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO audit_logs (
            table_name, operation, record_id, new_data
        )
        VALUES (
            TG_TABLE_NAME, TG_OP, NEW.customer_id,
            to_jsonb(NEW)
        );

        RETURN NEW;

    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO audit_logs (
            table_name, operation, record_id,
            old_data, new_data
        )
        VALUES (
            TG_TABLE_NAME, TG_OP, NEW.customer_id,
            to_jsonb(OLD), to_jsonb(NEW)
        );

        RETURN NEW;

    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO audit_logs (
            table_name, operation, record_id, old_data
        )
        VALUES (
            TG_TABLE_NAME, TG_OP, OLD.customer_id,
            to_jsonb(OLD)
        );

        RETURN OLD;
    END IF;

    RETURN NULL;
END;
$$;

CREATE TRIGGER customer_audit_trigger
AFTER INSERT OR UPDATE OR DELETE
ON customers
FOR EACH ROW
EXECUTE FUNCTION log_customer_changes();
