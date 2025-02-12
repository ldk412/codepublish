-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例51: 测试CHECK约束验证。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (a bigint, b int);
INSERT INTO atacc1 VALUES (1, 1);

--Step2: 添加CHECK约束
ALTER TABLE atacc1 ADD CONSTRAINT atacc1_chk CHECK (b = 1) NOT VALID;

--Step3: 验证CHECK约束
ALTER TABLE atacc1 VALIDATE CONSTRAINT atacc1_chk;



