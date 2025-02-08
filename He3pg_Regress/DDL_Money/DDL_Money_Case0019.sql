-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例19：将整数和数值类型转换为money类型
-- 用例描述：将整数和数值类型（int4、int8、numeric）转换为money类型。
-- Step1：将int4转换为money
SELECT 1234567890::money;
-- Step2：将int8转换为money
SELECT 12345678901234567::money;
-- Step3：将负数int4转换为money
SELECT (-12345)::money;
-- Step4：将负数int4转换为money
SELECT (-1234567890)::money;
-- Step5：将负数int8转换为money
SELECT (-12345678901234567)::money;
-- Step6：将int4转换为money
SELECT 1234567890::int4::money;
-- Step7：将int8转换为money
SELECT 12345678901234567::int8::money;
-- Step8：将numeric转换为money
SELECT 12345678901234567::numeric::money;
-- Step9：将负数int4转换为money
SELECT (-1234567890)::int4::money;
-- Step10：将负数int8转换为money
SELECT (-12345678901234567)::int8::money;
-- Step11：将负数numeric转换为money
SELECT (-12345678901234567)::numeric::money;
-- 预期结果：所有查询结果均正确

