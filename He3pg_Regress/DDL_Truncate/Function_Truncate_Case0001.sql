-- @testpoint: Regress, Function, Truncate
-- @owner: zhangtao 
-- 用例描述：测试基本TRUNCATE功能
-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;


-- 创建表并插入数据，成功
CREATE TABLE truncate_a (col1 integer primary key);
INSERT INTO truncate_a VALUES (1);
INSERT INTO truncate_a VALUES (2);

-- 查询表数据，成功
SELECT * FROM truncate_a;

-- 开始事务，TRUNCATE表后回滚，成功
BEGIN;
TRUNCATE truncate_a;
ROLLBACK;

-- 查询表数据，数据应未被清空，成功
SELECT * FROM truncate_a;

-- 开始事务，TRUNCATE表后提交，成功
BEGIN;
TRUNCATE truncate_a;
COMMIT;

-- 查询表数据，数据应被清空，成功
SELECT * FROM truncate_a;

--清理环境
drop table truncate_a;