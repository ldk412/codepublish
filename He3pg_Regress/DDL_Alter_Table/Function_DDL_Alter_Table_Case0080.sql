-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例80: 测试ALTER TABLE修改列存储参数。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test text);

--Step2: 修改列存储参数
ALTER TABLE atacc1 ALTER COLUMN test SET STORAGE EXTERNAL;

--Step3: 查询列存储参数
SELECT attstorage FROM pg_attribute WHERE attrelid = 'atacc1'::regclass AND attname = 'test'; -- 应返回 'e'



