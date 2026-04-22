/*Trong SQL, toán tử = là một toán tử so sánh đơn trị (scalar comparison). 
Nó kỳ vọng mỗi bên của dấu bằng chỉ có duy nhất một giá trị.
Cách giải quyết : thay thế toán tử so sánh đơn trị = bằng toán tử tập hợp IN.
 Toán tử IN cho phép kiểm tra xem một giá trị có nằm trong một danh sách
 (tập hợp) kết quả trả về hay không.*/
create database BaiTaps7;
use BaiTaps7;
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10, 2),
    instructor_id INT
);
INSERT INTO Courses (course_id, title, price, instructor_id) VALUES
(1, 'SQL Cơ Bản', 500000, 5),      
(2, 'Python Nhập Môn', 700000, 5),   
(3, 'Java Web', 1000000, 10),      
(4, 'Data Analytics', 500000, 12),
(5, 'Machine Learning', 700000, 15); 

SELECT title, price
FROM Courses
WHERE price /*= */ in (SELECT price FROM Courses WHERE instructor_id = 5);
