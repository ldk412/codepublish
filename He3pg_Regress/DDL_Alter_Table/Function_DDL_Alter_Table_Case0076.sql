-- @testpoint: Regress, Function, DDL_Alter_Table
-- @owner: chenxumei

--测试用例76: 测试ALTER TABLE修改列类型（使用USING子句）。预期结果：成功
--Step1: 创建表
DROP TABLE IF EXISTS  atacc1 CASCADE;
CREATE TABLE atacc1 (test int);

--Step2: 插入数据
INSERT INTO atacc1 VALUES (1);

--Step3: 修改列类型（使用USING子句）
ALTER TABLE atacc1 ALTER COLUMN test TYPE text USING test::text;

--Step4: 查询数据
SELECT * FROM atacc1; -- 应返回 test = '1'



