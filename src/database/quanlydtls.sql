USE master;
GO
IF DB_ID('QuanLyDiTichLichSu') IS NOT NULL
BEGIN
    ALTER DATABASE QuanLyDiTichLichSu SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE QuanLyDiTichLichSu;
END
GO

CREATE DATABASE QuanLyDiTichLichSu;
GO
USE QuanLyDiTichLichSu;
GO

-- 1. TẠO BẢNG (DÙNG NVARCHAR ĐỂ HIỂN THỊ TIẾNG VIỆT CÓ DẤU)
CREATE TABLE CAPXEPHANG (
    MACAP NVARCHAR(50) PRIMARY KEY,
    TENCAP NVARCHAR(255) NOT NULL
);

CREATE TABLE LOAIHINHDITICH (
    MALOAI NVARCHAR(50) PRIMARY KEY,
    TENLOAI NVARCHAR(255) NOT NULL
);

CREATE TABLE NHANVIEN (
    MANV NVARCHAR(50) PRIMARY KEY,
    HOTEN NVARCHAR(255) NOT NULL,
    SODIENTHOAI VARCHAR(15),
    CHUCVU NVARCHAR(255)
);

CREATE TABLE DITICH (
    MADITICH NVARCHAR(50) PRIMARY KEY,
    MACAP NVARCHAR(50) FOREIGN KEY REFERENCES CAPXEPHANG(MACAP),
    MALOAI NVARCHAR(50) FOREIGN KEY REFERENCES LOAIHINHDITICH(MALOAI),
    MANV NVARCHAR(50) FOREIGN KEY REFERENCES NHANVIEN(MANV),
    TENDITICH NVARCHAR(255) NOT NULL,
    DIACHI NVARCHAR(255),
    NAMCONGNHAN DATETIME
);

CREATE TABLE COVAT (
    MAVAT NVARCHAR(50) PRIMARY KEY,
    MADITICH NVARCHAR(50) FOREIGN KEY REFERENCES DITICH(MADITICH),
    TENVAT NVARCHAR(255) NOT NULL,
    NIENDAI NVARCHAR(100), -- Hoặc giữ DATETIME nếu cấu trúc PDM của bạn bắt buộc
    TINHTRANG NVARCHAR(255)
);

CREATE TABLE DOTTRUNGTU (
    MADOT NVARCHAR(50) PRIMARY KEY,
    MADITICH NVARCHAR(50) FOREIGN KEY REFERENCES DITICH(MADITICH),
    THOIGIAN DATETIME,
    KINHPHI DECIMAL(18, 0),
    NOIDUNG NVARCHAR(255)
);

CREATE TABLE KHACHTHAMQUAN (
    MAKHACH NVARCHAR(50) PRIMARY KEY,
    MADITICH NVARCHAR(50) FOREIGN KEY REFERENCES DITICH(MADITICH),
    HOTEN NVARCHAR(255) NOT NULL,
    NGAYSINH DATETIME,
    SODIENTHOAI VARCHAR(15)
);

CREATE TABLE SUKIENLICHSU (
    MASUKIEN NVARCHAR(50) PRIMARY KEY,
    MADITICH NVARCHAR(50) FOREIGN KEY REFERENCES DITICH(MADITICH),
    TENSUKIEN NVARCHAR(255) NOT NULL,
    THOIGIANDIENRA DATETIME,
    MOTA NVARCHAR(255)
);
GO

-- 2. NHẬP DỮ LIỆU THỰC NGHIỆM PHONG PHÚ (CÓ TIỀN TỐ N'...')
INSERT INTO CAPXEPHANG VALUES
(N'CAP01', N'Di tích cấp tỉnh'),
(N'CAP02', N'Di tích cấp quốc gia'),
(N'CAP03', N'Di tích quốc gia đặc biệt');

INSERT INTO LOAIHINHDITICH VALUES
(N'LH01', N'Di tích lịch sử'),
(N'LH02', N'Di tích kiến trúc nghệ thuật'),
(N'LH03', N'Di tích khảo cổ'),
(N'LH04', N'Danh lam thắng cảnh');

INSERT INTO NHANVIEN VALUES
(N'NV01', N'Nguyễn Văn An', '0912345671', N'Trưởng ban quản lý'),
(N'NV02', N'Trần Thị Bích Ngọc', '0912345672', N'Cán bộ bảo tồn'),
(N'NV03', N'Thạch Sa Rươn', '0912345673', N'Thuyết minh viên'),
(N'NV04', N'Lê Hoàng Nam', '0912345674', N'Chuyên viên kiểm kê'),
(N'NV05', N'Phạm Minh Tâm', '0912345675', N'Cán bộ kỹ thuật trùng tu');

INSERT INTO DITICH VALUES
(N'DT01', N'CAP02', N'LH02', N'NV01', N'Chùa Âng', N'Phường 8, TP. Trà Vinh, Vĩnh Long', '1994-07-20'),
(N'DT02', N'CAP02', N'LH04', N'NV03', N'Ao Bà Om', N'Phường 8, TP. Trà Vinh, Vĩnh Long', '1994-07-20'),
(N'DT03', N'CAP02', N'LH01', N'NV02', N'Đền thờ Chủ tịch Hồ Chí Minh', N'Xã Long Đức, TP. Trà Vinh, Vĩnh Long', '1989-09-05'),
(N'DT04', N'CAP02', N'LH02', N'NV03', N'Chùa Hang (Kompong Chrây)', N'Thị trấn Châu Thành, Huyện Châu Thành, Vĩnh Long', '1994-07-20'),
(N'DT05', N'CAP01', N'LH02', N'NV04', N'Chùa Vàm Ray', N'Xã Hàm Tân, Huyện Trà Cú, Vĩnh Long', '2008-11-15'),
(N'DT06', N'CAP02', N'LH01', N'NV01', N'Văn Thánh Miếu Vĩnh Long', N'Phường 4, TP. Vĩnh Long, Vĩnh Long', '1991-03-25'),
(N'DT07', N'CAP02', N'LH03', N'NV04', N'Khu di tích khảo cổ Lưu Cừ II', N'Xã Lưu Nghiệp Anh, Huyện Trà Cú, Vĩnh Long', '2001-12-28'),
(N'DT08', N'CAP01', N'LH01', N'NV02', N'Chùa Cò (Nodol)', N'Xã Đại An, Huyện Trà Cú, Vĩnh Long', '2012-06-10');

-- (Lưu ý: Nếu cột NIENDAI trong bảng COVAT của bạn đang là DATETIME, đổi thành ngày cụ thể như '1850-01-01')
INSERT INTO COVAT VALUES
(N'CV01', N'DT01', N'Tượng Phật Thích Ca cổ bằng gỗ', '1842-01-01', N'Tốt'),
(N'CV02', N'DT01', N'Bộ kinh lá buông cổ chữ Khmer', '1890-05-12', N'Cần bảo quản đặc biệt'),
(N'CV03', N'DT03', N'Mô hình nhà sàn Bác Hồ', '1970-05-19', N'Tốt'),
(N'CV04', N'DT04', N'Tác phẩm điêu khắc rễ cây tự nhiên', '1985-08-20', N'Tốt'),
(N'CV05', N'DT06', N'Bia đá Văn Thánh Miếu', '1866-03-10', N'Khá tốt'),
(N'CV06', N'DT07', N'Bình gốm cổ văn hóa Óc Eo', '1986-04-15', N'Đang trưng bày');

INSERT INTO DOTTRUNGTU VALUES
(N'TT01', N'DT01', '2018-04-10', 2500000000, N'Tu bổ chánh điện và cổng chùa'),
(N'TT02', N'DT02', '2020-09-15', 1800000000, N'Gia cố bờ kè và trồng bổ sung cây sao, dầu'),
(N'TT03', N'DT03', '2021-05-01', 3200000000, N'Nâng cấp nhà trưng bày và khuôn viên'),
(N'TT04', N'DT06', '2019-11-20', 1200000000, N'Trùng tu mái ngói âm dương và tường rào'),
(N'TT05', N'DT04', '2022-02-14', 850000000, N'Sơn sửa khu giảng đường và xưởng điêu khắc');

INSERT INTO KHACHTHAMQUAN VALUES
(N'KH01', N'DT01', N'Lâm Minh Khang', '2006-05-15', '0987654321'),
(N'KH02', N'DT01', N'Nguyễn Hoàng Phúc', '2005-08-22', '0987654322'),
(N'KH03', N'DT02', N'Trần Thị Thu Thảo', '2004-11-02', '0987654323'),
(N'KH04', N'DT03', N'Lê Quốc Bảo', '2000-01-19', '0987654324'),
(N'KH05', N'DT06', N'Võ Ngọc Hân', '2003-07-30', '0987654325'),
(N'KH06', N'DT01', N'Đặng Minh Quân', '1999-12-05', '0987654326'),
(N'KH07', N'DT04', N'Sơn Thị Mỹ Duyên', '2006-03-18', '0987654327');

INSERT INTO SUKIENLICHSU VALUES
(N'SK01', N'DT02', N'Lễ hội Ok Om Bok', '2025-11-05', N'Lễ hội cúng trăng truyền thống của đồng bào Khmer'),
(N'SK02', N'DT03', N'Lễ giỗ Chủ tịch Hồ Chí Minh', '2025-09-02', N'Lễ dâng hương tưởng niệm hàng năm'),
(N'SK03', N'DT01', N'Lễ Chol Chnam Thmay', '2026-04-14', N'Lễ mừng năm mới cổ truyền tại Chùa Âng'),
(N'SK04', N'DT06', N'Lễ tế Xuân Thu nhị kỳ', '2026-03-12', N'Lễ hội truyền thống tôn vinh đạo học'),
(N'SK05', N'DT08', N'Lễ Kathina dâng y cà sa', '2025-10-20', N'Nghi lễ Phật giáo Nam tông Khmer');
GO

-- 3.1 Thêm dữ liệu (Dùng mã DT09 để không trùng với DT01..DT08 đã có)
INSERT INTO DITICH (MADITICH, MACAP, MALOAI, MANV, TENDITICH, DIACHI, NAMCONGNHAN)
VALUES (N'DT09', N'CAP01', N'LH02', N'NV02', N'Chùa Kompong Chrây (Hòa Lợi)', N'Huyện Châu Thành, Vĩnh Long', '2015-01-20');

-- Kiểm tra sau khi thêm
SELECT * FROM DITICH WHERE MADITICH = N'DT09';

-- 3.2 Cập nhật dữ liệu
UPDATE DITICH
SET MACAP = N'CAP02', DIACHI = N'Thị trấn Châu Thành, huyện Châu Thành, Vĩnh Long'
WHERE MADITICH = N'DT09';

-- Kiểm tra sau khi sửa
SELECT * FROM DITICH WHERE MADITICH = N'DT09';

-- 3.3 Xóa dữ liệu thử nghiệm DT09
DELETE FROM DITICH
WHERE MADITICH = N'DT09';

-- Kiểm tra sau khi xóa
SELECT * FROM DITICH;
GO

-- 4.1 Truy vấn hiển thị danh sách di tích
SELECT *
FROM DITICH;

-- 4.2 Truy vấn tìm kiếm di tích theo tên hoặc địa chỉ (Chụp lại Hình 5 ở đây)
SELECT dt.MADITICH, dt.TENDITICH, dt.DIACHI, dt.NAMCONGNHAN,
       lh.TENLOAI, cxh.TENCAP, nv.HOTEN AS NHANVIEN_PHUTRACH
FROM DITICH dt
LEFT JOIN LOAIHINHDITICH lh ON dt.MALOAI = lh.MALOAI
LEFT JOIN CAPXEPHANG cxh ON dt.MACAP = cxh.MACAP
LEFT JOIN NHANVIEN nv ON dt.MANV = nv.MANV
WHERE dt.TENDITICH LIKE N'%Chùa%'
   OR dt.DIACHI LIKE N'%Vĩnh Long%';

-- 4.3 Truy vấn lọc di tích cấp quốc gia được công nhận từ năm 1990 trở đi
SELECT MADITICH, TENDITICH, DIACHI, NAMCONGNHAN
FROM DITICH
WHERE MACAP = N'CAP02'
  AND YEAR(NAMCONGNHAN) >= 1990
ORDER BY NAMCONGNHAN ASC;

-- 4.4 Truy vấn các đợt trùng tu có kinh phí từ một tỷ đồng
SELECT tt.MADOT, dt.TENDITICH, tt.THOIGIAN, tt.KINHPHI, tt.NOIDUNG
FROM DOTTRUNGTU tt
JOIN DITICH dt ON tt.MADITICH = dt.MADITICH
WHERE tt.KINHPHI >= 1000000000
ORDER BY tt.KINHPHI DESC;

-- 4.5 Thống kê số lượng di tích theo loại hình (Chụp lại Hình 6 ở đây)
SELECT lh.TENLOAI, COUNT(dt.MADITICH) AS SOLUONG_DITICH
FROM LOAIHINHDITICH lh
LEFT JOIN DITICH dt ON lh.MALOAI = dt.MALOAI
GROUP BY lh.MALOAI, lh.TENLOAI
ORDER BY SOLUONG_DITICH DESC;

-- 4.6 Thống kê tổng kinh phí trùng tu theo từng di tích
SELECT dt.MADITICH, dt.TENDITICH,
       COUNT(tt.MADOT) AS SOLAN_TRUNGTU,
       ISNULL(SUM(tt.KINHPHI), 0) AS TONG_KINHPHI
FROM DITICH dt
LEFT JOIN DOTTRUNGTU tt ON dt.MADITICH = tt.MADITICH
GROUP BY dt.MADITICH, dt.TENDITICH
ORDER BY TONG_KINHPHI DESC;

-- 4.7 Thống kê số lượng cổ vật và khách tham quan của mỗi di tích
SELECT dt.MADITICH, dt.TENDITICH,
       COUNT(DISTINCT cv.MAVAT) AS SO_COVAT,
       COUNT(DISTINCT kh.MAKHACH) AS SO_KHACH
FROM DITICH dt
LEFT JOIN COVAT cv ON dt.MADITICH = cv.MADITICH
LEFT JOIN KHACHTHAMQUAN kh ON dt.MADITICH = kh.MADITICH
GROUP BY dt.MADITICH, dt.TENDITICH
ORDER BY dt.MADITICH;
GO

CREATE NONCLUSTERED INDEX IX_DITICH_MACAP_MALOAI
ON DITICH (MACAP, MALOAI)
INCLUDE (TENDITICH, DIACHI, NAMCONGNHAN);
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

SELECT MADITICH, TENDITICH, DIACHI, NAMCONGNHAN
FROM DITICH
WHERE MACAP = N'CAP02' AND MALOAI = N'LH02';

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO