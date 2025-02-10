-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例30: 测试日期函数TO_CHAR的月份偏移。预期结果：成功
--Step1: 测试月份偏移
SELECT TO_CHAR(CURRENT_DATE, 'YYYY-MM+1') AS "Month Plus One";



