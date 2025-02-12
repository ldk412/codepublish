-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例94：验证jsonb_to_record函数对嵌套JSONB对象的处理
-- Step1: 验证jsonb_to_record函数对嵌套JSONB对象的处理
SELECT * FROM jsonb_to_record('{"out": {"key": 1}}') AS x(out json);
-- 预期结果：返回out={"key": 1}
-- Step2: 验证jsonb_to_record函数对嵌套JSONB数组的处理
SELECT * FROM jsonb_to_record('{"out": [{"key": 1}]}') AS x(out json);
-- 预期结果：返回out=[{"key": 1}]
-- Step3: 验证jsonb_to_record函数对嵌套JSONB字符串的处理
SELECT * FROM jsonb_to_record('{"out": "{\"key\": 1}"}') AS x(out json);
-- 预期结果：返回out="{"key": 1}"
-- Step4: 验证jsonb_to_record函数对嵌套JSONB对象的处理（jsonb类型）
SELECT * FROM jsonb_to_record('{"out": {"key": 1}}') AS x(out jsonb);
-- 预期结果：返回out={"key": 1}
-- Step5: 验证jsonb_to_record函数对嵌套JSONB数组的处理（jsonb类型）
SELECT * FROM jsonb_to_record('{"out": [{"key": 1}]}') AS x(out jsonb);
-- 预期结果：返回out=[{"key": 1}]
-- Step6: 验证jsonb_to_record函数对嵌套JSONB字符串的处理（jsonb类型）
SELECT * FROM jsonb_to_record('{"out": "{\"key\": 1}"}') AS x(out jsonb);
-- 预期结果：返回out="{"key": 1}"

