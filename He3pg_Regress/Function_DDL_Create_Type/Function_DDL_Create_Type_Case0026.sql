-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例26: 测试自定义类型的约束。预期结果：成功
--Step1: 创建自定义类型
DROP TYPE IF EXISTS custom_type CASCADE;
CREATE TYPE custom_type AS (value INT);

--Step2: 创建带有约束的表
DROP TABLE IF EXISTS custom_table CASCADE;
CREATE TABLE custom_table (col custom_type CHECK ((col).value > 0));

--Step3: 插入数据
INSERT INTO custom_table VALUES (ROW(1)::custom_type);




