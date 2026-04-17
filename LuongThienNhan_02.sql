create database test;
use test;
-- Câu 1
CREATE TABLE sessions (
    session_id INT PRIMARY KEY,
    session_title VARCHAR(150) NOT NULL,
    session_description VARCHAR(255),
    session_status INT DEFAULT 1 NOT NULL
);
CREATE TABLE lessons(
    lesson_id INT PRIMARY KEY,
    lesson_title VARCHAR(150) NOT NULL,
    lesson_content TEXT NOT NULL,
    lesson_status INT NOT NULL,
    session_id INT NOT NULL,
    FOREIGN KEY (session_id) REFERENCES sessions(session_id)
);
ALTER TABLE lessons ADD COLUMN duration INT;
ALTER TABLE lessons MODIFY COLUMN lesson_content MEDIUMTEXT NOT NULL;
-- Câu 2
INSERT INTO sessions (session_id, session_title, session_description) 
VALUES 
(1, 'Học HTML cơ bản', 'Buổi học về cấu trúc Web'),
(2, 'Học MySQL cơ bản', 'Buổi học về cơ sở dữ liệu');
INSERT INTO lessons (lesson_id, lesson_title, lesson_content, lesson_status, session_id, duration) 
VALUES 
(10, 'Thẻ b, i, u', 'Nội dung ngắn', 1, 1, 15),
(11, 'Thẻ Table', 'Nội dung ngắn', 1, 1, 20),
(12, 'Thẻ Form', 'Cuộc sống không phải là chờ đợi cơn bão đi qua, mà là học cách khiêu vũ dưới những cơn mưa. Hãy sống là chính mình, bình thường nhưng không tầm thường. Mỗi ngày thức dậy là một món quà, hãy mỉm cười và nỗ lực hết mình để biến ước mơ thành hiện thực ngay hôm nay bạn nhé!', 1, 1, 30),
(20, 'Lệnh SELECT', 'Cách lấy dữ liệu', 1, 2, 25),
(21, 'Lệnh INSERT', 'Cách thêm dữ liệu', 1, 2, 10),
(22, 'Lệnh DELETE', 'Cách xóa dữ liệu', 0, 2, 15);
-- Câu 3
SELECT lesson_id, lesson_title, lesson_content, lesson_status, session_id FROM lessons;
SELECT * FROM lessons WHERE session_id = 1;
SELECT * FROM lessons WHERE lesson_status = 1;
SELECT lesson_title FROM lessons;
-- Câu 4
UPDATE lessons SET lesson_title = 'Các thẻ định dạng văn bản' WHERE lesson_id = 10;
UPDATE lessons SET lesson_status = 0 WHERE session_id = 2;
-- Câu 5
DELETE FROM lessons WHERE lesson_id = 22;
DELETE FROM lessons WHERE session_id = 1; 
DELETE FROM sessions WHERE session_id = 1;