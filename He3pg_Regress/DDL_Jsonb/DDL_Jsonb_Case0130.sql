-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例130：验证jsonb_insert函数在数组中的边界条件
-- 用例描述：验证jsonb_insert函数在数组中的边界条件是否正确处理
-- Step1：在数组开头插入值
select jsonb_insert('{"a": [0,1,2]}', '{a, 0}', '"new_value"');
-- 预期结果：返回{"a": ["new_value", 0, 1, 2]}
-- Step2：在数组开头插入值（覆盖模式）
select jsonb_insert('{"a": [0,1,2]}', '{a, 0}', '"new_value"', true);
-- 预期结果：返回{"a": ["new_value", 0, 1, 2]}
-- Step3：在数组末尾插入值
select jsonb_insert('{"a": [0,1,2]}', '{a, 2}', '"new_value"');
-- 预期结果：返回{"a": [0, 1, "new_value", 2]}
-- Step4：在数组末尾插入值（覆盖模式）
select jsonb_insert('{"a": [0,1,2]}', '{a, 2}', '"new_value"', true);
-- 预期结果：返回{"a": [0, 1, "new_value", 2]}
-- Step5：在数组末尾插入值（负索引）
select jsonb_insert('{"a": [0,1,2]}', '{a, -1}', '"new_value"');
-- 预期结果：返回{"a": [0, 1, "new_value", 2]}
-- Step6：在数组末尾插入值（负索引，覆盖模式）
select jsonb_insert('{"a": [0,1,2]}', '{a, -1}', '"new_value"', true);
-- 预期结果：返回{"a": [0, 1, "new_value", 2]}
-- Step7：在空数组中插入值
select jsonb_insert('[]', '{1}', '"new_value"');
-- 预期结果：返回["new_value"]
-- Step8：在空数组中插入值（覆盖模式）
select jsonb_insert('[]', '{1}', '"new_value"', true);
-- 预期结果：返回["new_value"]
-- Step9：在空数组中插入值（指定索引）
select jsonb_insert('{"a": []}', '{a, 1}', '"new_value"');
-- 预期结果：返回{"a": ["new_value"]}
-- Step10：在空数组中插入值（指定索引，覆盖模式）
select jsonb_insert('{"a": []}', '{a, 1}', '"new_value"', true);
-- 预期结果：返回{"a": ["new_value"]}
-- Step11：在数组中插入值（超出范围）
select jsonb_insert('{"a": [0,1,2]}', '{a, 10}', '"new_value"');
-- 预期结果：返回{"a": [0, 1, 2, "new_value"]}
-- Step12：在数组中插入值（超出范围，负索引）
select jsonb_insert('{"a": [0,1,2]}', '{a, -10}', '"new_value"');
-- 预期结果：返回{"a": ["new_value", 0, 1, 2]}

