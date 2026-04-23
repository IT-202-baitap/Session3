CREATE DATABASE dtb_ss03_vandungcoban4;
USE dtb_ss03_vandungcoban4;

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18,2),
    Status VARCHAR(20),
    IsDeleted TINYINT(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyen Van A', '2023-01-10', 500000, 'Completed'),
('Khach hang vang lai', '2023-02-15', 1200000, 'Canceled'),
('Tran Thi B', '2023-05-20', 300000, 'Canceled'),
('Le Van C', '2024-01-05', 850000, 'Completed');

UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

SELECT *
FROM ORDERS
WHERE Status = 'Completed'
  AND IsDeleted = 0;