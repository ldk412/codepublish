-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例75: 测试ALTER TABLE修改列类型（失败案例）。预期结果：失败
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 插入数据
INSERT INTO atacc1 VALUES (1);

--Step3: 尝试修改列类型（应失败）
ALTER TABLE atacc1 ALTER COLUMN test TYPE text; -- 应失败，因为类型不兼容



