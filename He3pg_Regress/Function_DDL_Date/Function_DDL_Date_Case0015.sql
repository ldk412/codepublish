-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例15: 测试日期间隔计算。预期结果：成功
--Step1: 测试天数间隔
SELECT '2024-01-10'::date - '2024-01-01'::date AS "Days Difference";

--Step2: 测试月数间隔
SELECT EXTRACT(YEAR FROM age('2024-01-01'::date, '2023-01-01'::date)) * 12 + EXTRACT(MONTH FROM age('2024-01-01'::date, '2023-01-01'::date)) AS "Months Difference";



