-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例25: 测试布尔值在数组中的使用。预期结果：成功
--Step 1: 创建一个表并插入布尔值数组
CREATE TABLE test_array_table (b bool[]);
INSERT INTO test_array_table (b) VALUES (ARRAY[true, false]);

--Step 2: 测试布尔值数组的行为
SELECT b, b[1], b[2] FROM test_array_table;


