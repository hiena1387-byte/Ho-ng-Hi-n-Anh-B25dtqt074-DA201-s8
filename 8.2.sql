-- khá 4
-- 1. Tạo bảng Products
CREATE TABLE Products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(255),
  category VARCHAR(100),
  price DECIMAL(10,2)
);

-- 2. Tạo bảng Orders
CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  total_amount DECIMAL(10,2)
);

-- 3. Chèn dữ liệu mẫu vào Products
INSERT INTO Products (product_id, product_name, category, price) VALUES
(1, 'Laptop A', 'Electronics', 1200.00),
(2, 'Smartphone B', 'Electronics', 800.00),
(3, 'T-Shirt C', 'Clothing', 25.00),
(4, 'Novel D', 'Books', 15.00),
(5, 'Jeans E', 'Clothing', 40.00),
(6, 'Laptop F', 'Electronics', 1500.00),
(7, 'Book G', 'Books', 30.00),
(8, 'Shoes H', 'Clothing', 60.00),
(9, 'Headphones I', 'Electronics', 150.00),
(10,'Book J', 'Books', 20.00);

-- 4. Chèn dữ liệu mẫu vào Orders
INSERT INTO Orders (order_id, customer_id, order_date, total_amount) VALUES
(100, 1, '2025-11-01', 1200.00),
(101, 2, '2025-11-02', 800.00),
(102, 1, '2025-11-05', 1500.00),
(103, 3, '2025-11-06', 25.00),
(104, 2, '2025-11-07', 40.00),
(105, 4, '2025-11-08', 15.00),
(106, 3, '2025-11-09', 60.00),
(107, 2, '2025-11-10', 150.00),
(108, 4, '2025-11-11', 30.00),
(109, 1, '2025-11-12', 20.00);

-- === Các truy vấn thống kê / báo cáo ===

-- A. Đếm số lượng sản phẩm theo từng danh mục
SELECT
  category,
  COUNT(*) AS number_of_products
FROM Products
GROUP BY category;

-- B. Tính tổng doanh thu mỗi khách hàng
SELECT
  customer_id,

-- khá 5
-- 1. Tổng doanh thu trong tháng
SELECT 
  SUM(total_amount) AS total_revenue
FROM Sales;

-- 2. Có tất cả bao nhiêu giao dịch đã được thực hiện trong tháng
SELECT 
  COUNT(*) AS total_transactions
FROM Sales;

-- 3. Giá trị hóa đơn trung bình của một giao dịch
SELECT 
  AVG(total_amount) AS average_transaction_value
FROM Sales;

-- 4. Giá trị hóa đơn cao nhất và thấp nhất trong tháng
SELECT 
  MAX(total_amount) AS max_transaction_value,
  MIN(total_amount) AS min_transaction_value
FROM Sales;

-- 5. Ngày giao dịch đầu tiên và cuối cùng của tháng
SELECT 
  MIN(transaction_date) AS first_transaction_date,
  MAX(transaction_date) AS last_transaction_date
FROM Sales;

-- giỏi
SELECT
  ma_khach_hang,
  SUM(phi_hang_thang) AS tong_chi_tieu,
  COUNT(*) AS so_goi_da_mua,
  MIN(ngay_bat_dau) AS ngay_tham_gia_dau_tien,
  CASE
    WHEN SUM(phi_hang_thang) >= 300000 THEN 'VIP'
    ELSE 'Regular'
  END AS segment
FROM DangKyGoi
GROUP BY ma_khach_hang;

SELECT
  ma_khach_hang,
  SUM(phi_hang_thang) AS tong_chi_tieu,
  COUNT(*) AS so_goi_da_mua,
  MIN(ngay_bat_dau) AS ngay_tham_gia_dau_tien
FROM DangKyGoi
GROUP BY ma_khach_hang
HAVING SUM(phi_hang_thang) >= 300000
   AND MIN(ngay_bat_dau) <= '2022-01-01';

SELECT
  ma_khach_hang,
  SUM(phi_hang_thang) AS tong_chi_tieu,
  COUNT(*) AS so_goi_da_mua,
  MIN(ngay_bat_dau) AS ngay_tham_gia_dau_tien
FROM DangKyGoi
GROUP BY ma_khach_hang
ORDER BY tong_chi_tieu DESC
LIMIT 5;
