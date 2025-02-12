-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例100: 测试ALTER TABLE重命名列。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 重命名列
ALTER TABLE atacc1 RENAME COLUMN test TO new_test;

--Step3: 查询表结构
SELECT column_name FROM information_schema.columns WHERE table_name = 'atacc1'; -- 应返回 new_test


