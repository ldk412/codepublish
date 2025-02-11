-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例27: 测试自定义类型的索引。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 创建带有索引的表
DROP TABLE IF EXISTS custom_table CASCADE;
CREATE TABLE custom_table (col custom_type);

--Step3: 创建索引
CREATE INDEX custom_index ON custom_table (col);

--Step4: 验证索引
SELECT * FROM pg_index WHERE indrelid = 'custom_table'::regclass;



