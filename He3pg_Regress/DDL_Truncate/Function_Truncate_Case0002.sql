-- @testpoint: Regress, Function, Truncate
-- @owner: zhangtao 
sql复制
-- 用例描述：测试TRUNCATE时的外键约束检查
-- 设置搜索路径
SET search_path = collate_tests;
CREATE TABLE truncate_a (col1 integer primary key);


-- 创建相关表，成功
CREATE TABLE trunc_b (a int REFERENCES truncate_a);
CREATE TABLE trunc_c (a serial PRIMARY KEY);
CREATE TABLE trunc_d (a int REFERENCES trunc_c);
CREATE TABLE trunc_e (a int REFERENCES truncate_a, b int REFERENCES trunc_c);


-- 测试多表TRUNCATE成功，因为包含所有相关表，成功
TRUNCATE TABLE truncate_a, trunc_b, trunc_e;

-- 测试多表TRUNCATE成功，因为包含所有相关表，成功
TRUNCATE TABLE trunc_c, trunc_d, trunc_e;

-- 测试多表TRUNCATE成功，因为包含所有相关表，成功
TRUNCATE TABLE trunc_c, trunc_d, trunc_e, truncate_a, trunc_b;

--清理环境
drop table trunc_b;
drop table trunc_e;
drop table trunc_d;
drop table trunc_c;
drop table truncate_a;