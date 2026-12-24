-- ===== 0. Kiểm tra bảng nền (setup Bài 01 tuần 14) =====
SELECT current_database() AS db, current_user AS usr;
SELECT * FROM public.dml_products ORDER BY product_id;           -- 5 dòng
SELECT * FROM public.product_categories ORDER BY category_id;    -- 3 dòng

-- ===== 1. Tạo và tải stock_receipts =====
CREATE TABLE public.stock_receipts (
    receipt_id  INTEGER PRIMARY KEY,
    product_id  INTEGER NOT NULL REFERENCES public.dml_products (product_id),
    received_on DATE    NOT NULL,
    quantity    INTEGER NOT NULL CHECK (quantity > 0)
);

INSERT INTO public.stock_receipts (receipt_id, product_id, received_on, quantity)
VALUES
    (101, 1, '2026-01-05', 6),
    (102, 1, '2026-01-08', 4),
    (103, 3, '2026-01-07', 10),
    (104, 4, '2026-01-08', 8),
    (105, 4, '2026-01-09', 2);

SELECT * FROM public.stock_receipts ORDER BY receipt_id;         -- 5 dòng

-- ===== 2. Sửa mã 102: 4 -> 5 =====
SELECT * FROM public.stock_receipts WHERE receipt_id = 102;
UPDATE public.stock_receipts SET quantity = 5 WHERE receipt_id = 102;
SELECT * FROM public.stock_receipts WHERE receipt_id = 102;

-- ===== 3. Xóa mã 105 =====
SELECT * FROM public.stock_receipts WHERE receipt_id = 105;
DELETE FROM public.stock_receipts WHERE receipt_id = 105;
SELECT * FROM public.stock_receipts WHERE receipt_id = 105;      -- trống
SELECT * FROM public.stock_receipts ORDER BY receipt_id;         -- 4 dòng

-- ===== 4. Hai lần nhập gần nhất (kết quả: 104, 102) =====
SELECT * FROM public.stock_receipts
ORDER BY received_on DESC, receipt_id DESC
LIMIT 2;

-- ===== 5. Q1: lịch sử nhập hàng (4 dòng) =====
SELECT r.receipt_id, r.received_on, p.product_name, r.quantity, c.category_description
FROM public.stock_receipts r
JOIN public.dml_products p ON p.product_id = r.product_id
JOIN public.product_categories c ON c.category_id = p.category_id
ORDER BY r.receipt_id;

-- ===== 6. Q2: tất cả sản phẩm (6 dòng) =====
SELECT p.product_id, p.product_name, r.receipt_id, r.received_on
FROM public.dml_products p
LEFT JOIN public.stock_receipts r ON r.product_id = p.product_id
ORDER BY p.product_id, r.receipt_id;

-- ===== 7. Q3: sản phẩm chưa nhập lần nào (Túi, Mũ) =====
SELECT p.product_id, p.product_name
FROM public.dml_products p
LEFT JOIN public.stock_receipts r ON r.product_id = p.product_id
WHERE r.receipt_id IS NULL
ORDER BY p.product_id;

-- ===== 8. Stretch: Q2 bằng RIGHT JOIN (6 dòng, giống Q2) =====
SELECT p.product_id, p.product_name, r.receipt_id, r.received_on
FROM public.stock_receipts r
RIGHT JOIN public.dml_products p ON r.product_id = p.product_id
ORDER BY p.product_id, r.receipt_id;