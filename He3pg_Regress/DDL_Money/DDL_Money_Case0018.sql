-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例18：验证除法运算中的精度损失
-- 用例描述：验证除法运算中的精度损失情况。
-- Step1：除以bigint
SELECT '90000000000000099.00'::money / 10::bigint;
-- Step2：除以int
SELECT '90000000000000099.00'::money / 10::int;
-- Step3：除以smallint
SELECT '90000000000000099.00'::money / 10::smallint;
-- 预期结果：所有查询结果均正确，无精度损失

