-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例110：验证jsonb_pretty函数的格式化行为
-- 用例描述：验证jsonb_pretty函数是否正确格式化jsonb数据
-- Step1：格式化包含嵌套对象和数组的jsonb
select jsonb_pretty('{"a": "test", "b": [1, 2, 3], "c": "test3", "d":{"dd": "test4", "dd2":{"ddd": "test5"}}}');
-- 预期结果：返回格式化后的JSON字符串，具有正确的缩进和换行
-- Step2：格式化包含null值和嵌套数组的jsonb
select jsonb_pretty('[{"f1":1,"f2":null},2,null,[[{"x":true},6,7],8],3]');
-- 预期结果：返回格式化后的JSON字符串，具有正确的缩进和换行
-- Step3：格式化包含嵌套数组和对象的jsonb
select jsonb_pretty('{"a":["b", "c"], "d": {"e":"f"}}');
-- 预期结果：返回格式化后的JSON字符串，具有正确的缩进和换行

