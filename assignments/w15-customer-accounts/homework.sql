-- Week 15 · Quản lý tài khoản khách hàng
-- Yêu cầu: chạy 03-homework-input.sql trước. Chạy file này một lần.
-- Nếu schema w15_homework đã tồn tại, script dừng ở CREATE SCHEMA;
-- hãy kiểm tra dữ liệu cũ trước, không xóa vội.

-- ===== Tạo schema và bảng =====
BEGIN;

CREATE SCHEMA w15_homework;

CREATE TABLE w15_homework.branches (
    branch_id   TEXT PRIMARY KEY,
    branch_name TEXT NOT NULL
);

CREATE TABLE w15_homework.customers (
    customer_id   TEXT PRIMARY KEY,
    customer_name TEXT NOT NULL,
    branch_id     TEXT NOT NULL REFERENCES w15_homework.branches (branch_id)
);

CREATE TABLE w15_homework.accounts (
    account_id   TEXT PRIMARY KEY,
    account_type TEXT NOT NULL,
    customer_id  TEXT NOT NULL REFERENCES w15_homework.customers (customer_id)
);

-- ===== Nạp dữ liệu (bảng cha trước, bảng con sau) =====
INSERT INTO w15_homework.branches (branch_id, branch_name)
SELECT DISTINCT branch_id, branch_name FROM w15_input.account_export;

INSERT INTO w15_homework.customers (customer_id, customer_name, branch_id)
SELECT DISTINCT customer_id, customer_name, branch_id FROM w15_input.account_export;

INSERT INTO w15_homework.accounts (account_id, account_type, customer_id)
SELECT account_id, account_type, customer_id FROM w15_input.account_export;

COMMIT;

-- ===== Q1: khách hàng và chi nhánh quản lý =====
SELECT c.customer_id, c.customer_name, b.branch_name
FROM w15_homework.customers AS c
JOIN w15_homework.branches AS b ON b.branch_id = c.branch_id
ORDER BY c.customer_id;

-- ===== Q2: tài khoản và chủ tài khoản =====
SELECT a.account_id, a.account_type, c.customer_name
FROM w15_homework.accounts AS a
JOIN w15_homework.customers AS c ON c.customer_id = a.customer_id
ORDER BY a.account_id;

-- ===== Q3: khôi phục sáu cột của bảng Excel =====
SELECT a.account_id, a.account_type, c.customer_id, c.customer_name,
       b.branch_id, b.branch_name
FROM w15_homework.accounts AS a
JOIN w15_homework.customers AS c ON c.customer_id = a.customer_id
JOIN w15_homework.branches AS b ON b.branch_id = c.branch_id
ORDER BY a.account_id;

-- ===== Q4: thêm C04, liệt kê cả khách chưa có tài khoản =====
INSERT INTO w15_homework.customers (customer_id, customer_name, branch_id)
VALUES ('C04', 'Dung', 'B02');

SELECT c.customer_id, c.customer_name, a.account_id, a.account_type
FROM w15_homework.customers AS c
LEFT JOIN w15_homework.accounts AS a ON a.customer_id = c.customer_id
ORDER BY c.customer_id, a.account_id;
