CREATE TABLE IF NOT EXISTS orders (
    id                   INT PRIMARY KEY AUTO_INCREMENT,
    customer_name        VARCHAR(150) NOT NULL,
    customer_phone       VARCHAR(20),
    delivery_address     TEXT NOT NULL,
    restaurant_id        INT NOT NULL,
    special_instructions TEXT,
    status               ENUM('PLACED','CONFIRMED','PREPARING',
                              'OUT_FOR_DELIVERY','DELIVERED','CANCELLED')
                         NOT NULL DEFAULT 'PLACED',
    total_amount         DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    created_at           TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS order_items (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    order_id     INT NOT NULL,
    menu_item_id INT NOT NULL,
    name         VARCHAR(255) NOT NULL,
    quantity     INT NOT NULL,
    unit_price   DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
);