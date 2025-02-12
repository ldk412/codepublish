-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例59: 测试ALTER COLUMN [SET/DROP] NOT NULL（失败案例）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int NOT NULL);

--Step2: 尝试ALTER COLUMN [SET/DROP] NOT NULL（列不存在，应失败）
ALTER TABLE atacc1 ALTER COLUMN test1 SET NOT NULL;
ALTER TABLE atacc1 ALTER COLUMN test1 DROP NOT NULL;




