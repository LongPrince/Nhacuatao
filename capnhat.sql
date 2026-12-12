-- BẮT ĐẦU KHỐI LỆNH --

-- 1. Khai báo biến để chứa mã hóa đơn mới
DECLARE @mahd_moi INT;

-- 2. Tạo hóa đơn cho Khách hàng 4 (Trạng thái 0: Chưa thanh toán)
INSERT INTO hoadon (makh, ngaylap, tongtien, trangthai) 
VALUES (4, GETDATE(), 0, 0);

-- 3. Lấy ngay mã hóa đơn vừa được sinh ra gán vào biến
SET @mahd_moi = SCOPE_IDENTITY();

-- 4. Thêm gói số 2 vào hóa đơn đó
-- (Lưu ý: Không nhập tiền, Trigger sẽ tự động điền giá dựa trên Gói 2)
INSERT INTO chitiethoadon (mahd, magoi) 
VALUES (@mahd_moi, 2);

-- 5. Xem kết quả kiểm tra
SELECT 'HOA DON VUA TAO' as Bang, * FROM hoadon WHERE mahd = @mahd_moi;
SELECT 'CHI TIET HOA DON' as Bang, * FROM chitiethoadon WHERE mahd = @mahd_moi;

-- KẾT THÚC KHỐI LỆNH --


-- Lấy lại mã hóa đơn của ông khách số 4 vừa tạo ở trên (Ví dụ là hóa đơn số 15)
-- Thay số 15 bằng số thực tế bạn vừa thấy ở Bước 1 nhé
DECLARE @mahd_can_thanh_toan INT = (SELECT TOP 1 mahd FROM hoadon WHERE makh = 4 AND trangthai = 0 ORDER BY mahd DESC);

-- Cập nhật trạng thái sang 1 (Đã thanh toán)
UPDATE hoadon 
SET trangthai = 1 
WHERE mahd = @mahd_can_thanh_toan;

-- --- KIỂM TRA KẾT QUẢ CUỐI CÙNG ---
-- Xem ngày hết hạn VIP của khách hàng 4 đã thay đổi chưa?
SELECT hoten, ngay_het_han_vip 
FROM khachhang 
WHERE makh = 4;

--1 HÀM  để cho tk vip
CREATE PROCEDURE Proc_GetLinkNhac
    @manhac INT,
    @makh INT = NULL -- Cho phép NULL nếu khách chưa đăng nhập
AS
BEGIN
    -- Biến kiểm tra xem có phải VIP không
    DECLARE @isVip BIT = 0;

    -- Kiểm tra: Nếu có mã khách và ngày hết hạn > hôm nay thì là VIP
    IF @makh IS NOT NULL AND EXISTS (
        SELECT 1 FROM khachhang 
        WHERE makh = @makh AND ngay_het_han_vip > GETDATE()
    )
    BEGIN
        SET @isVip = 1;
    END

    -- Truy vấn trả về kết quả
    SELECT 
        n.manhac,
        n.tennhac,
        n.nghesi,
        n.anh,
        -- CỘT QUAN TRỌNG: TỰ ĐỘNG CHỌN LINK
        CASE 
            WHEN @isVip = 1 THEN n.music        -- Nếu là VIP: Lấy link Full
            ELSE ISNULL(n.music_demo, n.music)  -- Nếu thường: Lấy Demo (Nếu ko có demo thì lấy tạm full)
        END AS link_play,
        
        -- Cờ báo hiệu để Java biết có phải demo không (để hiện nút Mua VIP)
        CASE 
            WHEN @isVip = 1 THEN 0 -- Không phải demo (False)
            ELSE 1                 -- Là demo (True)
        END AS is_demo

    FROM nhac n
    WHERE n.manhac = @manhac;
END;



-- 2. Tạo Procedure kiểm tra trạng thái VIP
CREATE PROCEDURE Proc_CheckVipStatus
    @makh BIGINT
AS
BEGIN
    -- Kiểm tra xem khách có đang trong thời hạn VIP không
    -- Trả về: IsVip (0/1), MaGoi (ID gói đang dùng), NgayHetHan
    SELECT 
        CASE 
            WHEN ngay_het_han_vip > GETDATE() THEN 1 
            ELSE 0 
        END AS is_vip,
        
        -- Nếu còn hạn thì trả về magoi, hết hạn thì trả về NULL
        CASE 
            WHEN ngay_het_han_vip > GETDATE() THEN magoi 
            ELSE NULL 
        END AS current_magoi,
        
        ngay_het_han_vip
    FROM khachhang
    WHERE makh = @makh
END
EXEC Proc_CheckVipStatus @makh = 5;
--3. Xóa gói vip
DECLARE @mahd INT;
SELECT TOP 1 @mahd = mahd FROM hoadon WHERE makh = 5  ORDER BY mahd DESC;
DELETE FROM chitiethoadon WHERE mahd = @mahd;
DELETE FROM hoadon WHERE mahd = @mahd;
UPDATE khachhang
SET magoi = NULL, 
    ngay_het_han_vip = NULL
WHERE makh = 5;
--
--4.Quản lý hóa đơn 
SELECT h.mahd, k.makh, k.hoten, h.ngaylap, h.tongtien, h.trangthai,  
                          g.tengoi, g.so_ngay, k.ngay_het_han_vip  
                     FROM hoadon h  
                     JOIN khachhang k ON h.makh = k.makh  
                     JOIN chitiethoadon c ON h.mahd = c.mahd  
                     JOIN goi_vip g ON c.magoi = g.magoi  
                     ORDER BY h.mahd DESC
--5. Hóa đơn
select * from hoadon
select * from chitiethoadon
select * from khachhang
DELETE FROM chitiethoadon WHERE mahd = 21
DELETE FROM hoadon WHERE mahd = 21
delete from khachhang where magoi = 2

Drop  PROCEDURE Proc_MuaGoiVIP

         SELECT * FROM sys.objects 
WHERE type = 'P' AND name = 'Proc_MuaGoiVIP';
DROP PROCEDURE dbo.Proc_MuaGoiVIP;
DROP PROCEDURE IF EXISTS Proc_MuaGoiVIP;

SELECT h.mahd, h.makh, k.hoten, g.tengoi, h.ngaylap, h.tongtien, h.trangthai 
FROM hoadon h 
JOIN khachhang k ON h.makh = k.makh 
JOIN chitiethoadon ct ON h.mahd = ct.mahd 
JOIN goi_vip g ON ct.magoi = g.magoi 
ORDER BY h.ngaylap DESC

--