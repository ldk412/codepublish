-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例81: 测试ALTER TABLE修改列统计参数。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 修改列统计参数
ALTER TABLE atacc1 ALTER COLUMN test SET STATISTICS 100;

--Step3: 查询列统计参数
SELECT attstattarget FROM pg_attribute WHERE attrelid = 'atacc1'::regclass AND attname = 'test'; -- 应返回 100



