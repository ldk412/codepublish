-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例28: 测试自定义类型的分区表。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 创建分区表
DROP TABLE IF EXISTS custom_table CASCADE;
CREATE TABLE custom_table (col custom_type) PARTITION BY RANGE (col);




