-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例17：验证除法运算中的舍入与截断
-- 用例描述：验证除法运算中的舍入与截断规则。
-- Step1：除以float8
SELECT '878.08'::money / 11::float8;
-- Step2：除以float4
SELECT '878.08'::money / 11::float4;
-- Step3：除以bigint
SELECT '878.08'::money / 11::bigint;
-- Step4：除以int
SELECT '878.08'::money / 11::int;
-- Step5：除以smallint
SELECT '878.08'::money / 11::smallint;
-- 预期结果：所有查询结果均符合舍入规则

