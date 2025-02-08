-- @testpoint: Regress, Function, SQL_functional_deps, 测试基于产品表和销售表的分组
-- @owner: sunhuiying 
-- step1: 创建临时表 products 和 sales
CREATE TEMP TABLE products (product_id int, name text, price numeric);
CREATE TEMP TABLE sales (product_id int, units int);
-- expect: 表创建成功

-- step2: 测试基于产品表和销售表的分组
SELECT product_id, p.name, (sum(s.units) * p.price) AS sales
FROM products p LEFT JOIN sales s USING (product_id)
GROUP BY product_id, p.name, p.price;
-- expect: 查询成功，返回结果为空

-- step3: 清理临时表
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS sales;
-- expect: 表删除成功