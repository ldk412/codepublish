-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例81：验证 jsonb_populate_record 函数对自定义类型 jsbrec 的字段 rec 的处理
-- Step1：验证填充字段 rec 为整数
SELECT rec FROM jsonb_populate_record(NULL::jsbrec, '{"rec": 123}') q;
-- 预期结果：失败， cannot call populate_composite on a scalar
-- Step2：验证填充字段 rec 为数组
SELECT rec FROM jsonb_populate_record(NULL::jsbrec, '{"rec": [1, 2]}') q;
-- 预期结果：失败，cannot call populate_composite on an array
-- Step3：验证填充字段 rec 为对象
SELECT rec FROM jsonb_populate_record(NULL::jsbrec, '{"rec": {"a": "abc", "c": "01.02.2003", "x": 43.2}}') q;
-- 预期结果：失败，date/time field value out of range: "01.02.2003"
-- Step4：验证填充字段 rec 为字符串表示的记录
SELECT rec FROM jsonb_populate_record(NULL::jsbrec, '{"rec": "(abc,42,01.02.2003)"}') q;
-- 预期结果：失败，date/time field value out of range: "01.02.2003"

