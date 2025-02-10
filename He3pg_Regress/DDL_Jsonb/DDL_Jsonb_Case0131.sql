-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例131：验证jsonb_insert函数在对象中的插入操作
-- 用例描述：验证jsonb_insert函数在对象中的插入操作是否正确处理不同类型的jsonb数据
-- Step1：在对象中插入新键值对
select jsonb_insert('{"a": {"b": "value"}}', '{a, c}', '"new_value"');
-- 预期结果：返回{"a": {"b": "value", "c": "new_value"}}
-- Step2：在对象中插入新键值对（覆盖模式）
select jsonb_insert('{"a": {"b": "value"}}', '{a, c}', '"new_value"', true);
-- 预期结果：返回{"a": {"b": "value", "c": "new_value"}}
-- Step3：尝试在对象中替换现有键值对
select jsonb_insert('{"a": {"b": "value"}}', '{a, b}', '"new_value"');
-- 预期结果：返回错误，因为jsonb_insert不允许替换现有键值对
-- Step4：尝试在对象中替换现有键值对（覆盖模式）
select jsonb_insert('{"a": {"b": "value"}}', '{a, b}', '"new_value"', true);
-- 预期结果：返回错误，因为jsonb_insert不允许替换现有键值对

