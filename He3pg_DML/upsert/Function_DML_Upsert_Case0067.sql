--@owner:huangwei
--  @testpoint:主键和外键结合，使用insert..update语句


--预置条件enable_upsert_to_merge为off

-- 删除表（如果存在）
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS orders;

-- 建表 products，指定一列是主键
CREATE TABLE products (
                          products_no INTEGER PRIMARY KEY,
                          name VARCHAR(50),
                          price NUMERIC
);

-- 创建表 orders，指定外键 orders.products_no 和 products.products_no 是外键和主键的关系
CREATE TABLE orders (
                        order_id INTEGER PRIMARY KEY,
                        products_no INTEGER UNIQUE  REFERENCES products(products_no),
                        quantity INTEGER
);

-- 给主键表插入两条数据，主键不重复，新增两条数据
INSERT INTO products (products_no, name, price)
VALUES (1, 'a', 5.2), (2, 'b', 2.8)
ON CONFLICT (products_no) DO UPDATE SET name = EXCLUDED.name;
SELECT * FROM products;

-- 给外键表插入两条数据，外键重复，合理报错，外键值必须在主键中
-- 注意：外键值 10 不在 products 表中，因此会报错
--expect:insert or update on table "orders" violates foreign key constraint "orders_products_no_fkey"
INSERT INTO orders (order_id, products_no, quantity)
VALUES (1, 10, 50)
ON CONFLICT (products_no) DO UPDATE SET quantity = EXCLUDED.quantity;

--expect:insert or update on table "orders" violates foreign key constraint "orders_products_no_fkey"
INSERT INTO orders (order_id, products_no, quantity)
VALUES (2, 10, 20)
ON CONFLICT (products_no) DO UPDATE SET quantity = EXCLUDED.quantity;

-- 给外键表插入两条数据，外键值是主键表 products_no 列的值，新增两条数据
INSERT INTO orders (order_id, products_no, quantity)
VALUES (10, 1, 50)
ON CONFLICT (products_no) DO UPDATE SET quantity = EXCLUDED.quantity;

SELECT * FROM orders;
INSERT INTO orders (order_id, products_no, quantity)
VALUES (11, 2, 20)
ON CONFLICT (products_no) DO UPDATE SET quantity = EXCLUDED.quantity;
SELECT * FROM orders;

-- 给外键表插入两条数据，orders.products_no 和 products.products_no 重复，新增两条数据
INSERT INTO orders (order_id, products_no, quantity)
VALUES (1, 1, 50)
ON CONFLICT (products_no) DO UPDATE SET quantity = EXCLUDED.quantity;
SELECT * FROM orders;
INSERT INTO orders (order_id, products_no, quantity)
VALUES (2, 2, 20)
ON CONFLICT (products_no) DO UPDATE SET quantity = EXCLUDED.quantity;
SELECT * FROM orders;

-- 清理环境
DROP TABLE products CASCADE;
DROP TABLE orders;