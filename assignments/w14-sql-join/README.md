# W14 - SQL JOIN

## Chuẩn bị hai bảng
Dùng setup Bài 01 tuần 14 để có `product_categories` (3 dòng) và `dml_products` (5 dòng, có `category_id`) trên database `dma_course`, user `dma`. Nếu hai bảng đã đúng thì chỉ kiểm tra dữ liệu, không chạy lại reset. Sau đó chỉ tạo thêm `stock_receipts`.

## Kết quả chính
- Sau sửa/xóa: `stock_receipts` còn 4 dòng (101-104); mã 102 có quantity 5; mã 105 đã xóa.
- Hai lần nhập gần nhất: 104, 102.
- Q1: 4 dòng, Áo xuất hiện 2 lần (mã 101, 102).
- Q2: 6 dòng; Túi và Mũ có receipt_id NULL.
- Q3: Túi và Mũ.
- Stretch (RIGHT JOIN): 6 dòng, giống Q2.

## Vì sao Áo xuất hiện hai lần trong Q1 mà không phải lỗi trùng dữ liệu
Một dòng của Q1 đại diện cho một lần nhập, không phải một sản phẩm. Áo có hai lần nhập (101 và 102) nên có hai dòng. Dữ liệu không bị nhân bản: bảng `dml_products` vẫn chỉ có một dòng Áo, JOIN chỉ ghép dòng đó với từng lần nhập của nó.

## Khai báo AI
Dùng AI để hướng dẫn chạy từng bước và soạn nháp SQL/README; em đã tự chạy mọi câu trên DBeaver và đối chiếu số dòng với đề.