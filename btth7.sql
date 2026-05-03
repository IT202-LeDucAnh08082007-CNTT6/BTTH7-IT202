CREATE DATABASE Cinema;
USE Cinema;

CREATE TABLE movies (
    id INT PRIMARY KEY,
    title VARCHAR(255),
    duration_minutes INT,
    age_restriction INT DEFAULT 0
);

CREATE TABLE rooms (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    max_seats INT,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE showtimes (
    id INT PRIMARY KEY,
    movie_id INT,
    room_id INT,
    show_time DATETIME,
    ticket_price DECIMAL(10, 2) CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY,
    showtime_id INT,
    customer_name VARCHAR(100),
    phone VARCHAR(15),
    booking_date DATETIME,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (id, title, duration_minutes, age_restriction) VALUES 
(1, 'Avengers: Endgame', 181, 13),
(2, 'The Batman', 176, 16),
(3, 'Joker: Folie à Deux', 138, 18),
(4, 'Kung Fu Panda 4', 94, 0);

INSERT INTO rooms (id, name, max_seats, status) VALUES 
(1, 'Room 01', 120, 'active'),
(2, 'Room 02', 150, 'active'),
(3, 'Room 03', 80, 'maintenance');

INSERT INTO showtimes (id, movie_id, room_id, show_time, ticket_price) VALUES 
(1, 1, 1, '2026-05-01 08:00:00', 95000),
(2, 2, 2, '2026-05-01 09:30:00', 110000),
(3, 3, 1, '2026-05-01 13:00:00', 120000),
(4, 4, 2, '2026-05-01 14:00:00', 85000),
(5, 1, 2, '2026-05-01 19:00:00', 105000);

INSERT INTO bookings (id, showtime_id, customer_name, phone, booking_date) VALUES 
(1, 1, 'Nguyen Van A', '0901234567', '2026-04-30 10:00:00'),
(2, 1, 'Tran Thi B', '0902345678', '2026-04-30 11:30:00'),
(3, 2, 'Le Van C', '0903456789', '2026-04-30 14:20:00'),
(4, 2, 'Pham Minh D', '0904567890', '2026-05-01 07:15:00'),
(5, 3, 'Hoang Anh E', '0905678901', '2026-05-01 08:00:00'),
(6, 3, 'Do Thi F', '0906789012', '2026-05-01 09:45:00'),
(7, 4, 'Bui Quang G', '0907890123', '2026-05-01 10:10:00'),
(8, 4, 'Ngo Thanh H', '0908901234', '2026-05-01 11:00:00'),
(9, 5, 'Ly Minh I', '0909012345', '2026-05-01 15:30:00'),
(10, 5, 'Vu Hoang J', '0900123456', '2026-05-01 16:00:00');

UPDATE rooms 
SET status = 'maintenance' 
WHERE id = 1;

UPDATE showtimes 
SET room_id = 2 
WHERE room_id = 1;

DELETE FROM bookings 
WHERE phone = '0987654321';

DELETE FROM bookings 
WHERE showtime_id IN (SELECT id FROM showtimes WHERE movie_id = 3);

DELETE FROM showtimes 
WHERE movie_id = 3;

DELETE FROM movies 
WHERE id = 3;

SELECT * 
FROM movies 
WHERE duration_minutes BETWEEN 90 AND 120;

SELECT * 
FROM bookings 
WHERE showtime_id = 2 
ORDER BY booking_date DESC;

SELECT * 
FROM movies 
WHERE age_restriction = 18 OR duration_minutes > 150;

SELECT * 
FROM showtimes 
WHERE ticket_price > 100000 
AND MONTH(show_time) = MONTH(CURRENT_DATE()) 
AND YEAR(show_time) = YEAR(CURRENT_DATE());