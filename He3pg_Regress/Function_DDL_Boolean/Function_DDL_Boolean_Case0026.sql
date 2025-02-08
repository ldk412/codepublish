-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例26: 测试布尔值在自定义类型中的使用。预期结果：成功
--Step 1: 创建一个自定义类型并插入布尔值
CREATE TYPE test_type AS (b bool);
CREATE TABLE test_custom_table (t test_type);
INSERT INTO test_custom_table (t) VALUES (ROW(true));

--Step 2: 测试布尔值在自定义类型中的行为
SELECT t FROM test_custom_table;



