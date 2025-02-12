-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例31: 测试日期函数TO_CHAR的日期偏移。预期结果：成功
--Step1: 测试日期偏移
SELECT TO_CHAR(CURRENT_DATE, 'YYYY-MM-DD+1') AS "Day Plus One";



