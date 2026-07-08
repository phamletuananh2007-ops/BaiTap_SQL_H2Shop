USE H2Shop_SCM;
GO

-- Kịch bản 1 (OMS): Lọc đơn hàng trực tuyến chờ xử lý để gom đơn loạt lớn
SELECT 
    o.order_id, 
    o.order_source, 
    c.customer_name, 
    c.phone_number, 
    o.payment_method, 
    o.created_at
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
WHERE o.order_status = N'Chờ xử lý' 
  AND o.order_source IN ('Shopee', 'TikTok Shop');
GO

-- Kịch bản 2 (WMS): Kiểm tra tồn kho khả dụng và định vị tọa độ ô kệ của sản phẩm
SELECT 
    p.product_name, 
    wl.facility_name, 
    wl.zone_area, 
    wl.shelf_row,
    i.stock_on_hand,
    (i.stock_on_hand - i.stock_allocated) AS stock_available
FROM Inventory i
JOIN Products p ON i.product_id = p.product_id
JOIN Warehouse_Locations wl ON i.location_id = wl.location_id
WHERE p.product_name = N'Tai nghe Sony WH-1000XM5' 
  AND wl.facility_name = N'Cửa hàng Quận 1';
GO

-- Kịch bản 3 (TMS): Tổng hợp số lượng đơn hàng theo Quận/Huyện phục vụ gom chuyến tối ưu
SELECT 
    s.district_area AS [Quận / Huyện],
    COUNT(s.shipment_id) AS [Tổng số đơn hàng],
    SUM(s.cod_amount) AS [Tổng tiền COD cần thu (VND)]
FROM Shipments s
WHERE s.delivery_status = N'Đang lấy hàng'
GROUP BY s.district_area
HAVING COUNT(s.shipment_id) > 0;
GO