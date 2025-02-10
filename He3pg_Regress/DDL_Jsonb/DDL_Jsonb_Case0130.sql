-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例130：验证jsonb_insert函数在数组中的插入操作
-- 用例描述：验证jsonb_insert函数在数组中的插入操作是否正确处理不同类型的jsonb数据
-- Step1：在数组中插入字符串值
select jsonb_insert('{"a": [0,1,2]}', '{a, 1}', '"new_value"');
-- 预期结果：返回{"a": [0, "new_value", 1, 2]}
-- Step2：在数组中插入字符串值（覆盖模式）
select jsonb_insert('{"a": [0,1,2]}', '{a, 1}', '"new_value"', true);
-- 预期结果：返回{"a": [0, "new_value", 1, 2]}
-- Step3：在嵌套数组中插入字符串值
select jsonb_insert('{"a": {"b": {"c": [0, 1, "test1", "test2"]}}}', '{a, b, c, 2}', '"new_value"');
-- 预期结果：返回{"a": {"b": {"c": [0, 1, "new_value", "test1", "test2"]}}}
-- Step4：在嵌套数组中插入字符串值（覆盖模式）
select jsonb_insert('{"a": {"b": {"c": [0, 1, "test1", "test2"]}}}', '{a, b, c, 2}', '"new_value"', true);
-- 预期结果：返回{"a": {"b": {"c": [0, 1, "new_value", "test1", "test2"]}}}
-- Step5：在数组中插入对象值
select jsonb_insert('{"a": [0,1,2]}', '{a, 1}', '{"b": "value"}');
-- 预期结果：返回{"a": [0, {"b": "value"}, 1, 2]}
-- Step6：在数组中插入数组值
select jsonb_insert('{"a": [0,1,2]}', '{a, 1}', '["value1", "value2"]');
-- 预期结果：返回{"a": [0, ["value1", "value2"], 1, 2]}

