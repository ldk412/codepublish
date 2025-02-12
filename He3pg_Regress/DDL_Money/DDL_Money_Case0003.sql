-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例3：验证money类型的加法运算
-- 用例描述：验证money类型的加法运算是否正确，包括整数和小数的加法。
-- Step1：整数加法
SELECT m + '123' FROM money_data;
-- Step2：小数加法
SELECT m + '123.45' FROM money_data;
-- 预期结果：第一条查询返回$246.00，第二条查询返回$246.45

