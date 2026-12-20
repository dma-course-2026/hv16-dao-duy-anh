-- Điều kiện bắt đầu: bảng có đúng 8 dòng mẫu từ 01-setup.sql, chưa thực hiện sửa/xóa.
-- Không chạy lại toàn bộ file trên trạng thái đã thay đổi.

-- Q1: Xem danh mục đầy đủ
SELECT * FROM public.hw13_products ORDER BY product_id;

-- Q2: Giá từ 80.000 và còn tồn
SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products
WHERE unit_price >= 80000 AND stock_quantity > 0
ORDER BY product_id;

-- Q3: Giá 10.000-100.000 (gồm hai đầu), tối đa 3 sản phẩm giá cao nhất
SELECT product_id, product_name, unit_price
FROM public.hw13_products
WHERE unit_price BETWEEN 10000 AND 100000
ORDER BY unit_price DESC, product_id ASC
LIMIT 3;

-- Q4: Chưa có ghi chú
SELECT product_id, product_name, note
FROM public.hw13_products
WHERE note IS NULL
ORDER BY product_id;

-- Q5: Giá trị tồn kho theo đơn giá
SELECT product_id, product_name, unit_price, stock_quantity,
       unit_price * stock_quantity AS inventory_value
FROM public.hw13_products
ORDER BY product_id;

-- Q6: Nhóm Văn phòng phẩm hoặc Gia dụng, đồng thời còn tồn
SELECT product_id, product_name, category, stock_quantity
FROM public.hw13_products
WHERE (category = 'Văn phòng phẩm' OR category = 'Gia dụng')
  AND stock_quantity > 0
ORDER BY product_id;

-- ===== M1: mã 1 đổi giá 120000, tồn 7 =====
SELECT * FROM public.hw13_products WHERE product_id = 1;
UPDATE public.hw13_products
SET unit_price = 120000, stock_quantity = 7
WHERE product_id = 1;
SELECT * FROM public.hw13_products WHERE product_id = 1;

-- ===== M2: mã 2 ngừng bán, không xóa =====
SELECT * FROM public.hw13_products WHERE product_id = 2;
UPDATE public.hw13_products
SET is_active = FALSE
WHERE product_id = 2;
SELECT * FROM public.hw13_products WHERE product_id = 2;

-- ===== M3: xóa bản ghi thử mã 8 (chỉ khi tồn = 0) =====
SELECT * FROM public.hw13_products
WHERE product_id = 8 AND stock_quantity = 0;
DELETE FROM public.hw13_products
WHERE product_id = 8 AND stock_quantity = 0;
SELECT * FROM public.hw13_products WHERE product_id = 8;

-- ===== Core F: thay đổi cột phụ =====
ALTER TABLE public.hw13_products ADD COLUMN description VARCHAR(200);
SELECT product_id, description FROM public.hw13_products ORDER BY product_id;

ALTER TABLE public.hw13_products RENAME COLUMN description TO internal_note;
SELECT product_id, internal_note FROM public.hw13_products ORDER BY product_id;

ALTER TABLE public.hw13_products DROP COLUMN internal_note;

-- Kiểm tra cuối: 9 cột, 7 dòng (mã 1-7)
SELECT * FROM public.hw13_products ORDER BY product_id;