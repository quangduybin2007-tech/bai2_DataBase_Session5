USE cine_magic;

-- Xóa bảng cũ
DROP TABLE IF EXISTS Restaurants;

-- Tạo lại bảng mới với đầy đủ cột created_at
CREATE TABLE Restaurants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100),
    address VARCHAR(255),
    district VARCHAR(50),
    rating FLOAT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Sau đó bạn chạy lại lệnh INSERT và SELECT như cũ
INSERT INTO Restaurants (restaurant_name, address, district, rating, created_at) VALUES
('Quán A', '123 Lê Lợi', 'Quận 1', 4.5, '2026-01-01 10:00:00'),
('Quán B', '456 Trần Hưng Đạo', 'Quận 3', 4.7, '2026-02-15 08:30:00'),
('Quán C', '789 Nguyễn Huệ', 'Quận 1', 3.2, '2026-03-10 14:20:00'),
('Quán D', '111 Hai Bà Trưng', 'Quận 3', 4.2, '2026-04-05 09:15:00'),
('Quán E', '222 Điện Biên Phủ', 'Quận 2', 4.8, '2026-05-01 17:00:00');

SELECT restaurant_name, created_at
FROM Restaurants
ORDER BY created_at DESC
LIMIT 5;