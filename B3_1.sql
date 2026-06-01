-- Tạo bảng products
CREATE TABLE products (
      product_id INT PRIMARY KEY,
      product_name VARCHAR(100),
      category VARCHAR(50)
);

-- Tạo bảng orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    total_price INT,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Chèn dữ liệu vào bảng products (Nhập bảng này trước vì nó chứa khóa chính)
INSERT INTO products (product_id, product_name, category)
VALUES
    (1, 'Laptop Dell', 'Electronics'),
    (2, 'IPhone 15', 'Electronics'),
    (3, 'Ban hoc go', 'Furniture'), -- Mình bỏ dấu tiếng Việt để an toàn khi dùng VARCHAR
    (4, 'Ghe xoay', 'Furniture');  -- Tương tự như trên

-- Chèn dữ liệu vào bảng orders
INSERT INTO orders (order_id, product_id, quantity, total_price)
VALUES
    (101, 1, 2, 2200),
    (102, 2, 3, 3300),
    (103, 3, 5, 2500),
    (104, 4, 4, 1600),
    (105, 1, 1, 1100);

SELECT
    p.product_name,
    SUM(o.total_price) AS total_revenue
FROM products p
         JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(o.total_price) >= ALL (
    -- Đây là truy vấn con (Subquery)
    -- Nó tính tổng doanh thu của từng sản phẩm để tạo thành một danh sách
    SELECT SUM(total_price)
    FROM orders
    GROUP BY product_id
);