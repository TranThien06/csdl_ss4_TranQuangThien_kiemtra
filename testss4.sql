CREATE DATABASE shop_manager;
USE shop_manager;
-- PHẦN 1: DDL – ĐỊNH NGHĨA DỮ LIỆU 
CREATE TABLE categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(255) NOT NULL
);

CREATE TABLE products (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(18, 2),
    stock INT ,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
-- PHẦN 2: DML – THAO TÁC DỮ LIỆU

-- Thêm dữ liệu
INSERT INTO categories (category_name) 
VALUES 
('Điện tử'),
('Thời trang');

-- Cách viết chuẩn: Liệt kê rõ các cột cần thêm dữ liệu
INSERT INTO products (product_name, price, stock, category_id)
VALUES 
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);

SET SQL_SAFE_UPDATES = 0;

-- Cập nhật
 UPDATE products 
 SET price = 26000000 
 WHERE product_name = 'iPhone 15';
 
 UPDATE Products 
SET stock = stock + 10 
WHERE category_id = 1;

-- XÓA
DELETE FROM products
WHERE product_id = 4;

DELETE FROM products
WHERE price < 1000000;

-- truy vấn

-- lấy tất cả sản phẩm có trong products
SELECT * FROM Products;

-- Lấy ra danh sách sản phẩm có số lượng trong kho lớn hơn 15
SELECT * FROM Products WHERE stock > 15;

-- Lấy ra danh sách các sản phẩm có giá nằm trong khoảng từ 1,000,000 đến 25,000,000.
SELECT * FROM Products WHERE price BETWEEN 1000000 AND 25000000;
-- Lấy ra những sản phẩm mà tên không phải là "iPhone 15" và vẫn còn hàng trong kho (stock > 0).
SELECT * FROM Products 
WHERE product_name <> N'iPhone 15' AND stock > 0;
-- Lấy ra các sản phẩm không thuộc danh mục 1 và có giá lớn hơn 500,000.
SELECT * FROM Products 
WHERE category_id <> 1 AND price > 500000;



 
 
 
 

