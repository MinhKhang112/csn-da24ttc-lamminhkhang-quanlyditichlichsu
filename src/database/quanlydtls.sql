/*==============================================================*/
/* TUAN 3: CAI DAT CSDL, NHAP DU LIEU MAU, TRUY VAN & TOI UU     */
/* De tai: Quan ly di tich lich su                                */
/*==============================================================*/

IF DB_ID('QuanLyDiTichLichSu') IS NULL
    CREATE DATABASE QuanLyDiTichLichSu;
GO

USE QuanLyDiTichLichSu;
GO

/*--------------------------------------------------------------*/
/* 1. TAO CAC BANG VA RANG BUOC KHOA NGOAI                       */
/*--------------------------------------------------------------*/
create table CAPXEPHANG (
   MACAP                varchar(255)                 not null,
   TENCAP               varchar(255)                 null,
   constraint PK_CAPXEPHANG primary key nonclustered (MACAP)
)
go

create table LOAIHINHDITICH (
   MALOAI               varchar(255)                 not null,
   TENLOAI              varchar(255)                 null,
   constraint PK_LOAIHINHDITICH primary key nonclustered (MALOAI)
)
go

create table NHANVIEN (
   MANV                 varchar(255)                 not null,
   HOTEN                varchar(255)                 null,
   SODIENTHOAI          numeric                      null,
   CHUCVU               varchar(255)                 null,
   constraint PK_NHANVIEN primary key nonclustered (MANV)
)
go

create table DITICH (
   MADITICH             varchar(255)                 not null,
   MACAP                varchar(255)                 null,
   MALOAI               varchar(255)                 null,
   MANV                 varchar(255)                 null,
   TENDITICH            varchar(255)                 null,
   DIACHI               varchar(255)                 null,
   NAMCONGNHAN          datetime                     null,
   constraint PK_DITICH primary key nonclustered (MADITICH)
)
go

create table COVAT (
   MAVAT                varchar(255)                 not null,
   MADITICH             varchar(255)                 not null,
   TENVAT               varchar(255)                 null,
   NIENDAI              datetime                     null,
   TINHTRANG            varchar(255)                 null,
   constraint PK_COVAT primary key nonclustered (MAVAT)
)
go

create table DOTTRUNGTU (
   MADOT                varchar(255)                 not null,
   MADITICH             varchar(255)                 not null,
   THOIGIAN             datetime                     null,
   KINHPHI              decimal                      null,
   NOIDUNG              varchar(255)                 null,
   constraint PK_DOTTRUNGTU primary key nonclustered (MADOT)
)
go

create table KHACHTHAMQUAN (
   MAKHACH              varchar(255)                 not null,
   MADITICH             varchar(255)                 not null,
   HOTEN                varchar(255)                 null,
   NGAYSINH             datetime                     null,
   SODIENTHOAI          numeric                      null,
   constraint PK_KHACHTHAMQUAN primary key nonclustered (MAKHACH)
)
go

create table SUKIENLICHSU (
   MASUKIEN             varchar(255)                 not null,
   MADITICH             varchar(255)                 not null,
   TENSUKIEN            varchar(255)                 null,
   THOIGIANDIENRA       datetime                     null,
   MOTA                 varchar(255)                 null,
   constraint PK_SUKIENLICHSU primary key nonclustered (MASUKIEN)
)
go

alter table COVAT
   add constraint FK_COVAT_LUU_GIU_C_DITICH foreign key (MADITICH)
      references DITICH (MADITICH)
go

alter table DITICH
   add constraint FK_DITICH_CO_CAP_XE_CAPXEPHA foreign key (MACAP)
      references CAPXEPHANG (MACAP)
go

alter table DITICH
   add constraint FK_DITICH_NHAN_VIEN_NHANVIEN foreign key (MANV)
      references NHANVIEN (MANV)
go

alter table DITICH
   add constraint FK_DITICH_THUOC_LOA_LOAIHINH foreign key (MALOAI)
      references LOAIHINHDITICH (MALOAI)
go

alter table DOTTRUNGTU
   add constraint FK_DOTTRUNG_TRAI_QUA__DITICH foreign key (MADITICH)
      references DITICH (MADITICH)
go

alter table KHACHTHAMQUAN
   add constraint FK_KHACHTHA_CO_LUOT_T_DITICH foreign key (MADITICH)
      references DITICH (MADITICH)
go

alter table SUKIENLICHSU
   add constraint FK_SUKIENLI_DIEN_RA_S_DITICH foreign key (MADITICH)
      references DITICH (MADITICH)
go

/*--------------------------------------------------------------*/
/* 2. NHAP DU LIEU MAU                                          */
/*--------------------------------------------------------------*/
INSERT INTO CAPXEPHANG (MACAP, TENCAP) VALUES
('CAP01', N'Di tích cấp tỉnh'),
('CAP02', N'Di tích cấp quốc gia'),
('CAP03', N'Di tích quốc gia đặc biệt');

INSERT INTO LOAIHINHDITICH (MALOAI, TENLOAI) VALUES
('LH01', N'Di tích lịch sử'),
('LH02', N'Di tích kiến trúc nghệ thuật'),
('LH03', N'Di tích khảo cổ'),
('LH04', N'Danh lam thắng cảnh');

INSERT INTO NHANVIEN (MANV, HOTEN, SODIENTHOAI, CHUCVU) VALUES
('NV01', N'Nguyễn Văn An', 912345678, N'Cán bộ quản lý di tích'),
('NV02', N'Trần Thị Bình', 987654321, N'Thuyết minh viên'),
('NV03', N'Lê Hoàng Minh', 909112233, N'Cán bộ bảo tồn cổ vật');

INSERT INTO DITICH (MADITICH, MACAP, MALOAI, MANV, TENDITICH, DIACHI, NAMCONGNHAN) VALUES
('DT01', 'CAP02', 'LH02', 'NV01', N'Chùa Âng', N'Phường 8, TP. Trà Vinh, Vĩnh Long', '1994-07-20'),
('DT02', 'CAP02', 'LH04', 'NV02', N'Ao Bà Om', N'Khóm 4, Phường 8, TP. Trà Vinh, Vĩnh Long', '1994-07-20'),
('DT03', 'CAP02', 'LH01', 'NV01', N'Đền thờ Chủ tịch Hồ Chí Minh', N'Xã Long Đức, TP. Trà Vinh, Vĩnh Long', '1989-12-06'),
('DT04', 'CAP01', 'LH03', 'NV03', N'Di tích Giồng Cò', N'Huyện Duyên Hải, Vĩnh Long', '2012-05-15');

INSERT INTO COVAT (MAVAT, MADITICH, TENVAT, NIENDAI, TINHTRANG) VALUES
('CV01', 'DT01', N'Tượng Phật Thích Ca gỗ sơn son thếp vàng', '1750-01-01', N'Tốt'),
('CV02', 'DT01', N'Chuông đồng cổ tự', '1850-06-10', N'Tốt'),
('CV03', 'DT03', N'Bia đá ghi công', '1975-04-30', N'Tốt'),
('CV04', 'DT04', N'Rìu đá cổ', '1900-01-01', N'Cần bảo quản');

INSERT INTO DOTTRUNGTU (MADOT, MADITICH, THOIGIAN, KINHPHI, NOIDUNG) VALUES
('TT01', 'DT01', '2023-03-15', 1850000000, N'Tu bổ chánh điện và cổng chùa'),
('TT02', 'DT02', '2022-06-01', 2400000000, N'Nạo vét và kè bảo vệ bờ ao'),
('TT03', 'DT03', '2025-09-10', 950000000, N'Sửa chữa mái ngói và khuôn viên');

INSERT INTO KHACHTHAMQUAN (MAKHACH, MADITICH, HOTEN, NGAYSINH, SODIENTHOAI) VALUES
('KH01', 'DT01', N'Phạm Minh Tuấn', '2001-04-12', 934567890),
('KH02', 'DT02', N'Đỗ Thanh Hoa', '1999-11-25', 978111222),
('KH03', 'DT01', N'Võ Quốc Huy', '2003-08-19', 945667788),
('KH04', 'DT03', N'Ngô Thị Lan', '1995-02-03', 918223344);

INSERT INTO SUKIENLICHSU (MASUKIEN, MADITICH, TENSUKIEN, THOIGIANDIENRA, MOTA) VALUES
('SK01', 'DT02', N'Lễ hội Ok Om Bok', '2025-11-05', N'Lễ hội truyền thống tạ ơn mặt trăng của đồng bào Khmer'),
('SK02', 'DT03', N'Lễ dâng hương kỷ niệm ngày sinh Bác Hồ', '2026-05-19', N'Hoạt động tưởng niệm và giáo dục truyền thống lịch sử'),
('SK03', 'DT04', N'Đợt khảo sát di chỉ khảo cổ', '2024-10-12', N'Khảo sát và ghi nhận hiện vật khảo cổ tại địa phương');
GO

/*--------------------------------------------------------------*/
/* 3A. THEM, SUA, XOA DU LIEU (CRUD)                            */
/*--------------------------------------------------------------*/
-- Them moi di tich
INSERT INTO DITICH (MADITICH, MACAP, MALOAI, MANV, TENDITICH, DIACHI, NAMCONGNHAN)
VALUES ('DT05', 'CAP01', 'LH02', 'NV02', N'Chùa Kompong Chrây', N'Huyện Cầu Kè, Vĩnh Long', '2015-01-20');

-- Sua thong tin di tich
UPDATE DITICH
SET MACAP = 'CAP02',
    DIACHI = N'Thị trấn Cầu Kè, huyện Cầu Kè, Vĩnh Long'
WHERE MADITICH = 'DT05';

-- Xoa ban ghi thu nghiem
DELETE FROM DITICH
WHERE MADITICH = 'DT05';

/*--------------------------------------------------------------*/
/* 3B. TIM KIEM VA LOC DU LIEU                                  */
/*--------------------------------------------------------------*/
-- Tim kiem di tich theo ten hoac dia chi
SELECT dt.MADITICH, dt.TENDITICH, dt.DIACHI, dt.NAMCONGNHAN,
       lh.TENLOAI, cxh.TENCAP, nv.HOTEN AS NHANVIEN_PHUTRACH
FROM DITICH dt
LEFT JOIN LOAIHINHDITICH lh ON dt.MALOAI = lh.MALOAI
LEFT JOIN CAPXEPHANG cxh ON dt.MACAP = cxh.MACAP
LEFT JOIN NHANVIEN nv ON dt.MANV = nv.MANV
WHERE dt.TENDITICH LIKE N'%Chùa%' OR dt.DIACHI LIKE N'%Vĩnh Long%';

-- Loc di tich cap quoc gia cong nhan tu nam 1990 tro len
SELECT MADITICH, TENDITICH, DIACHI, NAMCONGNHAN
FROM DITICH
WHERE MACAP = 'CAP02' AND YEAR(NAMCONGNHAN) >= 1990
ORDER BY NAMCONGNHAN ASC;

-- Loc dot trung tu co kinh phi >= 1 ty dong
SELECT tt.MADOT, dt.TENDITICH, tt.THOIGIAN, tt.KINHPHI, tt.NOIDUNG
FROM DOTTRUNGTU tt
JOIN DITICH dt ON tt.MADITICH = dt.MADITICH
WHERE tt.KINHPHI >= 1000000000
ORDER BY tt.KINHPHI DESC;

/*--------------------------------------------------------------*/
/* 3C. THONG KE DU LIEU                                         */
/*--------------------------------------------------------------*/
-- Thong ke so luong di tich theo loai hinh
SELECT lh.TENLOAI, COUNT(dt.MADITICH) AS SOLUONG_DITICH
FROM LOAIHINHDITICH lh
LEFT JOIN DITICH dt ON lh.MALOAI = dt.MALOAI
GROUP BY lh.MALOAI, lh.TENLOAI
ORDER BY SOLUONG_DITICH DESC;

-- Thong ke tong kinh phi trung tu theo tung di tich
SELECT dt.MADITICH, dt.TENDITICH,
       COUNT(tt.MADOT) AS SOLAN_TRUNGTU,
       ISNULL(SUM(tt.KINHPHI), 0) AS TONG_KINHPHI
FROM DITICH dt
LEFT JOIN DOTTRUNGTU tt ON dt.MADITICH = tt.MADITICH
GROUP BY dt.MADITICH, dt.TENDITICH
ORDER BY TONG_KINHPHI DESC;

-- Thong ke so luong co vat va khach tham quan theo tung di tich
SELECT dt.MADITICH, dt.TENDITICH,
       COUNT(DISTINCT cv.MAVAT) AS SO_COVAT,
       COUNT(DISTINCT kh.MAKHACH) AS SO_KHACH
FROM DITICH dt
LEFT JOIN COVAT cv ON dt.MADITICH = cv.MADITICH
LEFT JOIN KHACHTHAMQUAN kh ON dt.MADITICH = kh.MADITICH
GROUP BY dt.MADITICH, dt.TENDITICH
ORDER BY dt.MADITICH;

/*--------------------------------------------------------------*/
/* 4. KIEM TRA VA TOI UU CAU TRUY VAN                            */
/*--------------------------------------------------------------*/
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

SELECT dt.MADITICH, dt.TENDITICH, lh.TENLOAI, cxh.TENCAP
FROM DITICH dt
INNER JOIN LOAIHINHDITICH lh ON dt.MALOAI = lh.MALOAI
INNER JOIN CAPXEPHANG cxh ON dt.MACAP = cxh.MACAP
WHERE dt.MACAP = 'CAP02' AND dt.MALOAI = 'LH02';

CREATE NONCLUSTERED INDEX IX_DITICH_MACAP_MALOAI
ON DITICH (MACAP, MALOAI)
INCLUDE (TENDITICH, DIACHI, NAMCONGNHAN);

CREATE NONCLUSTERED INDEX IX_DITICH_TENDITICH
ON DITICH (TENDITICH);

CREATE NONCLUSTERED INDEX IX_DOTTRUNGTU_MADITICH
ON DOTTRUNGTU (MADITICH)
INCLUDE (KINHPHI, THOIGIAN);

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO