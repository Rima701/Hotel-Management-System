CREATE TABLE food_orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    price INT,
    quantity INT,
    total INT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);