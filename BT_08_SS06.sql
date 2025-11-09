CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10,2)
);
INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-15', 1500000),
(2, '2024-01-20', 2300000),
(1, '2024-02-10', 4500000),
(3, '2024-02-15', 3200000),
(2, '2024-03-05', 6800000),
(4, '2024-03-20', 1200000),
(1, '2024-04-10', 5500000),
(3, '2024-04-25', 7200000),
(5, '2024-05-12', 3900000),
(2, '2024-05-28' 8500000),
(4, '2024-06-15', 2100000),
(1, '2024-06-30', 4800000);
CREATE TABLE Customer (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100)
);
-- Thêm khách hàng
INSERT INTO Customer (name) VALUES
('Nguyễn Văn An'),
('Trần Thị Bình'),
('Lê Văn Cường'),
('Phạm Thị Dung'),
('Hoàng Văn Em');

-- Thêm đơn hàng (liên kết với customer_id)
INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-15', 1500000),
(1, '2024-02-10', 4500000),
(1, '2024-03-05', 6800000),
(2, '2024-01-20', 2300000),
(2, '2024-04-25', 7200000),
(3, '2024-02-15', 3200000),
(4, '2024-03-20', 1200000),
(4, '2024-05-28', 8500000);
--1.Hiển thị tên khách hàng và tổng tiền đã mua, sắp xếp theo tổng tiền giảm dần
SELECT 
    c.name AS customer_name,
    SUM(o.total_amount) AS total_spent
FROM Customer c
INNER JOIN Orders o ON c.id = o.customer_id
GROUP BY c.name
ORDER BY total_spent DESC;
--2. Tìm khách hàng có tổng chi tiêu cao nhất (dùng Subquery với MAX)
SELECT 
    c.name AS customer_name,
    SUM(o.total_amount) AS total_spent
FROM Customer c
INNER JOIN Orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
HAVING SUM(o.total_amount) = (
    SELECT MAX(total_spent)
    FROM (
        SELECT SUM(o2.total_amount) AS total_spent
        FROM Orders o2
        GROUP BY o2.customer_id
    ) AS customer_totals
);
--3. Liệt kê khách hàng chưa từng mua hàng (LEFT JOIN + IS NULL)
SELECT 
    c.id,
    c.name AS customer_name
FROM Customer c
LEFT JOIN Orders o ON c.id = o.customer_id
WHERE o.id IS NULL;
--4. Hiển thị khách hàng có tổng chi tiêu > trung bình của toàn bộ khách hàng (dùng Subquery trong HAVING)
SELECT 
    c.name AS customer_name,
    SUM(o.total_amount) AS total_spent
FROM Customer c
INNER JOIN Orders o ON c.id = o.customer_id
GROUP BY c.id, c.name
HAVING SUM(o.total_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(o2.total_amount) AS customer_total
        FROM Orders o2
        GROUP BY o2.customer_id
    ) AS customer_totals
);