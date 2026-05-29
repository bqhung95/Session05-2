---CREATE DATABASE Products_Revenue;
----CREATE SCHEMA PR;
CREATE TABLE SV.Products(
                            product_id SERIAL PRIMARY KEY,
                            product_name VARCHAR(100) NOT NULL,
                            category VARCHAR(50) NOT NULL
);

CREATE TABLE SV.Orders(
                          order_id SERIAL PRIMARY KEY,
                          product_id INT NOT NULL,
                          quantity INT NOT NULL,
                          total_price INT NOT NULL
);

INSERT INTO SV.Products (product_name, category)
VALUES ('Laptop Dell','Electronics'),
       ('Iphone 15','Electronics'),
       ('Bàn học gỗ','Furniture'),
       ('Ghế xoay','Furniture');

INSERT INTO SV.Orders(product_id, quantity, total_price)
VALUES ('1','2','2200'),
       ('2','3','3300'),
       ('3','5','2500'),
       ('4','4','1600'),
       ('1','1','1100');
SELECT * FROM SV.Products;
SELECT * FROM SV.Orders;

--- 1. Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
---Hiển thị: product_name, total_revenue
SELECT sv.product_name, SUM(o.total_price) as tota_revenue
FROM SV.Orders o
INNER JOIN SV.Products sv ON o.product_id = sv.product_id
GROUP BY sv.product_id, sv.product_name
HAVING SUM(o.total_price) = (
        SELECT MAX(o.total_price)
        FROM sv.Orders o
);
----2. Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category (dùng JOIN + GROUP BY)
SELECT sv.product_name,
       SUM(o.total_price) as tota_revenue,
       SUM(o.quantity) as total_quantity,
       count(o.order_id) as so_don_hang
FROM SV.Orders o
         INNER JOIN SV.Products sv ON o.product_id = sv.product_id
GROUP BY sv.product_name;
