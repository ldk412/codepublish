-- @testpoint: Regress, Function, DDL_Boolean
-- @owner: lidiankun

--测试用例24: 测试布尔值在JSON数据中的使用。预期结果：成功
--Step 1: 创建一个表并插入布尔值
CREATE TABLE test_json_table (b bool, json_data json);
INSERT INTO test_json_table (b, json_data) VALUES (true, '{"value": true}');

--Step 2: 测试布尔值在JSON数据中的行为
SELECT b, json_data->>'value' FROM test_json_table WHERE b = true;



