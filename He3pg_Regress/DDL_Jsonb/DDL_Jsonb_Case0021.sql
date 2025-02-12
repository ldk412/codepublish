-- @testpoint: Regress, Function, Jsonb
-- @owner: chenxumei

-- 测试用例21：验证JSONB数组的长度
-- 用例描述：验证JSONB数组的长度计算
-- Step1：验证非空数组的长度
SELECT jsonb_array_length('[1,2,3,{"f1":1,"f2":[5,6]},4]'); -- 预期结果：返回 `5`，表示数组长度为5
-- Step2：验证空数组的长度
SELECT jsonb_array_length('[]'); -- 预期结果：返回 `0`，表示空数组长度为0


