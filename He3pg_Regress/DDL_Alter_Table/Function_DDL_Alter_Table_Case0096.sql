-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例96: 测试ALTER TABLE删除CHECK约束。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int );

--Step2: 删除CHECK约束
ALTER TABLE atacc1 add CONSTRAINT check_test CHECK (test > 0);
ALTER TABLE atacc1 DROP CONSTRAINT check_test ;
--Step3: 验证约束已删除
SELECT * FROM pg_constraint WHERE conname = 'check_test'; -- 应返回空结果



