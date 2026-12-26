## XÂY DỰNG CƠ SỞ DỮ LIỆU QUẢN LÝ DI TÍCH LỊCH SỬ VÀ VIẾT CÁC CÂU TRUY VẤN MINH HỌA

![Status](https://img.shields.io/badge/Status-In%20Progress-yellow)
![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=flat&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-0078D4?style=flat&logo=databricks&logoColor=white)
![PowerDesigner](https://img.shields.io/badge/PowerDesigner-Modeling-blue)

## 1. THÔNG TIN ĐỀ TÀI

**Tên đề tài:** Xây dựng cơ sở dữ liệu quản lý di tích lịch sử và viết các câu truy vấn minh họa.

**Sinh viên thực hiện:** Lâm Minh Khang

**Mã số sinh viên:** 110124086

**Lớp:** DA24TTC

**Giảng viên hướng dẫn:** Th.S Võ Thành C 

## 2. GIỚI THIỆU ĐỒ ÁN

**Mô tả ngắn:** Đề tài xây dựng cơ sở dữ liệu quản lý di tích lịch sử nhằm hỗ trợ lưu trữ, cập nhật, tra cứu và thống kê thông tin liên quan đến các di tích.
Cơ sở dữ liệu quản lý các thông tin về cấp xếp hạng, loại hình di tích, nhân viên phụ trách, cổ vật, các đợt trùng tu, sự kiện lịch sử và khách tham quan.
Hệ thống được thiết kế theo mô hình cơ sở dữ liệu quan hệ, sử dụng khóa chính (Primary Key) và khóa ngoại (Foreign Key) để liên kết các bảng, đảm bảo tính toàn vẹn và nhất quán dữ liệu.

**Các nội dung chính**

+ Quản lý thông tin di tích lịch sử.

+ Quản lý cấp xếp hạng di tích.

+ Quản lý loại hình di tích.

+ Quản lý nhân viên phụ trách di tích.

+ Quản lý cổ vật gắn với từng di tích.

+ Theo dõi các đợt trùng tu và kinh phí.

Lưu trữ các sự kiện lịch sử.

Quản lý thông tin khách tham quan.

Thực hiện các câu truy vấn tìm kiếm, lọc và thống kê dữ liệu.

## 3. THIẾT KẾ CƠ SỞ DỮ LIỆU

**Công cụ sử dụng**

+ PowerDesigner: Thiết kế mô hình dữ liệu vật lý (PDM).

+ Microsoft SQL Server: Hệ quản trị cơ sở dữ liệu.

+ SQL Server Management Studio (SSMS): Tạo cơ sở dữ liệu, thực thi câu lệnh SQL và kiểm tra kết quả truy vấn.

+ T-SQL: Ngôn ngữ sử dụng để tạo bảng, khai báo khóa và truy vấn dữ liệu.

- **Cấu trúc cơ sở dữ liệu**: Cơ sở dữ liệu gồm 8 bảng chính:

STT	Tên bảng	Chức năng

1	CAPXEPHANG	Quản lý cấp xếp hạng di tích

2	LOAIHINHDITICH	Quản lý loại hình di tích

3	DITICH	Lưu thông tin di tích

4	NHANVIEN	Quản lý nhân viên

5	COVAT	Quản lý cổ vật

6	DOTTRUNGTU	Quản lý các đợt trùng tu

7	SUKIENLICHSU	Quản lý sự kiện lịch sử

8	KHACHTHAMQUAN	Quản lý khách tham quan

**Các mối quan hệ**: 

+ Cơ sở dữ liệu sử dụng 7 mối quan hệ chính:

CAPXEPHANG – DITICH.

LOAIHINHDITICH – DITICH.

NHANVIEN – DITICH.

DITICH – COVAT.

DITICH – DOTTRUNGTU.

DITICH – SUKIENLICHSU.

DITICH – KHACHTHAMQUAN.

+ Các mối quan hệ được thiết lập thông qua khóa ngoại nhằm đảm bảo tính toàn vẹn tham chiếu giữa các bảng.

## 4. CÁC CÂU TRUY VẤN SQL MINH HỌA

- Bộ câu truy vấn được xây dựng nhằm minh họa các thao tác quản lý và khai thác dữ liệu.

- Các nội dung truy vấn

**a. Truy vấn cơ bản**

SELECT hiển thị dữ liệu từ bảng.

WHERE lọc dữ liệu theo điều kiện.

ORDER BY sắp xếp kết quả.

**b. Truy vấn kết hợp**

INNER JOIN kết hợp dữ liệu từ nhiều bảng.

LEFT JOIN lấy dữ liệu kể cả khi bảng liên quan chưa có bản ghi.

**c. Truy vấn thống kê**

COUNT() đếm số lượng.

SUM() tính tổng kinh phí.

GROUP BY nhóm dữ liệu.

HAVING lọc kết quả thống kê.

**d. Thao tác dữ liệu**

INSERT thêm dữ liệu.

UPDATE cập nhật dữ liệu.

DELETE xóa dữ liệu.

**e. Tối ưu truy vấn**

Tạo chỉ mục INDEX.

Sử dụng SET STATISTICS IO và SET STATISTICS TIME để theo dõi hoạt động truy vấn.

## 5. CẤU TRÚC THƯ MỤC DỰ ÁN

QuanLyDiTichLichSu/

│

├── src/

│   └── database/

│          ├── QLDTLS.cdm

│          ├── QLDTLS.ldm

│          ├── QLDTLS.pdm

│          └── quanlydtls.sql

│

├── thesis/

│   └── doc/

│         ├── 110124086_LamMinhKhang_DecuongCSN.docx

│         ├── 110124086-LamMinhKhang-Baibaocaotiendo(Tuần 1).docx

│         ├── 110124086-LamMinhKhang-Baibaocaotiendo(Tuần 2).docx

│         ├──  110124086-LamMinhKhang-Baibaocaotiendo(Tuần 3).docx

│         ├──  Bài báo cáo Đồ án CSN.docx
 
│         └── Xây dựng CSDL quản lý di tích lịch sử.pptx

│

├── images/

│     ├── Sơ đồ ERD.png

│     ├── Sơ đồ PDM.png

│     ├── Sơ đồ LDM.png

│     ├── Danh sách các bảng trong cơ sở dữ liệu.png

│     ├── Đợt trùng tu và nội dung của di tích.png

│     ├── Lược đồ CSDL.png

│     ├── Năm công nhận từ năm 1990 trở lên.png

│     ├── Poster đồ án cơ sở ngành.png

│     ├── Tổng kinh phí trùng tu theo từng di tích.png

│     ├── Thống kê số lượng cổ vật và khách tham quan.png

│     ├── Thống kê số lượng di tích theo loại hình.png

│     └── Truy vấn tìm kiếm di tích theo tên hoặc địa chỉ.png
│
└── README.md

## 6. HƯỚNG DẪN CÀI ĐẶT

**Yêu cầu**

+ Microsoft SQL Server.

+ SQL Server Management Studio (SSMS).

+ PowerDesigner (nếu cần mở và chỉnh sửa mô hình PDM).

**Các bước thực hiện**

+ Bước 1: Clone repository

git clone <repo-url>
  
cd QuanLyDiTichLichSu

+ Bước 2: Mở SQL Server Management Studio

Kết nối đến SQL Server và mở cửa sổ New Query.

+ Bước 3: Mở tập tin SQL

Mở file quanlydtls.sql bằng SSMS.

+ Bước 4: Tạo cơ sở dữ liệu và các bảng

Thực hiện các câu lệnh tạo cơ sở dữ liệu, tạo bảng và khai báo khóa chính, khóa ngoại theo tập lệnh SQL.

+ Bước 5: Nhập dữ liệu mẫu

Thực hiện các câu lệnh INSERT để thêm dữ liệu minh họa.

+ Bước 6: Chạy các câu truy vấn

Thực hiện các câu lệnh SELECT, JOIN, GROUP BY và các truy vấn minh họa khác để kiểm tra dữ liệu.

**Lưu ý:** Nếu cơ sở dữ liệu và các bảng đã tồn tại, không chạy lại phần CREATE DATABASE hoặc CREATE TABLE. Cần kiểm tra dữ liệu trước khi chạy lại INSERT để tránh trùng lặp.

## 7. KẾT QUẢ ĐẠT ĐƯỢC

+ Xây dựng mô hình dữ liệu vật lý bằng PowerDesigner.

+ Thiết kế cơ sở dữ liệu gồm 8 bảng.

+ Xác định khóa chính, khóa ngoại và các mối quan hệ.

+ Xây dựng tập lệnh SQL tạo bảng và nhập dữ liệu mẫu.

+ Thực hiện các câu truy vấn tìm kiếm, kết hợp và thống kê.

+ Minh họa thao tác thêm, sửa, xóa dữ liệu.

+ Tạo chỉ mục và theo dõi thông tin thực thi truy vấn.

## 8. TÀI LIỆU ĐÍNH KÈM

+ **QLDTLS.cdm**:	Mô hình dữ liệu khái niệm (CDM)

+ **QLDTLS.ldm**:	Mô hình dữ liệu logic (LDM)

+ **QLDTLS.pdm**:	Mô hình cơ sở dữ liệu vật lý (PDM)

+ **quanlydtls.sql**:	Mã SQL tạo bảng, nhập dữ liệu và truy vấn

+ **Bài báo cáo đồ án CSN.docx**:	Báo cáo đề tài

+ **Xây dựng CSDL quản lý di tích lịch sử.pptx**:	Bài trình chiếu báo cáo đề tài

+ **Sơ đồ ERD.png**:	Hình ảnh sơ đồ thực thể liên kết

+ **Sơ đồ PDM.png**:	Hình ảnh mô hình dữ liệu vật lý

+ **Sơ đồ LDM.png**:	Hình ảnh mô hình dữ liệu logic

+ **Danh sách các bảng trong cơ sở dữ liệu.png**:	Hình ảnh danh sách các bảng

+ **Đợt trùng tu và nội dung của di tích.png**: 	Kết quả truy vấn đợt trùng tu

+ **Lược đồ CSDL.png**:	Hình ảnh lược đồ cơ sở dữ liệu

+ **Năm công nhận từ năm 1990 trở lên.png**:	Kết quả truy vấn năm công nhận di tích

+ **Poster đồ án cơ sở ngành.png**:	Poster giới thiệu đề tài

+ **Tổng kinh phí trùng tu theo từng di tích.png**: 	Kết quả truy vấn tổng kinh phí trùng tu

+ **Thống kê số lượng cổ vật và khách tham quan.png**:	Kết quả thống kê cổ vật và khách tham quan

+ **Thống kê số lượng di tích theo loại hình.png**:	Kết quả thống kê di tích theo loại hình

+ **Truy vấn tìm kiếm di tích theo tên hoặc địa chỉ.png**: 	Kết quả truy vấn tìm kiếm di tích

## 9. KẾT LUẬN

+ Đề tài đã xây dựng cơ sở dữ liệu quản lý di tích lịch sử với các bảng dữ liệu có mối quan hệ chặt chẽ. Thông qua việc sử dụng SQL Server và PowerDesigner, đề tài minh họa được quá trình thiết kế cơ sở dữ liệu, xây dựng bảng, khai báo khóa và thực hiện các câu truy vấn phục vụ quản lý, tra cứu và thống kê thông tin di tích lịch sử.

+ Đây là nền tảng để tiếp tục phát triển hệ thống quản lý di tích lịch sử trong tương lai.
