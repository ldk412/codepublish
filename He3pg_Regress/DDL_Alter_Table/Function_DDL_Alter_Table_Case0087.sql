-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例87: 测试ALTER TABLE添加多个列。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 添加多个列
ALTER TABLE atacc1 ADD COLUMN test2 int, ADD COLUMN test3 int;

--Step3: 查询表结构
SELECT * FROM information_schema.columns WHERE table_name = 'atacc1'; -- 应返回 test, test2, test3



