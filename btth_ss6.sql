CREATE DATABASE topUser;
USE topUser;
CREATE TABLE Users (
    id INT PRIMARY KEY,
    fullName VARCHAR(100) NOT NULL
);

CREATE TABLE Hotels (
    id INT PRIMARY KEY,
    hotelName VARCHAR(100) NOT NULL,
    starRating INT NOT NULL
);

CREATE TABLE Bookings (
    id INT PRIMARY KEY,
    userId INT,
    hotelId INT,
    price DECIMAL(18, 2),
    status VARCHAR(20) 
);
INSERT INTO Users (userId, fullName) 
VALUES 
(1, 'Nguyễn Văn A'),
(2, 'Trần Thị B'), 
(3, 'Lê Văn C'), 
(4, 'Phạm Minh D');

INSERT INTO Hotels (hotelId, hotelName, starRating) 
VALUES 
(101, 'Vinpearl Luxury', 5), 
(102, 'Muong Thanh Grand', 4), 
(103, 'Rex Hotel', 5), 
(104, 'Sunlight Hotel', 3);

INSERT INTO Bookings (id, userId, hotelId, price, status) 
VALUES 
(1, 1, 101, 30000000, 'COMPLETED'),
(2, 1, 103, 25000000, 'COMPLETED'), 
(3, 1, 101, -2000000, 'COMPLETED'), 
(4, 2, 101, 55000000, 'COMPLETED'), 
(5, 2, 102, 60000000, 'COMPLETED'), 
(6, 3, 101, 80000000, 'CANCELLED'), 
(7, 4, 104, 70000000, 'COMPLETED');
SELECT 
    Users.fullName AS [KIM NGAN],
    Hotels.starRating AS [Hạng Khách Sạn],
    SUM(Bookings.price) AS [Tổng]
FROM 
    Users
INNER JOIN 
    Bookings ON Users.id = Bookings.userId
INNER JOIN 
    Hotels ON Bookings.hotelId = Hotels.id
WHERE 
-- điều kiện chỉ tính đơn hàng hoàn tất thôi
    Bookings.status = 'COMPLETED' 
-- dùng để loại bỏ các đơn hoàn tiền
    AND Bookings.price > 0              
GROUP BY -- nhóm theo ID tránh trùng
    Users.id,                            
    Users.fullName,                     
    Hotels.starRating                    
HAVING 
    SUM(Bookings.price) > 50000000    
ORDER BY 
    Hotels.starRating DESC,              
    [Tổng] DESC;             