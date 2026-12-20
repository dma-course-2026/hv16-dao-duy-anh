\# W13 - SQL Basic



\## Môi trường

\- Hệ điều hành: Windows <ghi 10 hoặc 11>

\- PostgreSQL: 19.0 (chạy `SELECT version();` để xác nhận)

\- Công cụ: DBeaver CE, database `dma\_course`, user `dma`



\## Core A

| Dữ liệu | Loại | Lý do |

|---|---|---|

| Bảng sản phẩm | Có cấu trúc | Cột, kiểu dữ liệu và quy tắc cố định |

| JSON sự kiện website | Bán cấu trúc | Có khóa/giá trị nhưng các bản ghi có thể khác trường |

| Ảnh hóa đơn | Phi cấu trúc | Là điểm ảnh, không có cột/trường sẵn |

| Ghi âm cuộc gọi | Phi cấu trúc | Là tín hiệu âm thanh, chưa có cấu trúc |



\- \*\*AI/OCR\*\*: hỗ trợ đọc chữ và số từ ảnh để chuyển thành dạng bảng. Cần kiểm tra vì OCR có thể đọc sai (nhầm 0/O, sai dấu phẩy); lưu sai thì mọi kết quả SQL sau đó cũng sai.

\- \*\*Công cụ\*\*: DBeaver là giao diện viết và chạy lệnh; JDBC driver là cầu nối DBeaver với PostgreSQL; PostgreSQL là hệ quản trị lưu và xử lý dữ liệu; SQL là ngôn ngữ ra lệnh. `dma\_course` là database, `dma` là user dùng để kết nối.

\- \*\*CRUD\*\*: Create → INSERT, Read → SELECT, Update → UPDATE, Delete → DELETE. Chữ C là thêm dòng dữ liệu; CREATE TABLE là DDL tạo cấu trúc bảng.



\## Thứ tự chạy

01-setup.sql → 02-practice.sql → 03-constraint-tests.sql (chạy riêng từng câu).



\## Kết quả kiểm tra

\- Sau 01: bảng 9 cột, 8 dòng; `created\_on` và `is\_active` lấy giá trị mặc định.

\- Q1-Q6 chạy trên 8 dòng ban đầu. Q2: 3 dòng, Q3: 3 dòng, Q4: 5 dòng, Q6: 4 dòng.

\- Sau M1-M3 và Core F: 9 cột, 7 dòng (mã 1-7); mã 1 giá 120000, tồn 7; mã 2 `is\_active` = FALSE.

\- Ảnh: `images/01-initial-data.jpg`, `images/02-final-data.jpg`, `images/03-constraint-error.jpg`.



\## T1-T4 (lỗi thực tế, đều bị từ chối, vẫn còn 7 dòng)

\- T1 (khóa chính): duplicate key ... "hw13\_products\_pkey", Key (product\_id)=(1) already exists.

\- T2 (UNIQUE): duplicate key ... "hw13\_products\_product\_code\_key", Key (product\_code)=(P001) already exists.

\- T3 (NOT NULL): null value in column "product\_name" ... violates not-null constraint.

\- T4 (CHECK): new row ... violates check constraint "hw13\_products\_unit\_price\_check".



\## Khai báo AI

Dùng AI hỗ trợ <ví dụ: gợi ý cấu trúc câu lệnh SQL, tạo bản nháp README và hướng dẫn lệnh Git>; đã tự chạy và kiểm tra kết quả trên DBeaver.

