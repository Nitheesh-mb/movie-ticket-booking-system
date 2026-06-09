CREATE DATABASE IF NOT EXISTS movie_booking_db;
USE movie_booking_db;

DROP TABLE IF EXISTS seat_locks;
DROP TABLE IF EXISTS movie_ratings;
DROP TABLE IF EXISTS booking_sequence;
DROP TABLE IF EXISTS booked_seats;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS shows;
DROP TABLE IF EXISTS theaters;
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    password VARCHAR(255) NOT NULL,
    role ENUM('CUSTOMER', 'ADMIN') DEFAULT 'CUSTOMER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    genre VARCHAR(50),
    language VARCHAR(50),
    duration INT,
    description TEXT,
    poster_url VARCHAR(500),
    avg_rating DECIMAL(3,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE theaters (
    theater_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    location VARCHAR(300),
    total_seats INT NOT NULL,
    seat_rows INT DEFAULT 5,
    seat_cols INT DEFAULT 10
) ENGINE=InnoDB;

CREATE TABLE shows (
    show_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    theater_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id) ON DELETE CASCADE,
    FOREIGN KEY (theater_id) REFERENCES theaters(theater_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    show_id INT NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL,
    status ENUM('BOOKED', 'CANCELLED') DEFAULT 'BOOKED',
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (show_id) REFERENCES shows(show_id)
) ENGINE=InnoDB;

CREATE TABLE booked_seats (
    id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    seat_number VARCHAR(5) NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO users (name, email, phone, password, role) VALUES
 ('Admin', 'admin@moviebooking.com', '0000000000',
  '$2a$10$BLrZNOvrcV8X6ZRH4VeH7e5EON.JdED3aaHjvdQFcHDw0DIx/cpQe', 'ADMIN');

INSERT INTO movies (title, genre, language, duration, description, poster_url, avg_rating) VALUES
('The Dark Knight', 'Action', 'English', 152,
 'When the menace known as the Joker wreaks havoc on Gotham, Batman must accept one of the greatest psychological and physical tests.',
 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911BTUgMe1nTGsO.jpg', 4.8),
('Inception', 'Sci-Fi', 'English', 148,
 'A thief who steals corporate secrets through dream-sharing technology is given the inverse task of planting an idea.',
 'https://image.tmdb.org/t/p/w500/edv5CZvWj09upOsy2Y6IwDhK8bt.jpg', 4.7),
('Interstellar', 'Sci-Fi', 'English', 169,
 'A team of explorers travel through a wormhole in space in an attempt to ensure humanitys survival.',
 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg', 4.6),
('Avengers: Endgame', 'Action', 'English', 181,
 'After the devastating events of Infinity War, the Avengers assemble once more to reverse Thanos actions and restore balance.',
 'https://image.tmdb.org/t/p/w500/or06FN3Dka5tukK1e9sl16pB3iy.jpg', 4.9),
('Parasite', 'Thriller', 'Korean', 132,
 'Greed and class discrimination threaten the symbiotic relationship between the wealthy Park family and the destitute Kim clan.',
 'https://image.tmdb.org/t/p/w500/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg', 4.5),
('RRR', 'Action', 'Telugu', 187,
 'A fictional story about two Indian revolutionaries, Alluri Sitarama Raju and Komaram Bheem, and their fight against the British Raj.',
 'https://image.tmdb.org/t/p/w500/nEufeZYpR9ivn3YqxMbLMDp8VGs.jpg', 4.7);

INSERT INTO theaters (name, location, total_seats, seat_rows, seat_cols) VALUES
('INOX Multiplex', 'Downtown Mall, City Center', 50, 5, 10),
('PVR Cinemas', 'Phoenix Mall, Sector 12', 80, 8, 10),
('Cinepolis', 'South City Mall, Ring Road', 60, 6, 10);

INSERT INTO shows (movie_id, theater_id, show_date, show_time, ticket_price) VALUES
(1, 1, CURDATE() + INTERVAL 1 DAY, '10:00:00', 250.00),
(1, 1, CURDATE() + INTERVAL 1 DAY, '14:00:00', 300.00),
(1, 2, CURDATE() + INTERVAL 2 DAY, '18:00:00', 350.00),
(2, 1, CURDATE() + INTERVAL 1 DAY, '11:00:00', 250.00),
(2, 2, CURDATE() + INTERVAL 1 DAY, '15:00:00', 300.00),
(2, 3, CURDATE() + INTERVAL 3 DAY, '20:00:00', 400.00),
(3, 2, CURDATE() + INTERVAL 2 DAY, '10:00:00', 280.00),
(3, 3, CURDATE() + INTERVAL 2 DAY, '16:00:00', 320.00),
(4, 1, CURDATE() + INTERVAL 3 DAY, '12:00:00', 350.00),
(4, 3, CURDATE() + INTERVAL 3 DAY, '19:00:00', 400.00),
(5, 2, CURDATE() + INTERVAL 1 DAY, '13:00:00', 250.00),
(6, 3, CURDATE() + INTERVAL 2 DAY, '11:00:00', 200.00);
