-- @testpoint: Regress, Function, DDL_rowtypes
-- @owner:jiamin
--创建表
DROP TABLE if exists test_table;
CREATE TABLE test_table(a text, b text);
INSERT INTO test_table(a, b) VALUES('fa', 'fb');
-- 测试包含 NULL 的行比较，成功
select a,b from test_table where (a,b) > ('a','a') order by a,b;

-- 清理资源
DROP TABLE if exists test_table;