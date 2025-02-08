-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例8：验证money类型的比较运算
-- 用例描述：验证money类型的比较运算是否正确，包括等于、不等于、小于、大于等条件。
-- Step1：等于比较
SELECT m = '$123.00' FROM money_data;
-- Step2：不等于比较
SELECT m != '$124.00' FROM money_data;
-- Step3：小于等于比较
SELECT m <= '$123.00' FROM money_data;
-- Step4：大于等于比较
SELECT m >= '$123.00' FROM money_data;
-- Step5：小于比较
SELECT m < '$124.00' FROM money_data;
-- Step6：大于比较
SELECT m > '$122.00' FROM money_data;
-- 预期结果：所有查询结果均为true

