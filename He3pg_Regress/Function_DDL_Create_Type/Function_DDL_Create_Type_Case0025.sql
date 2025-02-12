-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例25: 测试自定义类型的默认值。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 创建带有默认值的表
CREATE TABLE custom_table (col custom_type DEFAULT '(1)');

--Step3: 插入默认值
INSERT INTO custom_table DEFAULT VALUES;

--Step4: 查询表数据
SELECT * FROM custom_table;



