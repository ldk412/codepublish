-- @testpoint: Regress, Function, DDL_Date
-- @owner: lidiankun

--测试用例29: 测试日期函数TO_CHAR的年份偏移。预期结果：成功
--Step1: 测试年份偏移
SELECT TO_CHAR(CURRENT_DATE, 'YYYY+1') AS "Year Plus One";



