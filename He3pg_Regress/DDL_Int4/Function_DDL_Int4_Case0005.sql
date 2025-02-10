-- @testpoint: Regress, Function, DDL_Int4
-- @owner: zhangwenlin

-- 测试用例5：更复杂的表达式
-- 用例描述：测试更复杂的表达式，包括一元负号、乘法、除法、阶乘等。
-- Step1：测试一元负号的解析
SELECT -2+3 AS one;
SELECT 4-2 AS two;
SELECT 2- -1 AS three;
SELECT 2 - -2 AS four;
-- Step2：测试乘法和除法运算
SELECT int2 '2' * int2 '2' = int2 '16' / int2 '4' AS true;
SELECT int4 '2' * int2 '2' = int2 '16' / int4 '4' AS true;
SELECT int2 '2' * int4 '2' = int4 '16' / int2 '4' AS true;
-- Step3：测试比较运算
SELECT int4 '1000' < int4 '999' AS false;

-- Step4：测试加法运算
SELECT 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 AS ten;
-- Step5：测试运算优先级
SELECT 2 + 2 / 2 AS three;
SELECT (2 + 2) / 2 AS two;
-- 预期结果：表达式计算成功，返回正确的结果

