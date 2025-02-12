-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例9：验证money类型的比较运算（边界条件）
-- 用例描述：验证money类型的比较运算在边界条件下的结果。
-- Step1：等于比较（边界条件）
SELECT m = '$123.01' FROM money_data;
-- Step2：不等于比较（边界条件）
SELECT m != '$123.00' FROM money_data;
-- Step3：小于等于比较（边界条件）
SELECT m <= '$122.99' FROM money_data;
-- Step4：大于等于比较（边界条件）
SELECT m >= '$123.01' FROM money_data;
-- Step5：大于比较（边界条件）
SELECT m > '$124.00' FROM money_data;
-- Step6：小于比较（边界条件）
SELECT m < '$122.00' FROM money_data;
-- 预期结果：所有查询结果均为false

