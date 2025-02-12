-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例88: 测试ALTER TABLE删除列。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int, test2 int, test3 int);

--Step2: 删除列
ALTER TABLE atacc1 DROP COLUMN test2;

--Step3: 查询表结构
SELECT * FROM information_schema.columns WHERE table_name = 'atacc1'; -- 应返回 test, test3



