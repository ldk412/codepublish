-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例20: 测试日期函数DATE_TRUNC的其他用法。预期结果：成功
--Step1: 测试按月截断
SELECT DATE_TRUNC('month', '2024-01-15'::date) AS "Truncate to Month";

--Step2: 测试按年截断
SELECT DATE_TRUNC('year', '2024-01-15'::date) AS "Truncate to Year";



