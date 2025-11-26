-- cơ bản
-- 1. Đếm tổng số sản phẩm trong bảng Products
SELECT COUNT(*) AS total_products
FROM Products;

-- 2. Tính tổng giá trị của tất cả các đơn hàng trong Orders
SELECT SUM(total_amount) AS total_revenue
FROM Orders;

-- 3. Tính giá bán trung bình của tất cả sản phẩm trong Products
SELECT AVG(price) AS average_price
FROM Products;

-- 4. Tìm đơn hàng có giá trị lớn nhất (max_order_amount) và nhỏ nhất (min_order_amount)
SELECT 
  MAX(total_amount) AS max_order_amount,
  MIN(total_amount) AS min_order_amount
FROM Orders;

-- 5. Đếm số lượng khách hàng đến từ thành phố 'Hanoi' trong bảng Customers
SELECT COUNT(*) AS hanoi_customers_count
FROM Customers
WHERE city = 'Hanoi';

-- Cơ bản2
-- 1. Đếm tổng số nhân viên trong công ty
SELECT 
  COUNT(*) AS number_of_employees
FROM Employees;

-- 2. Tổng quỹ lương hàng tháng của toàn công ty
SELECT 
  SUM(salary) AS total_monthly_salary
FROM Employees;

-- 3. Mức lương trung bình của một nhân viên
SELECT 
  AVG(salary) AS average_salary
FROM Employees;

-- 4. Mức lương cao nhất trong công ty
SELECT 
  MAX(salary) AS highest_salary
FROM Employees;

-- 5. Mức lương thấp nhất trong công ty
SELECT 
  MIN(salary) AS lowest_salary
FROM Employees;

-- 6. Ngày vào làm sớm nhất (nhân viên lâu năm nhất)
SELECT 
  MIN(hire_date) AS earliest_hire_date
FROM Employees;

-- 7. Tổng lương hàng tháng của riêng phòng ban 'IT'
SELECT 
  SUM(salary) AS it_department_salary
FROM Employees
WHERE department = 'IT';

-- cơ bản 3
-- 1. Đếm tổng số đầu sách có trong thư viện
SELECT COUNT(*) AS total_books
FROM Books;

-- 2. Tổng số trang của tất cả sách trong thư viện
SELECT SUM(pages) AS total_pages_in_library
FROM Books;

-- 3. Số trang trung bình của một cuốn sách
SELECT AVG(pages) AS average_pages_per_book
FROM Books;

-- 4. Năm xuất bản của cuốn sách cũ nhất
SELECT MIN(publication_year) AS oldest_book_year
FROM Books;

-- 5. Năm xuất bản của cuốn sách mới nhất
SELECT MAX(publication_year) AS newest_book_year
FROM Books;

-- 6. Ngày mượn sách đầu tiên được ghi nhận trong lịch sử
SELECT MIN(borrow_date) AS first_borrow_date
FROM BorrowingRecords;

-- 7. Đếm số lượng sách được xuất bản sau năm 2000
SELECT COUNT(*) AS books_after_2000
FROM Books
WHERE publication_year > 2000;


