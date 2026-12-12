

-- 1. Thêm Loại nhạc (Chạy trước để có ID cho bảng Nhạc)
INSERT INTO loai (tenloai) VALUES 
(N'Vpop'), 
(N'Vinahouse'), 
(N'US-UK');

-- 2. Thêm Gói VIP (Định nghĩa giá tiền)
INSERT INTO goi_vip (tengoi, so_ngay, gia) VALUES 
(N'Gói VIP 1 Tháng', 30, 59000),
(N'Gói VIP 3 Tháng', 90, 149000),
(N'Gói VIP 1 Năm', 365, 499000);

-- 3. Thêm Admin (Test quyền)
INSERT INTO admin (tendangnhap, matkhau, quyen) VALUES 
('admin_boss', '123456', 'super_admin'), -- Ông chủ
('editor_nam', '123456', 'content_editor'), -- Người đăng nhạc
('ketoan_hoa', '123456', 'accountant'); -- Kế toán

-- 4. Thêm Nhạc (Giả sử Mã loại 1 là Nhạc Trẻ, 2 là Rap...)
-- Lưu ý: Cột music là Link Full, cột music_demo là Link nghe thử
INSERT INTO nhac (tennhac, maloai, anh, music, music_demo, nghesi, thoi_luong) VALUES 
(N'Nơi này có anh', 1, 'images1/vp.noinaycoanh.jpg', 'music1/vp.noinaycoanh.mp3', 'music1/intro.mp3', N'Sơn Tùng M-TP', 305),
(N'Mang Tiền Về Cho Mẹ', 2, 'images1/vh.999doahoahong.jpg', 'music1/vp.xtmc.mp3', 'music1/intro.mp3', N'Khá Bảnh', 240),
(N'Sầu Tím Thiệp Hồng', 3, 'images1/uk.BIRDS OF A FEATHER.jpg', 'music1/uk.Billie Eilish_BIRDS OF A FEATHER.mp3', 'music1/intro.mp3.mp3', N'Billie Eilis', 310);

-- 5. Thêm Khách hàng (Tạo 2 trường hợp để test)
INSERT INTO khachhang (hoten, sdt, email, tendn, mk, ngay_het_han_vip) VALUES 
-- Khách hàng 1: Đã mua VIP (Hạn đến năm 2030 -> Nghe được Full)
(N'Nguyễn Văn Giàu', '0901234567', 'giau@gmail.com', 'user_vip', 'pass123', '2030-12-31'),

-- Khách hàng 2: Dân thường (Hết hạn hoặc NULL -> Chỉ nghe Demo)
(N'Trần Văn Nghèo', '0909876543', 'ngheo@gmail.com', 'user_free', 'pass123', NULL);

-- 6. Thêm Hóa đơn (Giả sử ông 'Nguyễn Văn Giàu' có mã KH là 1 đã mua gói)
INSERT INTO hoadon (makh, ngaylap, tongtien, trangthai) VALUES 
(1, GETDATE(), 59000, 1); -- Trạng thái 1 là Đã thanh toán

INSERT INTO hoadon (makh, ngaylap, tongtien, trangthai) VALUES 
(4, GETDATE(), 59000, 1); -- Trạng thái 1 là Đã thanh toán

-- 7. Thêm Chi tiết hóa đơn (Hóa đơn trên mua Gói 1 tháng - Mã gói 1)
-- Giả sử mã hóa đơn vừa tạo là 1
INSERT INTO chitiethoadon (mahd, magoi, dongia) VALUES 
(1, 1, 59000);

--- Test 
SELECT 
    k.hoten AS Khach_Hang,
    k.ngay_het_han_vip AS Han_VIP,
    n.tennhac AS Bai_Hat,
    CASE 
        -- Nếu ngày hết hạn lớn hơn ngày hiện tại -> Lấy link Full
        WHEN k.ngay_het_han_vip > GETDATE() THEN n.music 
        -- Ngược lại -> Lấy link Demo
        ELSE n.music_demo 
    END AS Link_Nhac_Duoc_Nghe
FROM khachhang k, nhac n
WHERE n.manhac = 2; -- Đang test bài hát số 1

---Trigger
-- Tạo Trigger tên là trg_CapNhatGia_ChiTiet
CREATE TRIGGER trg_CapNhatGia_ChiTiet
ON chitiethoadon
AFTER INSERT
AS
BEGIN
    -- Cập nhật cột dongia trong bảng chitiethoadon
    UPDATE chitiethoadon
    SET dongia = g.gia
    FROM chitiethoadon c
    JOIN Inserted i ON c.macthd = i.macthd  -- Chỉ cập nhật dòng vừa thêm
    JOIN goi_vip g ON i.magoi = g.magoi;    -- Lấy giá từ bảng goi_vip khớp với magoi
END;
---tạo hóa đơn
-- Giả sử đã có hoadon số 1
-- Bạn chỉ cần insert mã hóa đơn và mã gói (Ví dụ gói 2)
INSERT INTO chitiethoadon (makh, magoi) VALUES (4, 2);

-- Kết quả: SQL tự động điền 149000 vào cột dongia cho dòng này

---tong tỉen 
CREATE TRIGGER trg_CapNhatTongTien_HoaDon
ON chitiethoadon
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    -- Cập nhật lại tổng tiền cho hóa đơn liên quan
    UPDATE hoadon
    SET tongtien = (
        SELECT SUM(dongia) 
        FROM chitiethoadon 
        WHERE chitiethoadon.mahd = hoadon.mahd
    )
    WHERE mahd IN (SELECT mahd FROM Inserted UNION SELECT mahd FROM Deleted);
END;

---trigger quản lý 
CREATE TRIGGER trg_KichHoatVIP
ON hoadon
AFTER UPDATE
AS
BEGIN
    -- Chỉ chạy khi trạng thái đổi sang 1 (Đã thanh toán)
    IF UPDATE(trangthai) AND EXISTS (SELECT 1 FROM Inserted WHERE trangthai = 1)
    BEGIN
        DECLARE @makh INT, @so_ngay_them INT;

        -- Lấy mã khách và số ngày của gói VIP họ vừa mua
        SELECT @makh = h.makh, @so_ngay_them = g.so_ngay
        FROM Inserted h
        JOIN chitiethoadon ct ON h.mahd = ct.mahd
        JOIN goi_vip g ON ct.magoi = g.magoi;

        -- Cập nhật ngày hết hạn VIP cho khách hàng
        UPDATE khachhang
        SET ngay_het_han_vip = CASE 
            -- Trường hợp 1: Đang là VIP (Ngày hết hạn > Hôm nay) -> Cộng nối tiếp
            WHEN ngay_het_han_vip > GETDATE() THEN DATEADD(day, @so_ngay_them, ngay_het_han_vip)
            -- Trường hợp 2: Đã hết hạn hoặc chưa từng mua -> Tính từ hôm nay
            ELSE DATEADD(day, @so_ngay_them, GETDATE())
        END
        WHERE makh = @makh;
    END
END;