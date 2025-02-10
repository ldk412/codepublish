-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例28: 测试日期函数TO_CHAR的星期计算。预期结果：成功
--Step1: 测试星期
SELECT TO_CHAR(CURRENT_DATE, 'Day') AS "Day of Week";



