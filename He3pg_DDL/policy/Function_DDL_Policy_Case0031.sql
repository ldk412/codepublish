--  @owner:ruanxiaodong
--  @testpoint:创建行访问控制策略，指定行访问控制SQL操作为merge into,合理报错

-- 创建目标表
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id INTEGER,
    product_name VARCHAR(60),
    category VARCHAR(60)
);
INSERT INTO products VALUES (1501, 'vivitar 35mm', 'electrncs');

-- 创建源表
DROP TABLE IF EXISTS newproducts;
CREATE TABLE newproducts (
    product_id INTEGER,
    product_name VARCHAR(60),
    category VARCHAR(60)
);
INSERT INTO newproducts VALUES (1502, 'olympus camera', 'electrncs');

-- 打开行级安全检查
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE newproducts ENABLE ROW LEVEL SECURITY;

-- 创建测试用户
DROP USER IF EXISTS s_usr1;
CREATE USER s_usr1 PASSWORD 'Test@123';

-- 授予用户表的所有权限
GRANT ALL ON products TO s_usr1;

-- 创建策略，指定行访问控制影响的数据库用户为public，SQL操作为merge into，合理报错
-- PostgreSQL 不支持为 MERGE INTO 操作创建行级安全策略
DROP POLICY IF EXISTS pol1 ON products;
CREATE POLICY pol1 ON products FOR MERGE INTO TO PUBLIC USING (product_id = 1501);

-- 删除表
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS newproducts;

-- 删除用户
DROP USER IF EXISTS s_usr1;