-- @testpoint: Regress, Function, Money
-- @owner: chenxumei

-- 测试用例7：对money_data表中的金额进行类型转换并进行运算
-- 用例描述：对money_data表中的金额进行类型转换（int2、int8、float4、float8）并进行乘法和除法运算
-- Step1：乘以int2类型
SELECT m * 2::int2 FROM money_data;
-- Step2：乘以int2类型（反向）
SELECT 2::int2 * m FROM money_data;
-- Step3：除以int2类型
SELECT m / 2::int2 FROM money_data;
-- Step4：乘以int8类型
SELECT m * 2::int8 FROM money_data;
-- Step5：乘以int8类型（反向）
SELECT 2::int8 * m FROM money_data;
-- Step6：除以int8类型
SELECT m / 2::int8 FROM money_data;
-- Step7：乘以float8类型
SELECT m * 2::float8 FROM money_data;
-- Step8：乘以float8类型（反向）
SELECT 2::float8 * m FROM money_data;
-- Step9：除以float8类型
SELECT m / 2::float8 FROM money_data;
-- Step10：乘以float4类型
SELECT m * 2::float4 FROM money_data;
-- Step11：乘以float4类型（反向）
SELECT 2::float4 * m FROM money_data;
-- Step12：除以float4类型
SELECT m / 2::float4 FROM money_data;
-- 预期结果：所有运算结果均正确

