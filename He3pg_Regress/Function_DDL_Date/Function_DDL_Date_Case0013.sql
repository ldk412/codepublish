-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例13: 测试日期加减运算。预期结果：成功
--Step1: 测试日期加天数
SELECT CURRENT_DATE + INTERVAL '10 days' AS "Date Plus 10 Days";

--Step2: 测试日期减天数
SELECT CURRENT_DATE - INTERVAL '5 days' AS "Date Minus 5 Days";

--Step3: 测试日期加月数
SELECT CURRENT_DATE + INTERVAL '1 month' AS "Date Plus 1 Month";

--Step4: 测试日期减月数
SELECT CURRENT_DATE - INTERVAL '2 months' AS "Date Minus 2 Months";



