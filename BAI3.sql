use product; 

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY ,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
    Status VARCHAR(20),    -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

-- 2. Dữ liệu mẫu với các "Bẫy dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'),   -- Mới mua (loại)
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),                -- Lỗi: Không có Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'),  -- Lỗi: Tài khoản bị khóa
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');   -- Lỗi: Sai thành phố

SELECT FullName, Email, City, LastPurchaseDate 
FROM CUSTOMERS 
WHERE Status = 'ACTIVE' AND Email IS NOT NULL AND CITY = N'Hà Nội' AND LastPurchaseDate <= CURRENT_DATE - INTERVAL 6 MONTH;
