-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例20：将money类型转换为numeric类型
-- 用例描述：将money类型转换为numeric类型。
-- Step1：将money转换为numeric
SELECT '12345678901234567'::money::numeric;
-- Step2：将负数money转换为numeric
SELECT '-12345678901234567'::money::numeric;
-- Step3：将money转换为numeric
SELECT '92233720368547758.07'::money::numeric;
-- Step4：将负数money转换为numeric
SELECT '-92233720368547758.08'::money::numeric;
-- 预期结果：所有查询结果均正确