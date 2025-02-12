-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例58: 测试ALTER COLUMN [SET/DROP] NOT NULL。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int NOT NULL);

--Step2: 添加PRIMARY KEY约束
ALTER TABLE atacc1 ADD CONSTRAINT atacc1_pkey PRIMARY KEY (test);
select * from atacc1;
--Step3: 测试ALTER COLUMN [SET/DROP] NOT NULL

ALTER TABLE atacc1 ALTER COLUMN test DROP NOT NULL; --失败
INSERT INTO atacc1 VALUES (NULL);
ALTER TABLE atacc1 ALTER test SET NOT NULL;
DELETE FROM atacc1 WHERE atacc1.test is null;
ALTER TABLE atacc1 ALTER test SET NOT NULL;



