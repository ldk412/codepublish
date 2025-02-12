-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例79: 测试ALTER TABLE删除列默认值。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int DEFAULT 10);

--Step2: 删除列默认值
ALTER TABLE atacc1 ALTER COLUMN test DROP DEFAULT;

--Step3: 插入数据
INSERT INTO atacc1 DEFAULT VALUES;

--Step4: 查询数据
SELECT * FROM atacc1; -- 应返回 test = NULL



