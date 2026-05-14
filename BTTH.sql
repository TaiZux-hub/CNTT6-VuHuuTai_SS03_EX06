CREATE DATABASE shop_fashion;
USE shop_fashion;

CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100),
    size VARCHAR(5),
    price DECIMAL(18, 2)
);

INSERT INTO products (product_id, product_name, size, price) VALUES
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, -200000);

SET SQL_SAFE_UPDATES = 0; -- Tắt chế độ an toàn để cập nhật

UPDATE products SET price = 400000 WHERE product_id = 'P02';

UPDATE products SET price = price * 1.1;

-- Sửa lỗi giá âm cho P04 (Chuyển về giá trị dương)
UPDATE products SET price = ABS(price) WHERE price < 0;

-- Xóa sản phẩm P03 
DELETE FROM products WHERE product_id = 'P03';

-- 1. Xem tất cả sản phẩm
SELECT * FROM products;

-- 2. In nhãn sản phẩm 
SELECT product_name, size FROM products;

-- 3. Tìm sản phẩm giá cao (> 300,000)
SELECT * FROM products WHERE price > 300000;