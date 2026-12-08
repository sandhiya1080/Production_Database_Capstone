
CREATE OR REPLACE PROCEDURE update_order_status(
    IN p_order_id INT,
    IN p_new_status VARCHAR(20)
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_new_status NOT IN ('Pending', 'Completed', 'Cancelled') THEN
        RAISE EXCEPTION 'Invalid order status';
    END IF;

    UPDATE orders
    SET order_status = p_new_status
    WHERE order_id = p_order_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Order ID % not found', p_order_id;
    END IF;

    RAISE NOTICE 'Order status updated successfully';
END;
$$;
