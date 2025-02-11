-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例22: 测试自定义类型的依赖关系。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 创建依赖于自定义类型的表
CREATE TABLE custom_table (col custom_type);

--Step3: 删除依赖表
DROP TABLE custom_table;

--Step4: 删除自定义类型
DROP TYPE custom_type;



