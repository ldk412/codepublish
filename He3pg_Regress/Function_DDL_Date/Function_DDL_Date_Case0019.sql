-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例19: 测试日期函数DATE_PART。预期结果：成功
--Step1: 测试提取年份
SELECT DATE_PART('year', '2024-01-01'::date) AS "Year Part";

--Step2: 测试提取月份
SELECT DATE_PART('month', '2024-01-01'::date) AS "Month Part";

--Step3: 测试提取日
SELECT DATE_PART('day', '2024-01-01'::date) AS "Day Part";



