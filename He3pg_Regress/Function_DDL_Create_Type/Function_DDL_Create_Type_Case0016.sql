-- @testpoint: Regress, Function, DDL_Create_Type
-- @owner: lidiankun

--测试用例16: 测试自定义类型的数组支持。预期结果：成功
--Step1: 创建自定义类型
CREATE TYPE custom_type AS (value INT);

--Step2: 创建表
CREATE TABLE custom_table (
                              single custom_type,
                              array_field custom_type[]
);

--Step3:插入数据
INSERT INTO custom_table (single, array_field) VALUES (
                                                          ROW(1)::custom_type,
                                                          ARRAY[ROW(2)::custom_type, ROW(3)::custom_type]
                                                      );

--Step4: 查询数据
SELECT * FROM custom_table;
DROP TYPE IF EXISTS custom_type CASCADE;
DROP TABLE IF EXISTS custom_table CASCADE;

