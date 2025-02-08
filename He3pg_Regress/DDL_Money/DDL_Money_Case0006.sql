-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例6：验证money类型的乘法运算
-- 用例描述：验证money类型的乘法运算是否正确，包括整数和小数的乘法。
-- Step1：整数乘法
SELECT m * 2 FROM money_data;
-- Step2：小数乘法
SELECT 2 * m FROM money_data;
-- 预期结果：两条查询结果均为$246.00

