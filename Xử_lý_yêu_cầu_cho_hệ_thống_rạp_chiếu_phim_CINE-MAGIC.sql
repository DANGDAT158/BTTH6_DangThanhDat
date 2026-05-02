CREATE DATABASE Cine_Magic;
USE Cine_Magic;

CREATE TABLE movies (
   id INT PRIMARY KEY AUTO_INCREMENT,
   title VARCHAR(255) NOT NULL,
   duration_minutes INT NOT NULL,
   age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0,13,16,18))
);

CREATE TABLE rooms (
   id INT PRIMARY KEY AUTO_INCREMENT,
   name VARCHAR(100) NOT NULL,
   max_seats INT NOT NULL,
   status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active','maintenance'))
);

CREATE TABLE showtimes (
   id INT PRIMARY KEY AUTO_INCREMENT,
   movie_id INT NOT NULL,
   room_id INT NOT NULL,
   show_time DATETIME NOT NULL,
   ticket_price DECIMAL(10,2) NOT NULL CHECK (ticket_price >= 0),

   FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE,
   FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
);

CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE
);

-- Thêm phim
INSERT INTO movies (title, duration_minutes, age_restriction) 
VALUES
('Phí Phông: Quỷ Máu Rừng Thiêng', 120, 16),
('Heo 5 móng', 103, 18), 
('Cảm ơn người đã thức cùng tôi', 137, 0),
('Đếm Ngày Xa mẹ', 109, 13);

-- Thêm phòng chiếu
INSERT INTO rooms (name, max_seats, status) 
VALUES
('Phòng 1', 150, 'active'),
('Phòng 2', 80, 'active'), 
('Phòng 3', 100, 'active'),
('Phòng 4', 100, 'maintenance');

-- Thêm lịch chiếu
INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) 
VALUES
(1, 1, '2026-05-01 18:00:00', 60000),
(2, 3, '2026-05-01 20:00:00', 100000),
(3, 1, '2026-05-02 09:00:00', 70000),
(4, 3, '2026-05-02 21:00:00', 50000),
(1, 3, '2026-05-03 19:00:00', 60000);

-- Thêm vé
INSERT INTO bookings (showtime_id, customer_name, phone) 
VALUES
(1, 'Nguyễn Văn A', '0947238924'),
(2, 'Trần Thị B', '0819055979'),
(3, 'Lê Văn C', '0979723481'),
(4, 'Phạm Thị D', '0987654321'),
(5, 'Hoàng Văn E', '0966126378'),
(1, 'Nguyễn Văn F', '0992237183'),
(2, 'Trần Thị G', '0912177939'),
(3, 'Lê Văn H', '0958812321'),
(4, 'Phạm Thị I', '0846288134'),
(5, 'Hoàng Văn K', '0914472856');

-- Bảo trì phòng 1
UPDATE rooms
SET status = 'maintenance'
WHERE id = 1;

-- Chuyển lịch chiếu phòng 1 sang phòng 2
UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

-- Hủy vé
DELETE FROM bookings
WHERE phone = '0987654321';

-- Ngừng chiếu phim có mã là 3
DELETE FROM movies
WHERE id = 3;