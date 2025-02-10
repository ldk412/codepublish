-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例82：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的字段 reca 的处理
-- Step1：验证填充字段 reca 为整数
SELECT reca FROM jsonb_populate_record(NULL::jsbrec, '{"reca": 123}') q;
-- 预期结果：返回 NULL，字段 reca 是数组类型，不能直接赋值为整数
-- Step2：验证填充字段 reca 为数组
SELECT reca FROM jsonb_populate_record(NULL::jsbrec, '{"reca": [1, 2]}') q;
-- 预期结果：返回数组 [1, 2]，字段 reca 被正确填充为数组
-- Step3：验证填充字段 reca 为嵌套对象数组
SELECT reca FROM jsonb_populate_record(NULL::jsbrec, '{"reca": [{"a": "abc", "b": 456}, null, {"c": "01.02.2003", "x": 43.2}]}') q;
-- 预期结果：返回嵌套对象数组 [{"a": "abc", "b": 456}, null, {"c": "01.02.2003", "x": 43.2}]，字段 reca 被正确填充为嵌套对象数组
-- Step4：验证填充字段 reca 为字符串表示的记录数组
SELECT reca FROM jsonb_populate_record(NULL::jsbrec, '{"reca": ["(abc,42,01.02.2003)"]}') q;
-- 预期结果：返回字符串表示的记录数组 ["(abc,42,01.02.2003)"]，字段 reca 被正确填充为字符串表示的记录数组
-- Step5：验证填充字段 reca 为字符串表示的嵌套记录数组
SELECT reca FROM jsonb_populate_record(NULL::jsbrec, '{"reca": "{\"(abc,42,01.02.2003)\"}"}') q;
-- 预期结果：返回字符串表示的嵌套记录数组 ["{\"(abc,42,01.02.2003)\"}"]，字段 reca 被正确填充为字符串表示的嵌套记录数组

