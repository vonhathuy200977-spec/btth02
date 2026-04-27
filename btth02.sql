CREATE DATABASE btth02;
USE btth02;

CREATE TABLE AUTHOR (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE BOOK (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    FOREIGN KEY (author_id) REFERENCES AUTHOR(id)
);

CREATE TABLE CUSTOMERS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO AUTHOR (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO BOOK (book_name, category, author_id, price, publish_year) VALUES
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 90000, 2010),
('Mắt biếc', 'Văn học', 1, 85000, 1990),
('Án mạng trên sông Nile', 'Trinh thám', 2, 120000, 1937),
('Vụ án mạng bí ẩn ở Styles', 'Trinh thám', 2, 110000, 1920),
('Đắc nhân tâm', 'Kỹ năng', 3, 100000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 95000, 1948),
('Sherlock Holmes', 'Trinh thám', 2, 130000, 1892),
('Tuổi trẻ đáng giá bao nhiêu', 'Kỹ năng', 1, 88000, 2015);

INSERT INTO CUSTOMERS (full_name, email, phone) VALUES
('Nguyễn Văn A', 'a@gmail.com', '0123456789'),
('Trần Thị B', 'b@gmail.com', '0123456790'),
('Lê Văn C', 'c@gmail.com', '0123456791'),
('Phạm Thị D', 'd@gmail.com', '0123456792'),
('Hoàng Văn E', 'e@gmail.com', '0123456793');


