--@owner:huangwei
--  @testpoint:参数enable_upsert_to_merge为on，使用merge..into语句

-- 删除表（如果存在）
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS newproducts;

-- 创建目标表 products
CREATE TABLE products (
                          product_id INTEGER PRIMARY KEY,
                          product_name VARCHAR(60),
                          category VARCHAR(60)
);

-- 插入数据到 products
INSERT INTO products VALUES
(1501, 'vivitar 35mm', 'electrncs'),
(1502, 'olympus is50', 'electrncs'),
(1600, 'play gym', 'toys'),
(1601, 'lamaze', 'toys'),
(1666, 'harry potter', 'dvd');

SELECT * FROM products;

-- 创建源表 newproducts
CREATE TABLE newproducts (
                             product_id INTEGER PRIMARY KEY,
                             product_name VARCHAR(60),
                             category VARCHAR(60)
);

-- 插入数据到 newproducts
INSERT INTO newproducts VALUES
(1502, 'olympus camera', 'electrncs'),
(1601, 'lamaze', 'toys'),
(1666, 'harry potter', 'toys'),
(1700, 'wait interface', 'books');

SELECT * FROM newproducts;

-- 使用 INSERT ... ON CONFLICT 实现 MERGE 功能
WITH merge_data AS (
    SELECT product_id, product_name, category
    FROM newproducts
)
INSERT INTO products (product_id, product_name, category)
SELECT product_id, product_name, category
FROM merge_data
ON CONFLICT (product_id)
    DO UPDATE SET
                  product_name = EXCLUDED.product_name,
                  category = EXCLUDED.category
WHERE products.product_name != 'play gym'
  AND EXCLUDED.category = 'books';

-- 查询更新后的结果
SELECT * FROM products ORDER BY product_id;
SELECT * FROM newproducts ORDER BY product_id;

-- 删除表
DROP TABLE products;
DROP TABLE newproducts;



