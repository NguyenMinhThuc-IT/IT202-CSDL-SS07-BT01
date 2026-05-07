CREATE DATABASE Accounting_DB;
USE Accounting_DB;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    price DECIMAL(15, 2),
    instructor_id INT
);

-- Chèn dữ liệu mẫu
-- Giả sử ban đầu ông Trần Văn A (ID = 5) chỉ có 1 khóa học
INSERT INTO Courses (title, price, instructor_id) VALUES 
('Lập trình Java', 500000, 5),
('Thiết kế đồ họa', 500000, 2),
('Kế toán doanh nghiệp', 700000, 5), -- Khóa học mới khiến code cũ sập
('Marketing Online', 300000, 8);

SELECT title, price
FROM Courses
WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);

SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);

/*
Toán tử = (Scalar Comparison): Trong toán học và SQL, dấu = là phép so sánh đơn trị. Nó yêu cầu vế bên phải chỉ được phép là một hằng số duy nhất (Scalar value).

Vấn đề: Khi ông Trần Văn A chỉ có 1 khóa học, Subquery trả về 1 giá trị (ví dụ: 500000), phép so sánh price = 500000 hoạt động bình thường.

Thảm họa: Khi ông A mở thêm khóa học thứ hai với mức giá khác (ví dụ: 700000), Subquery lúc này trả về một tập hợp {500000, 700000}.
*/