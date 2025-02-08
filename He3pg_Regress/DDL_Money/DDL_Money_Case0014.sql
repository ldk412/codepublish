-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例14：验证特殊字符的金额输入
-- 用例描述：验证包含特殊字符的金额输入，如括号和负号
-- Step1：特殊字符输入
SELECT '(1)'::money;
-- Step2：特殊字符输入
SELECT '($123,456.78)'::money;
-- 预期结果：第一条查询结果为-$1.00，第二条查询结果为-$123,456.78

