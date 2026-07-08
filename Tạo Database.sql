-- ============================================================================
-- PHẦN 1: KHỞI TẠO MỚI DATABASE TỪ CON SỐ 0
-- ============================================================================
CREATE DATABASE H2Shop_SCM;
GO

USE H2Shop_SCM;
GO

-- ============================================================================
-- PHẦN 2: DỰNG CẤU TRÚC BẢNG (CHUẨN IDENTITY CỦA SQL SERVER)
-- ============================================================================

CREATE TABLE Customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_name NVARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) NOT NULL,
    shipping_address NVARCHAR(255) NOT NULL
);

CREATE TABLE Orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT,
    order_source NVARCHAR(50) NOT NULL,
    order_status NVARCHAR(50) NOT NULL,
    payment_method NVARCHAR(50) NOT NULL,
    created_at DATETIME NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Products (
    product_id INT IDENTITY(1,1) PRIMARY KEY,
    product_name NVARCHAR(150) NOT NULL,
    barcode VARCHAR(50) UNIQUE NOT NULL,
    price DECIMAL(15, 2) NOT NULL
);

CREATE TABLE Order_Items (
    order_item_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Warehouse_Locations (
    location_id INT IDENTITY(1,1) PRIMARY KEY,
    facility_name NVARCHAR(100) NOT NULL,
    zone_area NVARCHAR(100) NOT NULL,
    shelf_row NVARCHAR(50) NOT NULL
);

CREATE TABLE Inventory (
    inventory_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT,
    location_id INT,
    stock_on_hand INT NOT NULL DEFAULT 0,
    stock_allocated INT NOT NULL DEFAULT 0,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (location_id) REFERENCES Warehouse_Locations(location_id)
);

CREATE TABLE Vehicles_Drivers (
    driver_id INT IDENTITY(1,1) PRIMARY KEY,
    driver_name NVARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) NOT NULL,
    vehicle_plate VARCHAR(20) NOT NULL,
    driver_status NVARCHAR(50) NOT NULL
);

CREATE TABLE Shipments (
    shipment_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id INT,
    driver_id INT,
    district_area NVARCHAR(100) NOT NULL,
    cod_amount DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    delivery_status NVARCHAR(50) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (driver_id) REFERENCES Vehicles_Drivers(driver_id)
);
GO

-- ============================================================================
-- PHẦN 3: NẠP DỮ LIỆU CHUẨN HOÀN CHỈNH (ĐÃ FIX DẤU NHÁY ĐƠN)
-- ============================================================================

-- 1. Products
INSERT INTO Products (product_name, barcode, price) VALUES
(N'Tai nghe Sony WH-1000XM5', '8930000000013', 6500000.00),
(N'iPhone 15 Pro 128GB', '8930000000020', 25000000.00),
(N'Loa Bluetooth JBL Charge 5', '8930000000037', 3800000.00),
(N'Chuột Logitech MX Master 3S', '8930000000044', 2400000.00),
(N'Bàn phím cơ Keychron K2 V2', '8930000000051', 1900000.00),
(N'MacBook Air M2 8GB/256GB', '8930000000068', 22500000.00),
(N'Tai nghe AirPods Pro Gen 2', '8930000000075', 5900000.00),
(N'Sạc dự phòng Anker 20000mAh', '8930000000082', 850000.00),
(N'Cáp sạc nhanh Apple Type-C 1m', '8930000000099', 490000.00),
(N'Củ sạc Baseus GaN5 Pro 65W', '8930000000105', 620000.00),
(N'Đế sạc không dây MagSafe', '8930000000112', 1190000.00),
(N'Loa Marshall Acton III', '8930000000129', 6800000.00),
(N'Bút cảm ứng Apple Pencil 2', '8930000000136', 3100000.00),
(N'Ốp lưng iPhone 15 UAG', '8930000000143', 1250000.00),
(N'Chuột gaming Razer DeathAdder', '8930000000150', 1450000.00),
(N'Bàn phím Corsair K70 RGB', '8930000000167', 3200000.00),
(N'Lót chuột cỡ lớn H2Shop', '8930000000174', 250000.00),
(N'Hub chuyển đổi Baseus 7 in 1', '8930000000181', 750000.00),
(N'Kính cường lực JCPAL iPhone', '8930000000198', 350000.00),
(N'Túi chống sốc Tomtoc Laptop', '8930000000204', 890000.00);

-- 2. Warehouse_Locations
INSERT INTO Warehouse_Locations (facility_name, zone_area, shelf_row) VALUES
(N'Tổng kho Bình Tân', N'Khu Phụ Kiện', N'Kệ A - Tầng 2 - Ô 04'),
(N'Tổng kho Bình Tân', N'Khu Điện Thoại', N'Kệ B - Tầng 1 - Ô 02'),
(N'Tổng kho Bình Tân', N'Khu Laptop', N'Kệ C - Tầng 3 - Ô 01'),
(N'Tổng kho Bình Tân', N'Khu Âm Thanh', N'Kệ D - Tầng 2 - Ô 05'),
(N'Cửa hàng Quận 1', N'Khu Trưng Bày A', N'Kệ 01 - Tầng 3 - Ô 01'),
(N'Cửa hàng Quận 1', N'Khu Trưng Bày B', N'Kệ 01 - Tầng 1 - Ô 02'),
(N'Cửa hàng Quận 1', N'Khu Lưu Trữ Phụ Kiện', N'Kệ Kho 01 - Ô 10'),
(N'Cửa hàng Quận 3', N'Khu Trưng Bày B', N'Kệ 02 - Tầng 1 - Ô 05'),
(N'Cửa hàng Quận 3', N'Khu Đơn Online', N'Kệ Online 01 - Ô 02'),
(N'Cửa hàng Quận 3', N'Khu Trưng Bày Apple', N'Kệ Apple - Tầng 1 - Ô 01');

-- 3. Inventory
INSERT INTO Inventory (product_id, location_id, stock_on_hand, stock_allocated) VALUES
(1, 5, 15, 2),  (2, 2, 50, 5),  (3, 1, 30, 0),
(4, 5, 20, 1),  (5, 8, 12, 3),  (6, 3, 25, 4),
(7, 7, 40, 8),  (8, 1, 100, 15), (9, 1, 200, 30),
(10, 7, 60, 5), (11, 6, 18, 2),  (12, 4, 10, 1),
(13, 10, 14, 0), (14, 7, 45, 12), (15, 9, 22, 6);

-- 4. Vehicles_Drivers
INSERT INTO Vehicles_Drivers (driver_name, phone_number, vehicle_plate, driver_status) VALUES
(N'Nguyễn Văn Hùng', '0901234567', '59S1-12345', N'Sẵn sàng'),
(N'Trần Thanh Hải', '0907654321', '59P2-67890', N'Đang đi giao'),
(N'Lê Hoàng Nam', '0911223344', '59U1-11111', N'Sẵn sàng'),
(N'Phạm Minh Tuấn', '0922334455', '59X3-22222', N'Nghỉ ca'),
(N'Trần Trung Chiến', '0933445566', '59A1-99999', N'Sẵn sàng'),
(N'Cao Văn Chương', '0944556677', '59F2-88888', N'Đang đi giao'),
(N'Nguyễn Lê Nhật Cường', '0955667788', '59K3-77777', N'Sẵn sàng'),
(N'Nguyễn Hải Đăng', '0966778899', '59L1-66666', N'Nghỉ ca'),
(N'Trần Phạm Hải Đăng', '0977889900', '59M2-55555', N'Đang đi giao'),
(N'Đàm Thành Đạt', '0988990011', '59N3-44444', N'Sẵn sàng');

-- 5. Customers
INSERT INTO Customers (customer_name, phone_number, shipping_address) VALUES
(N'Lê Thái Bảo', '0938111222', N'123 Nguyễn Thị Minh Khai, Quận 1, TP.HCM'),
(N'Đặng Sĩ Lê Đức', '0938222333', N'456 Cách Mạng Tháng Tám, Quận 3, TP.HCM'),
(N'Nguyễn Tiến Đạt', '0938333444', N'789 Lê Văn Sỹ, Quận Tân Bình, TP.HCM'),
(N'Đặng Phan Ngọc Đức', '0938444555', N'12 Đường số 5, Quận Bình Tân, TP.HCM'),
(N'Phạm Lê Tuấn Anh', '0938555666', N'78 Hùng Vương, Quận 5, TP.HCM'),
(N'Lê Đăng Cường', '0938666777', N'90 Điện Biên Phủ, Quận Bình Thạnh, TP.HCM'),
(N'Nguyễn Nam An', '0938777888', N'34 Lý Tự Trọng, Quận 1, TP.HCM'),
(N'Bùi Nguyễn Mai Anh', '0938888999', N'56 Nguyễn Trãi, Quận 5, TP.HCM'),
(N'Đào Xuân Anh', '0938999000', N'12 Ba Tháng Hai, Quận 10, TP.HCM'),
(N'Đỗ Lan Anh', '0938123456', N'88 Cộng Hòa, Quận Tân Bình, TP.HCM'),
(N'Doãn Đức Anh', '0938234567', N'45 Phan Xích Long, Quận Phú Nhuận, TP.HCM'),
(N'Nguyễn Việt Anh', '0938345678', N'67 Võ Văn Ngân, TP. Thủ Đức, TP.HCM'),
(N'Trần Vũ Quang Anh', '0938456789', N'23 Nguyễn Đình Chiểu, Quận 1, TP.HCM'),
(N'Nguyễn Ngọc Đức', '0938567890', N'105 Trần Hưng Đạo, Quận 5, TP.HCM'),
(N'Nguyễn Hải Đăng', '0938678901', N'12 Trường Chinh, Quận Tân Phú, TP.HCM');

-- 6. Orders
INSERT INTO Orders (customer_id, order_source, order_status, payment_method, created_at) VALUES
(1, 'Shopee', N'Chờ xử lý', 'COD', '2026-07-08 09:00:00'),
(2, 'TikTok Shop', N'Đang soạn hàng', N'Chuyển khoản', '2026-07-08 09:15:00'),
(3, 'Website', N'Đang giao', 'COD', '2026-07-08 08:30:00'),
(4, 'Shopee', N'Đã hoàn thành', N'Chuyển khoản', '2026-07-07 15:20:00'),
(5, 'TikTok Shop', N'Chờ xử lý', 'COD', '2026-07-08 10:00:00'),
(6, 'Website', N'Đã đóng gói', N'Chuyển khoản', '2026-07-08 10:30:00'),
(7, 'Lazada', N'Đang giao', 'COD', '2026-07-08 07:45:00'),
(8, 'Shopee', N'Đã hoàn thành', 'COD', '2026-07-07 11:15:00'),
(9, 'Tại cửa hàng', N'Đã hoàn thành', N'Tiền mặt', '2026-07-08 11:00:00'),
(10, 'Website', N'Đã hủy', N'Chuyển khoản', '2026-07-08 06:00:00'),
(11, 'TikTok Shop', N'Đang soạn hàng', 'COD', '2026-07-08 11:20:00'),
(12, 'Lazada', N'Chờ xử lý', 'COD', '2026-07-08 12:00:00'),
(13, 'Shopee', N'Đang giao', N'Chuyển khoản', '2026-07-08 08:00:00'),
(14, 'Website', N'Đã đóng gói', 'COD', '2026-07-08 12:15:00'),
(15, 'Tại cửa hàng', N'Đã hoàn thành', N'Thẻ VISA', '2026-07-08 13:00:00'),
(1, 'TikTok Shop', N'Đang giao', 'COD', '2026-07-08 08:15:00'),
(2, 'Shopee', N'Chờ xử lý', 'COD', '2026-07-08 13:30:00'),
(3, 'Website', N'Đang soạn hàng', N'Chuyển khoản', '2026-07-08 14:00:00'),
(4, 'Lazada', N'Đã hoàn thành', N'Chuyển khoản', '2026-07-07 18:00:00'),
(5, 'Shopee', N'Đã đóng gói', 'COD', '2026-07-08 14:15:00');

-- 7. Order_Items
INSERT INTO Order_Items (order_id, product_id, quantity) VALUES
(1, 1, 1),  (2, 4, 1),  (3, 2, 1),  (4, 5, 2),  (5, 7, 1),
(6, 6, 1),  (7, 3, 2),  (8, 8, 1),  (9, 10, 1), (10, 2, 1),
(11, 14, 1), (12, 12, 1), (13, 15, 1), (14, 9, 3),  (15, 6, 1),
(16, 11, 1), (17, 1, 1),  (18, 13, 1), (19, 4, 2),  (20, 18, 1);

-- 8. Shipments
INSERT INTO Shipments (order_id, driver_id, district_area, cod_amount, delivery_status) VALUES
(1, 1, N'Quận 1', 6500000.00, N'Chờ lấy hàng'),
(2, 2, N'Quận 3', 0.00, N'Đang lấy hàng'), 
(3, 2, N'Quận Tân Bình', 25000000.00, N'Đang giao'),
(4, 3, N'Quận Bình Tân', 0.00, N'Giao thành công'),
(5, 5, N'Quận 5', 5900000.00, N'Chờ lấy hàng'),
(6, 6, N'Quận Bình Thạnh', 0.00, N'Chờ lấy hàng'),
(7, 7, N'Quận 1', 7600000.00, N'Đang giao'),
(8, 3, N'Quận 5', 850000.00, N'Giao thành công'),
(9, 1, N'Quận 1', 0.00, N'Giao thành công'),
(10, 4, N'Quận 5', 0.00, N'Chờ hoàn hàng'),
(11, 9, N'Quận Tân Bình', 1250000.00, N'Đang lấy hàng'),
(12, 10, N'Quận Phú Nhuận', 6800000.00, N'Chờ lấy hàng'),
(13, 2, N'TP. Thủ Đức', 0.00, N'Đang giao'),
(14, 5, N'Quận 1', 1470000.00, N'Chờ lấy hàng'),
(15, 7, N'Quận 5', 0.00, N'Giao thành công'),
(16, 9, N'Quận 1', 1190000.00, N'Đang giao chặng đầu'),
(17, 1, N'Quận 3', 6500000.00, N'Chờ lấy hàng'),
(18, 6, N'Quận Tân Bình', 0.00, N'Đang lấy hàng'),
(19, 3, N'Quận Bình Tân', 0.00, N'Giao thành công'),
(20, 5, N'Quận 5', 750000.00, N'Chờ lấy hàng');
GO