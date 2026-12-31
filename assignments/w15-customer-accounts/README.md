# Week 15 · Quản lý tài khoản khách hàng

## Mục 2. Nhận diện vấn đề

**Một dòng đại diện cho gì?** Một tài khoản, kèm thông tin chủ tài khoản và chi nhánh quản lý chủ tài khoản. `Mã tài khoản` giúp tìm đúng một dòng.

**Thông tin lặp lại:** `C01 – An` lặp ở A101, A102; `C03 – Chi` lặp ở A104, A105; `B01 – Hà Nội` lặp ở A101, A102, A103; `B02 – Đà Nẵng` lặp ở A104, A105.

**An đổi tên:** phải sửa cả A101 và A102. Nếu chỉ sửa một dòng, mã C01 có hai tên khác nhau và không biết tên nào đúng (bất thường khi cập nhật).

**Mở chi nhánh B03 chưa có khách:** không ghi nhận được nếu không tạo dữ liệu giả. Mỗi dòng là một tài khoản và cả sáu cột đều bắt buộc khi có đối tượng tương ứng, nhưng B03 chưa có khách hay tài khoản nào (bất thường khi thêm).

**Xóa A103:** đó là dòng duy nhất của C02, nên mất luôn hồ sơ Bình (mã khách, tên) và việc C02 do B01 quản lý. Thông tin B01 vẫn còn ở A101, A102 (bất thường khi xóa).

## Mục 3. Thiết kế

### `branches`
Grain: mỗi dòng đại diện cho một chi nhánh. PK: `branch_id`.

| branch_id | branch_name |
|---|---|
| B01 | Hà Nội |
| B02 | Đà Nẵng |

Tên chi nhánh chỉ phụ thuộc vào chi nhánh, nên nằm ở đây. Có thể thêm B03 khi chưa có khách.

### `customers`
Grain: mỗi dòng đại diện cho một khách hàng. PK: `customer_id`. FK: `branch_id` → `branches.branch_id`.

| customer_id | customer_name | branch_id |
|---|---|---|
| C01 | An | B01 |
| C02 | Bình | B01 |
| C03 | Chi | B02 |

Tên và chi nhánh quản lý là thuộc tính của khách hàng, không phải của từng tài khoản. An đổi tên chỉ cần sửa một dòng. Bình đóng A103 thì hồ sơ C02 vẫn còn.

### `accounts`
Grain: mỗi dòng đại diện cho một tài khoản. PK: `account_id`. FK: `customer_id` → `customers.customer_id`.

| account_id | account_type | customer_id |
|---|---|---|
| A101 | Thanh toán | C01 |
| A102 | Tiết kiệm | C01 |
| A103 | Thanh toán | C02 |
| A104 | Thanh toán | C03 |
| A105 | Tiết kiệm | C03 |

Loại và chủ sở hữu là thuộc tính của tài khoản. `accounts` không lưu `branch_id`, vì chi nhánh được xác định qua khách hàng.

## Mục 4. ERD

![ERD](images/erd.png)

Một chi nhánh có thể có 0 hoặc nhiều khách hàng; một khách hàng có thể có 0 hoặc nhiều tài khoản. Mỗi khách thuộc đúng một chi nhánh, mỗi tài khoản thuộc đúng một khách.

## Thứ tự chạy
1. `03-homework-input.sql` (của khóa học)
2. `homework.sql`

## Mục 5. Kiểm chứng

| Câu | Số dòng | Một dòng đại diện cho |
|---|---|---|
| Q1 | 3 | Một khách hàng và chi nhánh quản lý |
| Q2 | 5 | Một tài khoản và tên chủ tài khoản |
| Q3 | 5 | Một tài khoản với đủ sáu thông tin ban đầu |
| Q4 | 6 | Một cặp khách hàng – tài khoản, hoặc một khách chưa có tài khoản |

- **Q3** khớp cả năm dòng A101–A105, không thiếu, không lặp.
- **Q4:** Dung có xuất hiện nhờ `LEFT JOIN`; `account_id` và `account_type` là `NULL`. Nếu dùng `INNER JOIN`, Dung sẽ bị loại.
- Q4 có 6 dòng cho 4 khách vì An và Chi mỗi người có hai tài khoản, nên xuất hiện hai lần.
