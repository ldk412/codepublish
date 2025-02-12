-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例77: 测试ALTER TABLE修改列类型（失败案例，数据不兼容）。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 插入数据
INSERT INTO atacc1 VALUES (1);

--Step3: 尝试修改列类型（应失败，因为数据不兼容）
ALTER TABLE atacc1 ALTER COLUMN test TYPE text USING test::text;



