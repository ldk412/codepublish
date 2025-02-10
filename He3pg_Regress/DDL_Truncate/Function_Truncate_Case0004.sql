-- @testpoint: Regress, Function, Truncate
-- @owner: zhangtao 
sql复制
-- 用例描述：测试TRUNCATE ... CASCADE
SET search_path = collate_tests;
CREATE TABLE truncate_a (col1 integer primary key);


-- 创建相关表，成功
CREATE TABLE trunc_b (a int REFERENCES truncate_a);
CREATE TABLE trunc_c (a serial PRIMARY KEY);
CREATE TABLE trunc_d (a int REFERENCES trunc_c);
CREATE TABLE trunc_e (a int REFERENCES truncate_a, b int REFERENCES trunc_c);

-- 插入数据以验证TRUNCATE功能，成功
INSERT INTO trunc_c VALUES (1);
INSERT INTO truncate_a VALUES (1);
INSERT INTO trunc_b VALUES (1);
INSERT INTO trunc_d VALUES (1);
INSERT INTO trunc_e VALUES (1,1);

-- 使用CASCADE选项清空表，成功
TRUNCATE TABLE trunc_c CASCADE;

-- 验证数据是否被清空，成功
SELECT * FROM truncate_a
   UNION ALL
 SELECT * FROM trunc_c
   UNION ALL
 SELECT * FROM trunc_b
   UNION ALL
 SELECT * FROM trunc_d;
SELECT * FROM trunc_e;

--清理环境
drop table trunc_b;
drop table trunc_e;
drop table trunc_d;
drop table trunc_c;
drop table truncate_a;