-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例50: 测试外键约束验证。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (a int PRIMARY KEY);
ALTER TABLE atacc1 ADD CONSTRAINT atacc1_fkey FOREIGN KEY (a) REFERENCES atacc1 (a) NOT VALID;

--Step2: 验证外键约束
ALTER TABLE atacc1 VALIDATE CONSTRAINT atacc1_fkey;



