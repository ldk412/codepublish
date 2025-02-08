-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例10：验证自定义函数cashlarger和cashsmaller
-- 用例描述：验证自定义函数cashlarger和cashsmaller的功能。
-- Step1：验证cashlarger函数
SELECT cashlarger(m, '$124.00') FROM money_data;
-- Step2：验证cashsmaller函数
SELECT cashsmaller(m, '$124.00') FROM money_data;
-- 预期结果：第一条查询返回false，第二条查询返回true

