-- Điều kiện bắt đầu: đã hoàn thành Core trong 02-practice.sql, bảng có đúng 7 dòng với mã 1-7.
-- Chạy riêng từng câu; dự kiến báo lỗi.

-- T1: dự kiến vi phạm PRIMARY KEY (trùng product_id = 1)
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (1, 'P101', 'Thử T1', 'Thời trang', 10000);
-- Lỗi thực tế: SQL Error [23505]: duplicate key value violates unique constraint "hw13_products_pkey"
--              Detail: Key (product_id)=(1) already exists.

-- T2: dự kiến vi phạm UNIQUE (trùng product_code = 'P001')
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (102, 'P001', 'Thử T2', 'Thời trang', 10000);
-- Lỗi thực tế: SQL Error [23505]: duplicate key value violates unique constraint "hw13_products_product_code_key"
--              Detail: Key (product_code)=(P001) already exists.

-- T3: dự kiến vi phạm NOT NULL (product_name NULL)
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (103, 'P103', NULL, 'Thời trang', 10000);
-- Lỗi thực tế: SQL Error [23502]: null value in column "product_name" of relation "hw13_products" violates not-null constraint

-- T4: dự kiến vi phạm CHECK (unit_price âm)
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (104, 'P104', 'Thử T4', 'Thời trang', -1000);
-- Lỗi thực tế: SQL Error [23514]: new row for relation "hw13_products" violates check constraint "hw13_products_unit_price_check"

-- Xác nhận vẫn còn 7 dòng
SELECT COUNT(*) FROM public.hw13_products;