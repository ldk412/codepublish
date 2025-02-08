-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例5：验证money类型的除法运算
-- 用例描述：验证money类型的除法运算是否正确，包括除以money类型和整数。
-- Step1：除以money类型
SELECT m / '2'::money FROM money_data;
-- Step2：除以整数
SELECT m / 2 FROM money_data;
-- 预期结果：两条查询结果均为$61.50

