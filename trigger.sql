-- ==============================================================================
-- 1. TRIGGER CCTV UNTUK TABEL PRODUK
-- ==============================================================================
CREATE OR REPLACE TRIGGER trg_products_audit
AFTER INSERT OR UPDATE OR DELETE ON products
FOR EACH ROW
DECLARE
    v_action VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_action := 'INSERT';
        INSERT INTO products_backup (product_id, name, old_price, old_stock, action_type, action_by_user)
        VALUES (:NEW.id, :NEW.name, NULL, NULL, v_action, USER);
        
    ELSIF UPDATING THEN
        v_action := 'UPDATE';
        INSERT INTO products_backup (product_id, name, old_price, old_stock, action_type, action_by_user)
        VALUES (:OLD.id, :OLD.name, :OLD.price, :OLD.stock_quantity, v_action, USER);
        
    ELSIF DELETING THEN
        v_action := 'DELETE';
        INSERT INTO products_backup (product_id, name, old_price, old_stock, action_type, action_by_user)
        VALUES (:OLD.id, :OLD.name, :OLD.price, :OLD.stock_quantity, v_action, USER);
    END IF;
END;
/

-- ==============================================================================
-- 2. TRIGGER CCTV UNTUK TABEL ORDERS (TRANSAKSI)
-- ==============================================================================
CREATE OR REPLACE TRIGGER trg_orders_audit
AFTER INSERT OR UPDATE OR DELETE ON orders
FOR EACH ROW
DECLARE
    v_action VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_action := 'INSERT';
        INSERT INTO orders_backup (order_id, old_status, action_type, action_by_user)
        VALUES (:NEW.id, NULL, v_action, USER);
        
    ELSIF UPDATING THEN
        v_action := 'UPDATE';
        INSERT INTO orders_backup (order_id, old_status, action_type, action_by_user)
        VALUES (:OLD.id, :OLD.status, v_action, USER);
        
    ELSIF DELETING THEN
        v_action := 'DELETE';
        INSERT INTO orders_backup (order_id, old_status, action_type, action_by_user)
        VALUES (:OLD.id, :OLD.status, v_action, USER);
    END IF;
END;
/

-- ==============================================================================
-- 3. TRIGGER CCTV UNTUK TABEL USERS (PROFIL PENGGUNA)
-- ==============================================================================
CREATE OR REPLACE TRIGGER trg_users_audit
AFTER INSERT OR UPDATE OR DELETE ON users
FOR EACH ROW
DECLARE
    v_action VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        v_action := 'INSERT';
        INSERT INTO users_backup (user_id, username, email, action_type, action_by_user)
        VALUES (:NEW.id, :NEW.username, :NEW.email, v_action, USER);
        
    ELSIF UPDATING THEN
        v_action := 'UPDATE';
        INSERT INTO users_backup (user_id, username, email, action_type, action_by_user)
        VALUES (:OLD.id, :OLD.username, :OLD.email, v_action, USER);
        
    ELSIF DELETING THEN
        v_action := 'DELETE';
        INSERT INTO users_backup (user_id, username, email, action_type, action_by_user)
        VALUES (:OLD.id, :OLD.username, :OLD.email, v_action, USER);
    END IF;
END;
/