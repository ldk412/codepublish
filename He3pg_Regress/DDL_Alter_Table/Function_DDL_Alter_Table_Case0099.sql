-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例99: 测试ALTER TABLE删除多个列。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int, test2 int, test3 int);

--Step2: 删除多个列
ALTER TABLE atacc1 DROP COLUMN test2, DROP COLUMN test3;

--Step3: 查询表结构
SELECT column_name FROM information_schema.columns WHERE table_name = 'atacc1'; -- 应返回 test



